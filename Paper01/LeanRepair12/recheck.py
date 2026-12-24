"""Run python3 LeanRepair12/recheck.py from the Lean project root."""
import threading,os,sys,time,tempfile,subprocess,signal,hashlib,re,json,shutil
from pathlib import Path
root=Path(__file__).resolve().parent
project=(Path(sys.argv[1]).expanduser().resolve() if len(sys.argv)==2 else (Path.home()/'Documents/Research'))
standalone=True
logs=Path(tempfile.mkdtemp(dir=Path.home(),prefix="Lean12_log_"))
report=logs/'report.txt'
order=['ExtensionBase','CoreDepth','Depth','Six']
basic=Path('Batteries/Data/List/Basic')
pkg=project/'.lake/packages/batteries'
def note(s):
    s=str(s).replace(str(project),'<project>').replace(str(Path.home()),'<home>')
    print(s,flush=True)
    with report.open('a',encoding='utf8') as f:print(s,file=f)
def run(label,args,cwd,env):
    note('開始 '+label+'  (時間制限なし)')
    file=logs/(label+'.txt')
    start=time.monotonic()
    done=threading.Event()
    def progress():
        while not done.wait(15):
            try:
                status=subprocess.check_output(['/bin/ps','-p',str(p.pid),'-o','state=,time=,pcpu=,rss='],text=True,stderr=subprocess.DEVNULL).strip()
            except Exception: status='取得不可'
            note(label+' '+str(int(time.monotonic()-start))+'秒  状態 / 累積CPU時間 / CPU% / RSS(KB)  '+status)
    with file.open('wb') as out:
        p=subprocess.Popen(args,env=env,cwd=cwd,stdout=out,stderr=subprocess.STDOUT,start_new_session=True)
        heartbeat=threading.Thread(target=progress,daemon=True)
        heartbeat.start()
        try:
            code=p.wait()
        except KeyboardInterrupt:
            if p.poll() is None:
                try:os.killpg(p.pid,signal.SIGKILL)
                except ProcessLookupError:pass
                p.wait()
            raise
        finally:
            done.set()
            heartbeat.join()
    return code,file.read_text(encoding='utf8',errors='replace')
def env_for_project():
    base=os.environ.copy()
    for k in ('LEAN_PATH','LEAN_SRC_PATH','LEAN_SYSROOT'):
        base.pop(k,None)
    home=Path(os.environ.get('ELAN_HOME',str(Path.home()/'.elan'))).expanduser()
    tc=home/'toolchains'
    # Do not invoke elan shims, Lake, a package manager or an installer.
    version='4.38.0-rc2'
    prefer=tc/('leanprover--lean4---v'+version)/'bin/lean'
    candidates=[prefer]
    if tc.is_dir():
        candidates.extend(sorted(tc.glob('*/bin/lean'),key=lambda p:version not in str(p)))
    seen=set()
    lean=None
    for exe in candidates:
        if not exe.is_file() or not os.access(exe,os.X_OK) or exe.resolve() in seen:continue
        seen.add(exe.resolve())
        code,t=run('version'+str(len(seen)),[str(exe),'--version'],logs,base)
        note(t.strip()[:400])
        if not code and ('version '+version+',') in t:
            lean=str(exe)
            break
    if not lean:raise RuntimeError('Lean 4.38.0-rc2 の実行ファイルが見つかりません。確認数 '+str(len(seen)))
    if standalone:
        return lean,base,None
    code,t=run('paths',[sys.executable,str(root/'paths.py')],project,base)
    if code:raise RuntimeError('依存ファイルの位置確認に失敗 '+t[-1500:])
    data=json.loads(t)
    note('ライブラリ候補数 '+str(len(data['paths']))+' / Mathlib.olean '+str(data['mathlib'])+' / Basic.ir.sig '+data['sig'])
    if not data['mathlib']:raise RuntimeError('既存の Mathlib.olean が見つかりません。')
    base['LEAN_PATH']=os.pathsep.join(data['paths'])
    base['PATH']=str(Path(lean).parent)+os.pathsep+base.get('PATH','')
    return lean,base,data['sig']
def rebuild(tmp,lean,env):
    # Overlay only the affected module. No output paths can be symlinks.
    out=tmp/'overlay'
    src=pkg/basic.with_suffix('.lean')
    lib=pkg/'.lake/build/lib/lean'
    if not src.is_file() or not lib.is_dir():raise RuntimeError('Batteries source or local library missing')
    for sub,child in [('Batteries','Data'),('Batteries/Data','List'),('Batteries/Data/List','Basic')]:
        dest=out/sub;dest.mkdir(parents=True,exist_ok=True)
        for f in (lib/sub).iterdir():
            if f.name==child or (child=='Basic' and f.name.startswith('Basic.')):continue
            (dest/f.name).symlink_to(f)
    if (lib/'Batteries.olean').exists():
        for f in lib.glob('Batteries.*'):
            if f.is_file():(out/f.name).symlink_to(f)
    build=tmp/'rebuild'
    local=build/basic.with_suffix('.lean')
    local.parent.mkdir(parents=True)
    shutil.copyfile(src,local)
    target=out/basic
    code,t=run('BatteriesBasic',[lean,'-o',str(target)+'.olean','-c',str(target)+'.c',str(basic)+'.lean'],build,env)
    if code or not target.with_suffix('.olean').is_file(): raise RuntimeError('Batteries rebuild failed\n'+t[-4500:])
    note('一時フォルダで生成 '+', '.join(f.name for f in target.parent.glob('Basic.*')))
    return out

def compile_check(name,lean,folder,env,ns):
    src=(folder/(name+'.lean')).read_text()
    code,out=run(name,[lean,'-o',name+'.olean',name+'.lean'],folder,env)
    if code or not (folder/(name+'.olean')).is_file() or 'sorryAx' in out or 'uses ' + chr(96)+'sorry'+chr(96) in out:
        note(out[:6000])
        raise RuntimeError(name+' 検査失敗 (exit '+str(code)+')')
    for decl in re.findall(r'^#print axioms (\S+)',src,re.M):
        full=ns+'.'+decl
        m=re.search(r"'"+re.escape(full)+r"' (?:does not depend on any axioms|depends on axioms:\s*\[([^\]]*)\])",out)
        if not m:raise RuntimeError('公理出力を確認できません '+full+'\n'+out[-2000:])
        ax={a.strip() for a in (m.group(1) or '').split(',') if a.strip()}
        if ax-{'propext','Quot.sound','Classical.choice'}:raise RuntimeError('Unexpected axioms '+str(ax))
        note(m.group(0))
    note('Passed: '+name)

def check():
    global standalone
    if len(sys.argv)>2:raise RuntimeError('Usage: python3 recheck.py [project directory]')
    note('A  標準ライブラリで木の拡張と長さ6を検査')
    lean,env,_=env_for_project()
    hashes=json.loads((root/'hashes.json').read_text())
    with tempfile.TemporaryDirectory(prefix='Lean12-',dir=Path.home()) as work:
        folder=Path(work).resolve()
        def stage(group,name):
            rel=group+'/'+name+'.lean'
            data=(root/rel).read_bytes()
            if hashlib.sha256(data).hexdigest()!=hashes[rel]:raise RuntimeError('File changed '+rel)
            (folder/(name+'.lean')).write_bytes(data)
        env['LEAN_PATH']=str(folder)
        for name in ['SixModel','TreeBridge','SixUpper','SixBounds','SixExact','TreeSix']:
            stage('src',name)
            compile_check(name,lean,folder,env,'SixStd')
        note('A OK : SixStd.treeExactSix')
        if len(sys.argv)==1:
            note('標準ライブラリ版のみ。元の定義との照合はプロジェクトを指定して実行します。')
            return
        standalone=False
        note('B  旧定義との照合・元の Six.lean・論文主定理')
        lean,base,sig=env_for_project()
        paths=[Path(d) for d in base['LEAN_PATH'].split(os.pathsep)]
        overlay=rebuild(folder,lean,base) if sig!='present' else None
        def setenv():
            base['LEAN_PATH']=os.pathsep.join([str(folder)]+([str(overlay)] if overlay else [])+list(map(str,paths)))
        setenv()
        imports=[]
        for part in ('Order.Interval.Finset.Nat','Data.Nat.Interval','Data.Finset.Card',
                     'Data.Set.Function','Logic.Function.Iterate','Order.Bounds.Basic',
                     'Order.Bounds.Defs','Tactic.ByContra','Tactic.SplitIfs','Tactic.IntervalCases',
                     'Tactic.NormNum','Tactic.Linarith','Algebra.Order.BigOperators.Group.Finset',
                     'Algebra.BigOperators.Group.Finset.Basic','Algebra.BigOperators.Group.Finset.Defs',
                     'Algebra.BigOperators.Group.Finset.Range','Data.Finset.Max','Data.Finset.Range',
                     'Data.Finset.Lattice.Fold','Data.Finset.Interval','Data.Finset.Image',
                     'Data.Finset.Dedup','Algebra.Order.Ring.Nat','Algebra.BigOperators.Ring.Finset'):
            mod='Mathlib.'+part
            if any((d/(mod.replace('.','/')+'.olean')).is_file() for d in paths):imports.append('import '+mod)
        if not imports:raise RuntimeError('No usable Mathlib modules')
        note('限定 import '+str(len(imports))+' 件')
        (logs/'imports.txt').write_text(chr(10).join(imports))
        for name in ['ExtensionBase','CoreDepth','OriginalBridge','Depth','Six','Spacing','AllDepth','PaperMain']:
            stage('original',name)
            if name=='ExtensionBase':
                f=folder/'ExtensionBase.lean'
                f.write_text(f.read_text().replace('import Mathlib\n',chr(10).join(imports)+chr(10),1))
            ns='PathFive.AllDepth' if name=='AllDepth' else 'PathFive'
            try:compile_check(name,lean,folder,base,ns)
            except RuntimeError:
                if overlay or 'Batteries/Data/List/Basic.' not in (logs/(name+'.txt')).read_text(errors='replace'):raise
                overlay=rebuild(folder,lean,base)
                setenv()
                compile_check(name,lean,folder,base,ns)
            if name=='OriginalBridge':note('B1 OK : PathFive.sameGrow / originalSix / graphModel')
            if name=='Six':note('B2 OK : PathFive.exactSix (元の Six.lean)')
        note('B3 OK : PathFive.treeExactAll')
        note('LEAN12 OK')
if __name__=='__main__':
    try:check()
    except KeyboardInterrupt:note('Interrupted');sys.exit(130)
    except Exception as e:note('FAILED: '+str(e));sys.exit(1)
    finally:print('Report: ~/'+logs.name+'/report.txt',flush=True)

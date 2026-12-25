"""Run python3 Paper05Fix4/recheck.py from the Lean project root."""
import threading,os,sys,time,tempfile,subprocess,signal,hashlib,re,json,shutil
from pathlib import Path
root=Path(__file__).resolve().parent
supplement=sys.argv[1:]==["--supplement"]
project=(Path(sys.argv[1]).expanduser().resolve() if len(sys.argv)==2 and not supplement else (Path.home()/'Documents/Research'))
standalone=True
logs=Path(tempfile.mkdtemp(dir=Path.home(),prefix="Paper05_log_"))
report=logs/'report.txt'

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

def compile_transfers(lean,folder,env,name):
    # Shadow only invalid Mathlib modules, never write through directory links.
    packages=project/'.lake/packages'
    roots=[(d,d/'.lake/build/lib/lean') for d in packages.iterdir() if (d/'.lake/build/lib/lean').is_dir()]
    overlay=folder/'overlay'
    work=folder/'math_rebuild'
    env=env.copy()
    env['LEAN_PATH']=str(overlay)+os.pathsep+env['LEAN_PATH']
    seen=set()
    def repair(msg):
        match=re.search(r"failed to read file '([^']+)\.(?:olean(?:\.private|\.server)?|ir(?:\.sig)?)', invalid header",msg)
        if not match:return False
        path=Path(match.group(1))
        for base,lib in roots:
            for rootdir in (lib,overlay,lib.resolve(),overlay.resolve()):
                try:module=path.relative_to(rootdir)
                except ValueError:continue
                if not module.parts or not all(re.fullmatch('[A-Za-z0-9_]+',x) for x in module.parts):continue
                if (base/module.with_suffix('.lean')).is_file():break
            else:continue
            break
        else:return False
        if module in seen or not (base/module.with_suffix('.lean')).is_file():return False
        seen.add(module)
        note('一時領域で再構築 '+str(module))
        overlay.mkdir(exist_ok=True)
        curr=Path()
        for child in module.parts:
            dest=overlay/curr
            if dest.is_symlink():dest.unlink()
            if not dest.exists():
                dest.mkdir()
                for other in (lib/curr).iterdir():
                    (dest/other.name).symlink_to(other)
            curr=curr/child
        if len(module.parts)>1:
            for other in lib.glob(module.parts[0]+'.*'):
                alias=overlay/other.name
                if not alias.exists() and not alias.is_symlink():alias.symlink_to(other)
        target=overlay/module
        for file in target.parent.glob(target.name+'.*'):
            if file.is_symlink():file.unlink()
        rel=module.with_suffix('.lean')
        (work/rel).parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(base/rel,work/rel)
        label='Rebuild_'+'_'.join(module.parts)
        while True:
            code,out=run(label,[lean,'-o',str(target)+'.olean','-c',str(target)+'.c',str(rel)],work,env)
            if not code and target.with_suffix('.olean').is_file():return True
            if not repair(out):raise RuntimeError(label+' failed\n'+out[-2800:])
    while True:
        code,out=run(name,[lean,'-o',name+'.olean',name+'.lean'],folder,env)
        if not code or not repair(out):return code,out

def compile_check(name,lean,folder,env,ns):
    src=(folder/(name+'.lean')).read_text()
    if name=='Transfers' and 'import Std' not in src:code,out=compile_transfers(lean,folder,env,name)
    else:code,out=run(name,[lean,'-o',name+'.olean',name+'.lean'],folder,env)
    if code or not (folder/(name+'.olean')).is_file() or 'sorryAx' in out or 'uses ' + chr(96)+'sorry'+chr(96) in out:
        note(out[:3800]+('\n…\n'+out[-1700:] if len(out)>3800 else ''))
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
    if len(sys.argv)>2:raise RuntimeError('python3 Paper05Fix4/recheck.py [~/Documents/Research]')
    args=sys.argv[1:]
    if not __debug__:raise RuntimeError('Use Python without -O')
    folder0=root/'src'
    for row in (root/'SHA256.txt').read_text().splitlines():
        h,name=row.split('  ',1)
        if hashlib.sha256((root/name).read_bytes()).hexdigest()!=h:raise RuntimeError('Changed: '+name)
    files={p.stem:p.read_text(encoding='utf8') for p in folder0.glob('*.lean')}
    files['InsertionTests']=files['InsertionTests'].replace('import Mathlib','import Std',1).replace(
        'namespace InsertionTests','namespace InsertionTests\nabbrev UniqueNat (P : Nat → Prop) := ∃ x, P x ∧ ∀ y, P y → y = x',1).replace('∃! t,','UniqueNat fun t =>')
    files['SlotState']=files['SlotState'].replace('ℕ','Nat')
    std=args==['--std']
    portable=files.pop('Portable')
    if std:files['Transfers']=portable
    order=['InsertionTests','SlotState','Compression','CountBound','Transfers']
    ns=['InsertionTests','SlotState','SlotState','CountBound','LeafAudit']
    for n,c in zip(order,[8,4,4,5,10]):
        s=files[n]
        if len(set(re.findall(r'^#print axioms (\S+)',s,re.M)))!=c or re.search(r'\b(sorry|admit|axiom|native_decide)\b',s):
            raise RuntimeError('Audit failed '+n)
    note('照合 OK / 検査対象5ファイル、本文関連21宣言と補足10宣言。Lean実行前')
    if args==['--audit']:return
    if args==['--python']:
        code,out=run('enumerate',[sys.executable,'-B','verify5.py'],folder0,os.environ.copy())
        note(out)
        if code:raise RuntimeError('Enumeration failed')
        note('PYTHON OK (Lean未実行)')
        return
    failures=[]
    lean,env,_=env_for_project()
    with tempfile.TemporaryDirectory(dir=Path.home(),prefix='Paper05-') as work:
        folder=Path(work)
        env['LEAN_PATH']=work
        def attempt(i,base):
            n=order[i]
            note('[%d/5] %s'%(i+1,n))
            (folder/(n+'.lean')).write_text(files[n],encoding='utf8')
            (logs/(n+'.lean')).write_text(files[n],encoding='utf8')
            try:compile_check(n,lean,folder,base,ns[i])
            except RuntimeError as e:
                failures.append(n)
                note(str(e))
        if std:
            attempt(4,env)
            if failures:raise RuntimeError('Portable failed')
            note('PAPER05 STD OK (10/10) / List formulation only')
            return
        for i in range(0 if supplement else 4):
            if i in (1,2) and order[i-1] in failures:
                failures.append(order[i])
                note('Skipped '+order[i]+' due to '+order[i-1])
            else:attempt(i,env)
        if not supplement and not failures:note('PAPER05 MAIN OK (21/21)')
        if args!=['--main']:
            note('補足 Transfers / 既存Mathlibを使用')
            standalone=False
            lean,base,sig=env_for_project()
            paths=[Path(x) for x in base['LEAN_PATH'].split(os.pathsep)]
            libs=[work]
            if sig!='present':libs.append(str(rebuild(folder,lean,base)))
            base['LEAN_PATH']=os.pathsep.join(libs+list(map(str,paths)))
            opts="""Data.Int.Order.Basic Algebra.Order.Ring.Abs
            Algebra.BigOperators.Group.Finset.Basic Algebra.BigOperators.Group.Finset.Defs
            Algebra.BigOperators.Group.Finset.Lemmas Algebra.BigOperators.Ring.Finset
            Algebra.BigOperators.GroupWithZero.Finset Algebra.BigOperators.Group.List.Basic
            Algebra.Order.Ring.Basic Algebra.Order.Ring.Abs Algebra.Order.Group.Abs
            Algebra.Order.Ring.Int Algebra.Order.Ring.Nat Algebra.Order.Ring.Unbundled.Basic
            Algebra.Order.Group.Unbundled.Abs Data.Int.Basic Data.Fintype.Basic
            Data.Fintype.BigOperators Algebra.BigOperators.Group.Finset.Piecewise
            GroupTheory.Perm.Basic Logic.Equiv.Basic Data.List.Perm.Basic""".split()
            imports=['import Mathlib.'+p for p in dict.fromkeys(opts) if any((d/'Mathlib'/(p.replace('.','/')+'.olean')).is_file() for d in paths)]
            if not imports:raise RuntimeError('No Mathlib modules')
            files['Transfers']=files['Transfers'].replace('import Mathlib','\n'.join(imports),1)
            attempt(4,base)
            if 'Transfers' not in failures:note('PAPER05 SUPPLEMENT OK (10/10)')
    if failures:raise RuntimeError('Failed or skipped: '+', '.join(failures))
    if not supplement and args!=['--main']:note('PAPER05 LEAN OK (31/31)')
if __name__=='__main__':
    try:check()
    except KeyboardInterrupt:note('Interrupted');sys.exit(130)
    except Exception as e:note('FAILED: '+str(e));sys.exit(1)
    finally:print('Report: ~/'+logs.name+'/report.txt',flush=True)

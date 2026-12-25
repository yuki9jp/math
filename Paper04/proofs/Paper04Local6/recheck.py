"""Run python3 Paper04Local6/recheck.py from the Lean project root."""
import threading,os,sys,time,tempfile,subprocess,signal,hashlib,re,json,shutil
from pathlib import Path
root=Path(__file__).resolve().parent
project=(Path(sys.argv[1]).expanduser().resolve() if len(sys.argv)==2 else (Path.home()/'Documents/Research'))

logs=Path(tempfile.mkdtemp(dir=Path.home(),prefix="Paper04_log_"))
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
    return lean,base,None
def prepare_local(lean,base):
    import fcntl
    home=Path.home()/'Library/Caches/Paper04Local'
    home.mkdir(parents=True,exist_ok=True,mode=0o700)
    if 'CloudStorage' in home.resolve().parts:raise RuntimeError('ローカルのキャッシュ領域が必要です')
    env=base.copy()
    env['PATH']=str(Path(lean).parent)+os.pathsep+env.get('PATH','')
    for k in ('LEAN_PATH','LEAN_SRC_PATH','LEAN_SYSROOT','LAKE_PACKAGES_DIR','LAKE_HOME','GIT_DIR','GIT_WORK_TREE'):
        env.pop(k,None)
    env['GIT_TERMINAL_PROMPT']='0'
    env['MATHLIB_CACHE_DIR']=str(home/'downloads')
    env['MATHLIB_NO_CACHE_ON_UPDATE']='1'
    lake=str(Path(lean).with_name('lake'))
    url='https://github.com/leanprover-community/mathlib4.git'
    def call(label,cmd,cwd):
        note('開始 '+label+'  時間制限なし')
        path=logs/(label+'.txt')
        with path.open('w') as f:
            proc=subprocess.Popen(cmd,cwd=cwd,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,errors='replace',start_new_session=True)
            try:
                for line in proc.stdout:
                    f.write(line);f.flush()
                    print(line.rstrip()[:300],flush=True)
                if proc.wait():raise RuntimeError(label+' 失敗。'+path.name+' を確認してください。')
            except BaseException:
                if proc.poll() is None:
                    try:os.killpg(proc.pid,signal.SIGKILL)
                    except ProcessLookupError:pass
                    proc.wait()
                raise
    global worklock
    worklock=(home/'lock').open('a')
    try:fcntl.flock(worklock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    except BlockingIOError:raise RuntimeError('同じローカル検査が実行中です')
    pin=home/'revision'
    if pin.exists():rev=pin.read_text().strip()
    elif os.getenv('PAPER04_REV'):rev=os.environ['PAPER04_REV']
    else:
        note('元の lake-manifest.json から Mathlib のコミット番号だけを読みます')
        entries=json.loads((project/'lake-manifest.json').read_text())['packages']
        rev=next((e.get('rev','') for e in entries if e.get('name')=='mathlib'),'')
    if not re.fullmatch('[0-9a-f]{40}',rev):raise RuntimeError('Mathlib の固定コミットを取得できません')
    note('Mathlib '+rev)
    repo=home/rev
    repo.mkdir(exist_ok=True)
    if not (repo/'.git').exists():call('git_init',['git','init','-q'],repo)
    if subprocess.run(["git","remote","get-url","origin"],cwd=repo,env=env,capture_output=True).returncode:call("git_remote",["git","remote","add","origin",url],repo)
    def head():
        r=subprocess.run(['git','rev-parse','--verify','HEAD'],cwd=repo,env=env,capture_output=True,text=True)
        return r.stdout.strip()
    if not head():
        call('git_fetch',['git','fetch','--depth=1','--progress','origin',rev],repo)
        call('git_checkout',['git','checkout','--detach',rev],repo)
    if head()!=rev:raise RuntimeError('Mathlib のコミットが一致しません')
    tc=(repo/'lean-toolchain').read_text().strip()
    if tc.split(':')[-1]!='v4.38.0-rc2':raise RuntimeError('Mathlib が指定する Lean と不一致 '+tc)
    pin.write_text(rev)
    targets=sorted(set('Mathlib/'+x.replace('.','/')+'.lean' for x in common+analysis))
    targets=[x for x in targets if (repo/x).is_file()]
    if not targets:raise RuntimeError('Mathlib ファイルがありません')
    def libraries():
        return [d/'.lake/build/lib/lean' for d in [repo]+sorted((repo/'.lake/packages').glob('*')) if (d/'.lake/build/lib/lean').is_dir()]
    marker=repo/'.paper04-ready'
    lib=repo/'.lake/build/lib/lean'
    def missing():return [x for x in targets if not (lib/Path(x).with_suffix('.olean')).is_file()]
    if not marker.exists() or missing() or os.getenv('PAPER04_REFETCH'):
        note('公式 Mathlib キャッシュ取得 '+str(len(targets))+' モジュールとその依存先')
        call('mathlib_cache',[lake,'exe','cache','get!' if os.getenv('PAPER04_REFETCH') else 'get']+targets,repo)
        if missing():raise RuntimeError('不足 '+str(missing()[:5]))
        marker.write_text(rev)
    env['LEAN_PATH']=os.pathsep.join(str(d) for d in libraries())
    note('ローカルライブラリ準備完了 '+str(len(libraries()))+' 件')
    return env,rev

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def compile_check(name,lean,folder,env,ns):
    src=(folder/(name+'.lean')).read_text()
    code,out=run(name,[lean,'-o',name+'.olean','-j1',name+'.lean'],folder,env)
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

common="""Tactic.ByContra Tactic.Linarith Tactic.NormNum Tactic.Ring Tactic.SplitIfs
Tactic.IntervalCases Tactic.Tauto Tactic.Convert Tactic.LinearCombination Tactic.Push
Tactic.Positivity Tactic.NormNum.Basic Data.Nat.Sqrt Tactic.Nlinarith Tactic.NormCast Tactic.ExactModCast Data.Nat.Find Data.Nat.GCD.Basic
Logic.Equiv.Basic GroupTheory.Perm.Basic Algebra.Group.End Algebra.Order.Ring.Int
Algebra.Order.Ring.Nat Data.Int.Interval Order.Interval.Finset.Int Order.Interval.Finset.Basic
Data.Finset.Basic Data.Finset.Card Data.Finset.Erase Data.Finset.SDiff Data.Finset.Insert
Data.Finset.Filter Data.Finset.Image Data.Finset.Dedup Data.List.ToFinset
Algebra.BigOperators.Group.List.Basic Algebra.BigOperators.Group.Finset.Basic
Algebra.Ring.Int.Basic Algebra.Order.Ring.Basic Data.Int.Cast.Lemmas""".split()
analysis="""Topology.MetricSpace.Basic Topology.MetricSpace.Defs Topology.Instances.Real.Basic Topology.MetricSpace.Pseudo.Defs
Topology.MetricSpace.Pseudo.Basic Topology.Instances.Real.Lemmas Topology.Instances.Real
Topology.Order.Basic Topology.Algebra.Order.Archimedean Algebra.Order.Archimedean.Basic
Data.Real.Archimedean Data.Real.Basic Analysis.Real.Basic Tactic.Positivity Tactic.Linarith""".split()

def check():

    args=sys.argv[1:]
    if len(args)>1:raise RuntimeError('python3 Paper04Local6/recheck.py [~/Documents/Research]')
    if not __debug__:raise RuntimeError('Python -O is not supported')
    src=root/'src'
    for row in (root/'SHA256.txt').read_text().splitlines():
        h,name=row.split('  ',1)
        if hashlib.sha256((root/name).read_bytes()).hexdigest()!=h:raise RuntimeError('File changed: '+name)
    files={f.stem:f.read_text(encoding='utf8') for f in src.glob('*.lean')}
    if len(files)!=4:raise RuntimeError('Expected four sources')
    def prints(s):return re.findall(r'^#print axioms (\S+)',s,re.M)
    orig=[d for s in files.values() for d in prints(s)]
    if len(orig)!=22 or any(re.search(r'\b(sorry|admit|axiom|native_decide)\b',s) for s in files.values()):
        raise RuntimeError('Source audit failed')
    g=files['DeficitGrowth']
    a=g.index('open Filter Topology')
    b=g.index('#check Data.central')
    lines=g[b:].splitlines(True)
    files['DeficitGrowth']=g[:a]+''.join(row for row in lines if 'ratioLimit' not in row)
    files['RatioCheck']=('import DeficitGrowth\nimport Mathlib\nnamespace Displacement\n'
        'set_option maxHeartbeats 30000000\nset_option maxRecDepth 12000\nopen scoped Classical\n'
        +g[a:b]+''.join(row for row in lines if 'ratioLimit' in row)+'end Displacement\n')
    if sorted(orig)!=sorted(d for s in files.values() for d in prints(s)):raise RuntimeError('Audit list mismatch')
    # Preserve all original declarations and reconstruct scope at each boundary.
    growth=files.pop('DeficitGrowth')
    growth=growth.replace('unfold a b; split_ifs <;> simp_all <;> omega','cases i <;> cases j <;> simp [a,b] at eq ⊢ <;> omega')
    growth=growth.replace('cases v <;> simp_all [later]', 'cases v <;> simp [later] at I ⊢').replace('cases w <;> simp_all [later]', 'cases w <;> simp [later] at J ⊢').replace('cases j <;> simp_all [first]', 'cases j <;> simp [first] at ne ⊢')
    stages=['GImports','GSetup','GPeel','GCentral','GFar','GBarrier','GTally','GBlocks','GStrip','GSmall','GSmall3','GKeepFour','GSmall4','DeficitGrowth']
    starts=[1,2,41,258,331,373,462,511,691,833,879,902,963,989]
    rows=growth.splitlines(True)
    assert [rows[k-1].split()[0] for k in starts]==['import','namespace','namespace','def','theorem','inductive','open','def','def','lemma','lemma','def','lemma','def']
    for i,(name,start,stop) in enumerate(zip(stages,starts,starts[1:]+[len(rows)+1])):
        pre='import '+stages[i-1]+'\n' if i else ''
        if i>=2:pre+=''.join(rows[1:4])
        if start in (258,331):pre+=''.join(rows[40:42])
        if start>462:pre+='open Finset\n'
        post='end Data\n' if stop in (258,331) else ''
        if i and i<len(stages)-1:post+='end Displacement\n'
        files[name]=pre+''.join(rows[start-1:stop-1])+'\n'+post
    full=files['DeficitTwoFull']
    markers=['theorem peel ', 'def core ', 'theorem choices00 ', 'theorem choices01 ', 'theorem choices10 ', 'theorem choices11 ', 'theorem baseDifferent ', 'theorem bound ', 'def side ', 'def missing ', 'inductive Route ']
    cuts=[0]+[full.index('\n'+m)+1 for m in markers]+[len(full)]
    parts=['DStart','DPeel','DCore','DCase00','DCase01','DCase10','DCase11','DBase','DBound','DSide','DMissing','DeficitTwoFull']
    assert cuts==sorted(cuts) and len(cuts)==len(parts)+1
    for idx,name in enumerate(parts):
        prefix=('import '+parts[idx-1]+'\nnamespace DeficitTwoFull\nset_option maxRecDepth 16000\nset_option maxHeartbeats 60000000\n') if idx else ''
        files[name]=prefix+full[cuts[idx]:cuts[idx+1]]+('\nend DeficitTwoFull\n' if idx+1<len(parts) else '')
    if sorted(orig)!=sorted(d for s in files.values() for d in prints(s)):raise RuntimeError('Split audit mismatch')
    note('原本4ファイルの照合 OK / 22宣言 / Lean 実行前')
    if args==['--audit']:return
    if args==['--python']:
        for f in ['CheckSquare.py','check_two.py']:
            code,out=run(f,[sys.executable,'-B',str(src/f)],logs,os.environ.copy())
            note(out)
            if code:raise RuntimeError(f)
        note('Python OK (Lean未実行)')
        return
    lean,env,_=env_for_project()
    global cache
    import fcntl
    key=[str(project),digest(Path(__file__)),digest(root/'SHA256.txt'),lean,str(Path(lean).stat().st_mtime_ns)]
    cache=Path.home()/'.cache/Paper04Local'/hashlib.sha256(repr(key).encode()).hexdigest()[:20]
    cache.mkdir(parents=True,exist_ok=True,mode=0o700)
    lock=(cache/'lock').open('a')
    try:fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    except BlockingIOError:raise RuntimeError('同じ検査が実行中です')
    failures=[]
    with tempfile.TemporaryDirectory(dir=Path.home(),prefix='Paper04-') as tmp:
        folder=Path(tmp)
        env['LEAN_PATH']=tmp
        def attempt(n,namespace,base,imports=None):
            s=files[n]
            if imports is not None:
                mods=['import Mathlib.'+p for p in imports if any((d/'Mathlib'/(p.replace('.','/')+'.olean')).is_file() for d in paths)]
                if not mods:raise RuntimeError('限定 import が見つかりません '+n)
                note(n+' 限定 import '+str(len(mods))+' 件')
                s=s.replace('import Mathlib\n','\n'.join(mods)+'\n',1)
            (folder/(n+'.lean')).write_text(s,encoding='utf8')
            (logs/(n+'.lean')).write_text(s,encoding='utf8')
            saved=cache/'stages'/n
            marker=saved/'stamp.json'
            use=n in stages[1:-1] and not os.getenv('PAPER04_FULL')
            if use and marker.exists():
                record=json.loads(marker.read_text())
                if record and n+'.olean' in record and all((saved/f).is_file() and digest(saved/f)==h for f,h in record.items()):
                    for f in record:shutil.copyfile(saved/f,folder/f)
                    note('前回通過済み '+n)
                    return
            try:
                compile_check(n,lean,folder,base,namespace)
                if n in stages[1:-1]:
                    saved.mkdir(exist_ok=True,parents=True)
                    if marker.exists():marker.unlink()
                    record={}
                    for f in folder.glob(n+'.*'):
                        if f.suffix=='.lean' or not f.is_file():continue
                        shutil.copyfile(f,saved/f.name)
                        record[f.name]=digest(f)
                    new=saved/'stamp.tmp'
                    new.write_text(json.dumps(record))
                    new.replace(marker)
            except RuntimeError as e:
                note(str(e))
                failures.append(n)
        note('A  欠損2の連結閾値 (Std)')
        for ix,part in enumerate(parts,1):
            note('[A %d/%d] %s'%(ix,len(parts),part))
            attempt(part,'DeficitTwoFull',env)
            if part in failures:
                if part!='DeficitTwoFull':failures.append('DeficitTwoFull')
                break
        if not failures:note('PAPER04 STD OK (6/6)')
        if args==['--std']:
            if failures:raise RuntimeError('Failed: '+', '.join(failures))
            return
        base,rev=prepare_local(lean,env)
        cache=cache/rev
        paths=[Path(d) for d in base['LEAN_PATH'].split(os.pathsep)]
        lib=[tmp]

        base['LEAN_PATH']=os.pathsep.join(lib+list(map(str,paths)))
        note('B  定理2と系3の整数評価')
        for i,n in enumerate(stages,1):
            note('[B %d/%d] %s'%(i,len(stages),n))
            attempt(n,'Displacement',base,common if i==1 else None)
            if n in failures:
                if n!='DeficitGrowth':failures.append('DeficitGrowth')
                break
        def skip(n):
            failures.append(n)
            note('Skipped '+n+' 依存先が未通過')
        note('C  定理1  M₂(2k+8) = 2k+8')
        if 'DeficitGrowth' in failures or 'DeficitTwoFull' in failures:skip('Bridge')
        else:attempt('Bridge','Displacement',base)
        note('D  系3 実数の極限')
        if 'DeficitGrowth' in failures:skip('RatioCheck')
        else:attempt('RatioCheck','Displacement',base,analysis)
        note('E  命題7 非対称変位')
        attempt('Primitive','DisplacementGap',base,common)
    if failures:raise RuntimeError('Failed or skipped: '+', '.join(failures))
    note('PAPER04 LEAN OK (22/22)')
if __name__=='__main__':
    try:check()
    except KeyboardInterrupt:note('Interrupted');sys.exit(130)
    except Exception as e:note('FAILED: '+str(e));sys.exit(1)
    finally:print('Report: ~/'+logs.name+'/report.txt',flush=True)

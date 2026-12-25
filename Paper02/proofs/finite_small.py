"""Run python3 Paper02Lean/recheck.py from the Lean project root."""
import threading,os,sys,time,tempfile,subprocess,signal,hashlib,re,json,shutil
from pathlib import Path
root=Path(__file__).resolve().parent
order=['Spider', 'Families', 'Fill', 'Lift', 'Check', 'Two', 'Rank', 'L3', 'L4', 'L5', 'L6', 'L7', 'L8', 'L9', 'L10', 'L11', 'L12', 'L13', 'L14', 'L15', 'L16', 'L17', 'L18', 'Mark', 'Long', 'Alpha', 'First', 'Double', 'Cross', 'Center', 'Final', 'Audit', 'SpiderConsequences', 'ThreeArms', 'OrbitBound']
order.append('PaperTwo')
project=root
logs=Path(tempfile.mkdtemp(dir=Path.home(),prefix="Paper02_log_"))
report=logs/'report.txt'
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
def digest(data):
    return hashlib.sha256(data).hexdigest()
def check():
    mode=['finite']
    if mode not in (['main'],['finite'],['audit']):raise RuntimeError('main | finite | audit')
    hashes=json.loads((root/'hashes.json').read_text())
    finite=['SpiderFinite']+sorted(p.stem for p in (root/'PFinite').glob('S?_*.lean'))
    groups=[('main',order),('PFinite',finite)]
    if len(order)!=36 or len(finite)!=180:raise RuntimeError('file count')
    src={};deps={}
    for group,names in groups:
        for i,n in enumerate(names):
            rel=group+'/'+n+'.lean'
            data=(root/rel).read_bytes()
            if digest(data)!=hashes[rel]:raise RuntimeError('File changed '+rel)
            s=data.decode()
            if re.search(r'\b(?:sorry|admit|axiom|native_decide)\b',s):raise RuntimeError('Review '+rel)
            src[n]=s
            deps[n]=set(re.findall(r'^import (\w+)',s,re.M))-{'Std'}
            if deps[n]-set(names[:i]):raise RuntimeError('import '+n)
    note('整合性・依存順 OK  36 + 180 files（Lean 実行前）')
    if mode==['audit']:return
    env=os.environ.copy()
    for key in ['LEAN_PATH','LEAN_SRC_PATH','LEAN_SYSROOT','LEAN_TOOLCHAIN']:
        env.pop(key,None)
    tc=Path(env.get('ELAN_HOME',str(Path.home()/'.elan'))).expanduser()/'toolchains'
    for v in ['4.19.0','4.38.0-rc2']:
        exe=tc/('leanprover--lean4---v'+v)/'bin/lean'
        if not exe.is_file():continue
        code,version=run('version'+v,[str(exe),'--version'],logs,env)
        if not code and 'version '+v+',' in version:break
    else:raise RuntimeError('Lean 4.19.0 または 4.38.0-rc2 が必要です')
    note(version.strip())
    big=mode==['finite']
    names=finite if big else order
    cache=Path.home()/'.cache'/'Paper02Lean'/digest((version+src['SpiderFinite']+(root/'recheck.py').read_text()).encode())
    if big:cache.mkdir(parents=True,exist_ok=True)
    if len(sys.argv)>1:raise RuntimeError('Run without arguments')
    names=['SpiderFinite']
    small=cache/digest(Path(__file__).read_bytes())
    small.mkdir(exist_ok=True)
    total=0
    for key in finite[1:]:
        raw=src[key]
        begins=[m.start() for m in re.finditer(r'^theorem legs_',raw,re.M)]
        end=raw.rindex('end FiniteProofs')
        if not begins or len(begins)!=raw.count('#print axioms '):raise RuntimeError(key)
        total+=len(begins)
        old=cache/(key+'-'+digest(raw.encode())+'.ok')
        if old.is_file() and old.read_text()=='passed':
            note('前回通過済み '+key)
            continue
        for offset in range(0,len(begins),5):
            piece=key+'Part'+str(offset)
            stop=begins[offset+5] if offset+5<len(begins) else end
            src[piece]=raw[:begins[0]]+raw[begins[offset]:stop]+raw[end:]
            deps[piece]={'SpiderFinite'}
            names.append(piece)
    if total!=14170:raise RuntimeError(str(total))
    note('検査対象 14170 件 / 5件ずつ / 旧版通過分は再利用')
    cache=small
    failures=set()
    with tempfile.TemporaryDirectory(dir=Path.home(),prefix='PaperTwo-') as tmp:
        folder=Path(tmp)
        env['LEAN_PATH']=tmp
        for i,n in enumerate(names,1):
            note('[%d/%d] %s'%(i,len(names),n))
            if deps[n]&failures:
                failures.add(n);note('Skipped '+n);continue
            token=cache/(n+'-'+digest(src[n].encode())+'.ok')
            reuse=big and i>1
            if reuse and token.is_file() and token.read_text()=='passed':
                note('以前の通過記録を使用 '+n);continue
            (folder/(n+'.lean')).write_text(src[n],encoding='utf8')
            args=[str(exe),'-j1']+([] if reuse else ['-o',n+'.olean'])+[n+'.lean']
            code,out=run(n,args,folder,env)
            try:
                if code or 'sorryAx' in out or 'uses '+chr(96)+'sorry'+chr(96) in out or (not reuse and not (folder/(n+'.olean')).is_file()):
                    raise RuntimeError('Lean exit '+str(code))
                ns={'ThreeArms':'ThreeArms','OrbitBound':'Spider.OrbitBound','SpiderFinite':'SpiderFinite'}.get(n,'FiniteProofs' if big else 'Spider')
                results=dict(re.findall(r"'([^']+)' (?:does not depend on any axioms|depends on axioms:\s*\[([^\]]*)\])",out))
                for decl in re.findall(r'^#print axioms (\S+)',src[n],re.M):
                    full=ns+'.'+decl
                    if full not in results:raise RuntimeError('Missing '+full)
                    if {x.strip() for x in results[full].split(',')}-{'','propext','Classical.choice','Quot.sound'}:
                        raise RuntimeError('Unexpected axioms '+full)
                    if not big:note(full+' ['+results[full]+']')
            except RuntimeError as e:
                failures.add(n);note(str(e)+' '+n+'\n'+out[:2200])
                if big:break
                continue
            if reuse:token.write_text('passed')
            note('Passed: '+n)
    if failures:raise RuntimeError('Failed or skipped: '+', '.join(sorted(failures)))
    note('PAPER02 FINITE OK (14170 families, positive cases only)' if big else 'PAPER02 MAIN OK (36/36)')
if __name__=='__main__':
    try:check()
    except KeyboardInterrupt:note('Interrupted');sys.exit(130)
    except Exception as e:note('FAILED: '+str(e));sys.exit(1)
    finally:print('Report:',report,flush=True)

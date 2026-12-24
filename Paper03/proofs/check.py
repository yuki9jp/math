"""Run with python check.py test, or lake env python path/to/check.py lean.
Spider uses its own pinned lean-toolchain and should run outside lake env."""
from pathlib import Path
import os,sys,subprocess,re,hashlib
if not __debug__:raise RuntimeError('Do not run with -O')
root=Path(__file__).resolve().parent
order=['PathClassification', 'Endpoint', 'Ordinary', 'Separation', 'Runs4', 'Runs5', 'Runs6', 'Runs7', 'Runs8', 'Runs9', 'Runs10']
tests=['separate.py', 'verify.py']
spider='Spider' in order
mode=sys.argv[1] if len(sys.argv)>1 else 'test'
if mode not in ('test','lean','quick','audit'):sys.exit('test | lean | quick | audit')
for line in (root/'SHA256.txt').read_text().splitlines():
    h,f=line.split('  ',1)
    if hashlib.sha256((root/f).read_bytes()).hexdigest()!=h:sys.exit('File changed: '+f)
assert set(order)=={p.stem for p in root.glob('*.lean')}
for i,mod in enumerate(order):
    s=(root/(mod+'.lean')).read_text(encoding='utf8')
    if re.search(r'\b(sorry|admit|axiom|native_decide)\b',s):sys.exit('Review '+mod)
    for dep in re.findall(r'^import (\w+)',s,re.M):
        assert dep in order[:i] or dep in ['Std','Lean','Mathlib','Init'],(mod,dep)
print('Integrity and import order OK:',len(order),'files. Lean has not yet run.',flush=True)
if mode=='audit':sys.exit(0)
if mode=='test':
    for f in tests:subprocess.run([sys.executable,f],cwd=root,check=True)
    if not tests:print('No Python certificates in this group. Run lean mode.')
    sys.exit(0)
cwd=root if spider else Path.cwd()
if cwd not in [root,*root.parents]:sys.exit('Place this folder under your current project root.')
env=os.environ.copy()
env['LEAN_PATH']=str(root)+os.pathsep+env.get('LEAN_PATH','')
import tempfile
logs=Path(tempfile.mkdtemp(prefix='logs_',dir=root))
print('Logs:',logs,flush=True)
version=subprocess.check_output(['lean','--version'],cwd=cwd,env=env,text=True)
print(version,flush=True)
(logs/'version.txt').write_text(version,encoding='utf8')
if spider and 'version 4.19.0,' not in version:sys.exit('Use Lean 4.19.0 from outside lake env')
if mode=='quick' and 'AllDepth' in order:order=order[:4]
failed=set()
for name in order:
    src=root/(name+'.lean')
    p=src.relative_to(cwd)
    log=logs/(name+'.txt')
    deps=set(re.findall(r'^import (\w+)',src.read_text(encoding='utf8'),re.M))
    if deps & failed:
        failed.add(name)
        reason='Skipped '+name+' due to '+', '.join(sorted(deps & failed))
        log.write_text(reason+'\n',encoding='utf8')
        print(reason,flush=True)
        continue
    print('Checking',name,flush=True)
    with log.open('wb') as f:
        result=subprocess.run(['lean','-o',str(p.with_suffix('.olean')),str(p)],cwd=cwd,env=env,stdout=f,stderr=subprocess.STDOUT)
    t=log.read_text(encoding='utf8',errors='replace')
    reasons=[]
    if result.returncode:reasons.append('exit '+str(result.returncode))
    if 'sorryAx' in t or 'uses `sorry`' in t:reasons.append('incomplete proof')
    for row in re.findall(r'depends on axioms:\s*\[([^\]]*)\]',t):
        if {x.strip() for x in row.split(',') if x.strip()}-{'propext','Classical.choice','Quot.sound'}:
            reasons.append('unexpected axioms '+row)
    for thm in re.findall(r'^#print axioms (\S+)',src.read_text(encoding='utf8'),re.M):
        if not any(thm in line and 'axiom' in line for line in t.splitlines()):
            reasons.append('missing axiom output '+thm)
    if reasons:
        failed.add(name)
        with log.open('a',encoding='utf8') as out:out.write('\ncheck error: '+' / '.join(reasons)+'\n')
        print('Failed:',log,flush=True)
    else:
        print('Passed:',name,flush=True)
if failed:sys.exit('Failed or skipped: '+', '.join(sorted(failed)))
(logs/'result.txt').write_text('Compiled '+str(len(order))+' files. Mode '+mode+'\n'+'\n'.join(order))
print('Compiled',len(order),'files. Review declaration types and axioms in',logs)

"""Rebuild finite proofs from PFinite, without consulting any saved result."""
from pathlib import Path
import os, subprocess, re, ast, hashlib, json, concurrent.futures, argparse, tempfile, shutil
if not __debug__:raise RuntimeError('Do not use -O')
os.chdir(Path(__file__).resolve().parent)
ap=argparse.ArgumentParser()
ap.add_argument('--jobs',type=int,default=2)
ap.add_argument('--first',type=int,default=1,help='1-based, inclusive')
ap.add_argument('--last',type=int,default=14170,help='inclusive')
args=ap.parse_args()
assert 1<=args.first<=args.last<=14170 and args.jobs>=1
version=subprocess.check_output(['lean','--version'],text=True)
if 'version 4.19.0,' not in version:raise RuntimeError(version)
print(version,flush=True)
manifest=json.loads(Path('hashes.json').read_text())
todo=[]
for p in sorted(Path('PFinite').glob('S?_*.lean')):
 assert hashlib.sha256(p.read_bytes()).hexdigest()==manifest[str(p)]
 todo+=re.findall(r'theorem (legs_\S+) : Covered (\[.*?\]) := by\n  apply certify _ (\[.*?\])',p.read_text())
assert len(todo)==14170 and len(set(t[0] for t in todo))==14170
assert hashlib.sha256(Path('SpiderFinite.lean').read_bytes()).hexdigest()==manifest['PFinite/SpiderFinite.lean']
out=Path(tempfile.mkdtemp(prefix='run-',dir='.')).resolve()
print('Output',out,flush=True)
env=dict(os.environ,LEAN_PATH=str(out))
def verify(n,src,names,build=False):
 (out/(n+'.lean')).write_text(src)
 cmd=['lean','-j1']+(['-o',n+'.olean'] if build else [])+[n+'.lean']
 p=subprocess.run(cmd,env=env,cwd=out,capture_output=True,text=True)
 s=p.stdout+p.stderr
 (out/(n+'.txt')).write_text(s)
 if p.returncode or 'sorryAx' in s or 'error:' in s or 'uses `sorry`' in s:raise RuntimeError(n+' failed; inspect output')
 lines=re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]",s)
 assert [x for x,a in lines]==names,(names,s[-300:])
 assert all(set(a.split(', '))<={'propext','Quot.sound','Classical.choice'} for x,a in lines)
for name in ('SpiderFinite','Micro'):
 verify(name,Path(name+'.lean').read_text(),['SpiderFinite.certify','SpiderFinite.allSites'] if name=='SpiderFinite' else ['Micro.finish'],True)
verify('Exception',Path('Exception.lean').read_text(),['SiteException.forbidden','SiteException.exactSites'])
def block(i):
 stop=min(i+8,args.last)
 src='import Micro\nopen SpiderFinite\nnamespace FiniteProofs\nset_option maxRecDepth 16000\nset_option maxHeartbeats 200000000\n'
 decls=[]
 for name,L,C in todo[i:stop]:
  ps=[]
  for m in ast.literal_eval(L):ps+=[0]+list(range(len(ps)+1,len(ps)+m))
  src+=f'theorem {name} : Covered {L} := by\n'
  if name=='legs_1_1_1_1_3':
   src+=f'  apply certify _ {C}\n  decide +kernel\n'
  else:
   src+=f'  apply Micro.finish _ {len(ps)} {ps} {C} <;> decide +kernel\n'
  src+=f'#print axioms {name}\n'
  decls.append('FiniteProofs.'+name)
 verify(f'Fresh{i:05}',src+'end FiniteProofs\n',decls)
 print(f'Passed {i+1}–{stop}',flush=True)
with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
 list(pool.map(block,range(args.first-1,args.last,8)))
print('Kernel checks OK for ordinals',args.first,'to',args.last)

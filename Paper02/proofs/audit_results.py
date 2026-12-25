"""Offline cross-check of saved logs, statements and original manifest. Does not run Lean."""
from pathlib import Path
import sys, os, re, hashlib, json, collections, ast
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError('Run without -O')
hashes=json.loads(Path('hashes.json').read_text())
assert len(hashes)==216
for n,h in hashes.items():
 assert hashlib.sha256(Path(n).read_bytes()).hexdigest()==h,n
assert Path('SpiderFinite.lean').read_bytes()==Path('PFinite/SpiderFinite.lean').read_bytes()
assert 'PAPER02 MAIN OK (36/36)' in Path('main.log').read_text()
ordered={}
orig={}
for p in sorted(Path('PFinite').glob('S?_*.lean')):
 rows=re.findall(r'^theorem (legs_\S+) : Covered (\[.*?\]) := by\n  apply certify _ (\[.*?\])',p.read_text(),re.M)
 orig[p.stem]=[n for n,_,_ in rows]
 for n,L,C in rows:
  assert n not in ordered and n=='legs_'+'_'.join(map(str,ast.literal_eval(L)))
  ordered[n]=(L,C)
assert len(ordered)==14170
seen={}
def add(name,method,source):
 assert name in ordered and name not in seen,(name,method,source)
 seen[name]=(method,source)
def logged(s):
 assert not re.search('sorryAx|error:|uses .sorry.',s)
 out=[]
 for name,axs in re.findall(r"'FiniteProofs\.(legs_[0-9_]+)' depends on axioms: \[([^\]]*)\]",s):
  assert set(axs.split(', '))<={'propext','Classical.choice','Quot.sound'}
  out.append(name)
 return out
def decl(s):
 assert not re.search(r'\b(?:sorry|admit|axiom|native_decide)\b',s)
 rows=re.findall(r'^theorem (legs_[0-9_]+) : Covered (\[.*?\]) := by',s,re.M)
 for n,L in rows:assert ordered[n][0]==L
 return [n for n,L in rows]
direct=Path('direct')
for p in sorted(direct.glob('*.lean')):
 names=decl(p.read_text())
 if not names:continue
 log=direct/('parallel'+p.stem[4:]+'.log') if p.stem.startswith('Case') else p.with_suffix('.log')
 assert logged(log.read_text())==names,p
 for n in names:add(n,'Lean direct',str(p))
assert set(seen)==set(list(ordered)[5480:5520])
for method in ['Quick','Micro']:
 assert "'"+method+".finish' depends on axioms: [propext, Classical.choice, Quot.sound]" in Path(method+'.txt').read_text()
assert Path("exception.log").read_text().splitlines()==["'SiteException."+n+"' depends on axioms: [propext, Classical.choice, Quot.sound]" for n in ["forbidden","exactSites"]]
for group in ['quick','micro','groups','first']:
 for p in sorted(Path(group).glob('*.lean')):
  s=p.read_text()
  names=decl(s)
  assert names and logged(p.with_suffix('.txt').read_text())==names,p
  data=re.findall(r'^  apply (Quick|Micro).finish _ (\d+) (\[.*?\]) (\[.*?\]) <;> decide \+kernel$',s,re.M)
  if 'legs_1_1_1_1_3' in names:
   k='legs_1_1_1_1_3'
   assert f'  apply certify _ {ordered[k][1]}\n  decide +kernel\n#print axioms {k}' in s
   add(k,'Lean certify',str(p))
   names.remove(k)
  assert len(data)==len(names),p
  for name,(alg,n,ps,codes) in zip(names,data):
   L,C=ordered[name]
   par=[]
   for k in ast.literal_eval(L):par+=[0]+list(range(len(par)+1,len(par)+k))
   assert len(par)==int(n) and ast.literal_eval(ps)==par and codes==C
   add(name,'Lean '+alg,str(p))
print(collections.Counter(m for m,p in seen.values()))
assert set(seen)==set(ordered),len(seen)
with Path('index.tsv').open('w',encoding='utf-8') as f:
 print('ordinal','declaration','sites','method','source',sep='\t',file=f)
 total=0
 for i,(n,(L,_)) in enumerate(ordered.items(),1):
  count=sum(ast.literal_eval(L))+1-int(n=='legs_1_1_1_1_3')
  total+=count
  print(i,'FiniteProofs.'+n,count,*seen[n],sep='\t',file=f)
assert total==464892
print('Audit OK:',len(seen),'families,',total,'sites.')

"""Reproduce Sections 6-7. Optional argument: output directory for CSV files."""
import json,re,ast,sys,csv
if not __debug__: raise RuntimeError("Assertions required")
domains=[['s','short_side','m','j','all_v','seed_id','extend_first','a0','b0']]
starts=[['s','seed_id','n','p','ranks']]
classes=[['s','mode','min_n','isolated_n','continuous_from','lean_name']]
from pathlib import Path
D=Path(__file__).resolve().parents[1]/'proofs'
sys.path.insert(0,str(D))
from verify import check,impossible
txt=(D/'PathClassification.lean').read_text()
for s in range(2,11):
 src=txt if s<4 else (D/f'Runs{s}.lean').read_text()
 for mode,flag in [('alpha','true'),('ordinary','false')]:
  name=mode+str(s) if s<4 else mode
  full=('PathAudit' if s<4 else f'Runs{s}')+'.'+name
  line=next(l for l in src.splitlines() if l.startswith('theorem '+name+' '))
  assert f'AllAt n {s} {flag} ↔' in line and f'{s+1}≤n' in line
  rhs=line.split('↔')[1].split(':=')[0].strip().split(' ∨ ')
  assert rhs[-1].endswith('≤n') and all(v.startswith('n=') for v in rhs[:-1])
  classes.append([s,mode,s+1,' '.join(v[2:] for v in rhs[:-1]),rhs[-1][:-2],full])
for s in range(3,11):
 if s==3: seeds=[(int(p),ast.literal_eval(w)) for p,w in re.findall(r'theorem cert\d+ : SeedOK \d+ 3 (\d+) \d+ \d+ \(seq (\[.*?\])\)',txt)]
 else:seeds=json.loads((D/f'Runs{s}.json').read_text())['seeds']
 for idx,(p,w) in enumerate(seeds):
  check(w,s,p,True)
  starts.append([s,idx,len(w),p,' '.join(map(str,w))])
 def test(m,j,side,ray):
  l,r=(j,m) if side else (m,j)
  for idx,(p,w) in enumerate(seeds):
   q=len(w)-s-1-p
   if l<p or r<q or (l-p)%2 or (r-q)%2:continue
   a,b=(l-p)//2,(r-q)//2
   x,y=w[0],w[-1]
   u=m>=40
   z=ray and side;v=ray and not side
   for rev,(A,B,X,Y,Z,V) in enumerate([(a,b,x,y,z,v),(b,a,y,x,v,z)]):
    if (not(A or u or Z) or A>Y) and (not(B or u or V) or B>A+X and V>=Z):
     domains.append([s,'R' if side else 'L',m,j,int(ray),idx,'R' if rev else 'L',a,b])
     return True
  return False
 T=8 if s==3 else 2*s+2-s%2
 cnt=0;hi=0;fail=[]
 for m in range(42):
  for side in (0,1):
   for par in (0,1):
    j=max(m,T-m);j+=(par-j)%2
    while j<110:
     cnt+=1;hi=max(hi,j)
     if test(m,j,side,True):break
     if not test(m,j,side,False):fail.append((m,j,side));break
     j+=2
    else:fail.append(('overflow',m,j,side))
 print(s,len(seeds),cnt,hi,max(len(w) for p,w in seeds),len(fail),fail[:4])
 assert not fail and len(seeds)>0
for s,n,p in [(2,7,2),(2,9,1),(2,11,3),(3,11,3),(4,13,6)]:impossible(n,s,p,True)
for s,n,p in [(2,4,1),(2,5,1),(2,7,2),(3,5,1),(3,7,2),(3,8,2)]:impossible(n,s,p,False)
for n,s in [(10,2),(13,2),(19,6)]:
 if n==10:
  for pos,w in re.findall(r'apply useBlock 10 (\d+) \d+ \d+ 0 0 \(seq (\[.*?\])\)',txt):
   w=ast.literal_eval(w);check(w,s,int(pos),True)
   print(pos,''.join(str(x if i%2==0 else n-1-x) for i,x in enumerate(w)))
 if n==19:
  w=json.loads((D/'Runs6.json').read_text())['direct']['alpha19'][1];print(w,[x if i%2==0 else n-1-x for i,x in enumerate(w)])
for s in [2,3]:
 for n in ([6,8,9,10,11] if s==2 else [6,9,10,11]):
  block=txt.split(f'theorem ordinary{s}yes{n} ')[1].split('theorem ')[0]
  ww=re.findall(r'apply plain \(seq (\[.*?\])',block)
  print(s,n,len(ww))
  assert len(ww)==n-s
  for p,w in enumerate(ww):check(ast.literal_eval(w),s,p,False)

assert (len(classes)-1,len(starts)-1,len(domains)-1)==(18,1101,2035)
if len(sys.argv)==2:
 out=Path(sys.argv[1]);out.mkdir(exist_ok=True,parents=True)
 for name,data in [('classification',classes),('seeds',starts),('domains',domains)]:
  with (out/(name+'.csv')).open('w',encoding='utf8',newline='') as file:
   csv.writer(file,lineterminator='\n').writerows(data)

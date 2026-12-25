"""Read the paper's classification table, compare all 18 Lean statements,
and independently check the exported rank seeds and extension domains."""
import csv,re
from pathlib import Path
root=Path(__file__).resolve().parents[1]
if not __debug__: raise RuntimeError('Run with assertions enabled')
def csvrows(name):
    with (root/'results'/(name+'.csv')).open(encoding='utf8') as f:
        return list(csv.DictReader(f))
tex=(root/'manuscript/Paper03_JA.tex').read_text(encoding='utf8')
rows=csvrows('classification')
assert len(rows)==18
for s in range(2,11):
    line=next(t for t in tex.splitlines() if t.startswith(str(s)+' & $\\{'))
    for field,mode in zip(line.split('&')[1:],('alpha','ordinary')):
        r,=[item for item in rows if item['s']==str(s) and item['mode']==mode]
        numbers=[int(x) for x in re.findall('[0-9]+',field)]
        assert numbers==list(map(int,r['isolated_n'].split()))+[int(r['continuous_from'])]
        assert int(r['min_n'])==s+1
def checkpath(f,p,s):
    n=len(f)
    assert sorted(f)==list(range(n))
    d=[abs(x-y) for x,y in zip(f,f[1:])]
    assert sorted(d)==list(range(1,n))
    assert d[p:p+s]==list(range(n-1,n-1-s,-1))
    assert any(all((x<t)!=(y<t) for x,y in zip(f,f[1:])) for t in range(1,n))
ten=re.findall(r'(\d)&\\texttt\{(\d{10})\}',tex)
assert sorted(int(p) for p,f in ten)==list(range(8))
for p,f in ten:checkpath(list(map(int,f)),int(p),2)
seq=re.search(r'\((6,18,0,[0-9,]+)\)',tex)[1]
checkpath(list(map(int,seq.split(','))),1,6)
seeds={}
for row in csvrows('seeds'):
    s,i,n,p=map(int,(row[k] for k in ['s','seed_id','n','p']))
    w=list(map(int,row['ranks'].split()))
    assert len(w)==n and 0<=p<n-s
    for parity in range(2):
        assert sorted(w[parity::2])==list(range(len(w[parity::2])))
    checkpath([z if j%2==0 else n-1-z for j,z in enumerate(w)],p,s)
    assert (s,i) not in seeds
    seeds[s,i]=p,n-1-s-p,w[0],w[-1]
assert len(seeds)==1101
groups={}
for row in csvrows('domains'):
    s,m,j,v,i,a,b=map(int,(row[k] for k in ['s','m','j','all_v','seed_id','a0','b0']))
    p,q,x,y=seeds[s,i]
    right=row['short_side']=='R'
    assert (p+2*a,q+2*b)==((j,m) if right else (m,j))
    assert min(a,b)>=0 and v in (0,1)
    A=(a,int(m>=40),v*int(right))
    B=(b,int(m>=40),v*int(not right))
    if row['extend_first']=='R':A,B,x,y=B,A,y,x
    if any(A):assert A[0]>y
    if any(B):assert B[0]>A[0]+x and all(u>=t for u,t in zip(B[1:],A[1:]))
    groups.setdefault((s,right,m,j%2),[]).append((j,v))
count=0
for s in range(3,11):
    T=8 if s==3 else 2*s+2-s%2
    for right in (False,True):
        for m in range(42):
            for parity in (0,1):
                group=groups.pop((s,right,m,parity))
                start=max(m,T-m)
                start+=(parity-start)%2
                assert group==[(start+2*i,int(i==len(group)-1)) for i in range(len(group))]
                count+=len(group)
assert not groups and count==2035
print('OK: 18 table cells, 9 explicit labellings, 1101 seeds, 2035 domains, 1344 tails.')

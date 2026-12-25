"""Cross-check the printed tables against the manuscript. Python 3."""
import re
from pathlib import Path
if not __debug__:
    raise RuntimeError("Run without -O")
src=(Path(__file__).resolve().parents[1]/'manuscript/Paper02_JA.tex').read_text()
rows={}
for line in src.splitlines():
    match=re.fullmatch(r'(\d+) & (\d+) & (\d+) & (\d+) & (\d+) & \\texttt\{([0-9A-H]+)\}\\\\',line)
    if not match: continue
    j,r,i,o,x=map(int,match.groups()[:5])
    w=[int(c,18) for c in match[6]]
    sums=[a+b for a,b in zip(w,w[1:])]
    assert sorted(w[::2])==list(range(r+1)) and sorted(w[1::2])==list(range(r))
    assert sorted(sums)==list(range(2*r)) and sums[i:i+2]==[o,1-o]
    assert (w[0],w[-1])==(x,r-x)
    rows[j]=(r,i,o,x)
assert sorted(rows)==list(range(1,25))
def valid(L,p,o,j):
    r,i,t,x=rows[j]
    a=(p-i)//2
    b=L-r-a
    return t==o and i+2*a==p and (a==0 or a>r-x) and (b==0 or b>a+x)
counts=[]
for L in range(3,19):
    count=0
    for p in range(L):
        for o in range(2):
            if p==L-1 and (o==1 or L==3 or L%2==0):continue
            if (p,o)==(L-2,1) or (L,p,o) in [(4,1,0),(4,2,0),(5,3,0)]:continue
            assert any(valid(L,p,o,j) for j in rows),(L,p,o)
            count+=1
    counts.append(count)
assert counts==[3,3,7,9,12,13,16,17,20,21,24,25,28,29,32,33]
print('Section 5:',len(rows),'rows,',sum(counts),'cases')
for o in (0,1):
    line=next(s for s in src.splitlines() if s.startswith('o='+str(o)+'&'))
    js=list(map(int,line.rstrip(chr(92)).split('&')[1:]))
    assert len(js)==18
    for p,j in enumerate(js):
        r,i,t,x=rows[j]
        assert valid(19,p,o,j) and 19-r-(p-i)//2>0
table=src.split('各脚のラベル')[1].split('\\bottomrule')[0].replace(chr(92)*2+'\n&&&&&',' ')
cases=0
for line in table.splitlines():
    if not re.match(r'^\d+ &',line):continue
    L,pos,C,t,d,data=line.split('&')
    L,C,t,d=map(int,(L,C,t,d))
    arms=[list(map(int,s.split(','))) for s in re.findall(r'\(([0-9,]+)\)',data)]
    assert len(arms)==3 and all(len(a)==L for a in arms)
    assert sorted([C]+sum(arms,[]))==list(range(3*L+1))
    assert C<t and 0<=C+(d+1)*L-t<L
    weights=[[abs(a-b) for a,b in zip([C]+arm,arm)] for arm in arms]
    assert sorted(sum(weights,[]))==list(range(1,3*L+1))
    assert [abs(a-b) for arm in arms for a,b in zip([C]+arm,arm) if (a<t)==(b<t)]==[L]*d
    if '*' in pos: assert [w[0] for w in weights[:2]]==[3*L,3*L-1]
    else:
        p,o=map(int,re.findall('[0-9]+',pos))
        assert weights[0][::-1][p:p+2]==[3*L-o,3*L-1+o]
    cases+=1
assert cases==7
print('Section 6: 36 starting positions and 7 short constructions OK')

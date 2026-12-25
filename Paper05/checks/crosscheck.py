"""Reconcile Table 8, CSV exports and reported maxima. Run from any directory."""
import re, csv, math
from pathlib import Path
from collections import Counter
if not __debug__: raise RuntimeError('Assertions required')
root=Path(__file__).resolve().parents[1]
tex=(root/'manuscript/Paper05_JA.tex').read_text(encoding='utf8')
body=tex.split('最大値達成数')[1].split('bottomrule')[0]
table=[list(map(int,re.findall('[0-9]+',x.replace(',','')))) for x in body.splitlines() if re.match('[1-8]&',x)]
def read(name):
    with (root/'results'/(name+'.csv')).open(encoding='utf8') as f: return list(csv.DictReader(f))
def pairs(v): return [tuple(map(int,t.split(':'))) for t in v.split()]
trees=read('trees')
assert len(trees)==4995
summary=[list(map(int,row.values())) for row in read('summary')]
assert len(summary)==8 and summary==table
for q,c,n,full,maximum,att in summary:
    group=[row for row in trees if int(row['q'])==q]
    assert c==math.factorial(q) and len(group)==len(set(r['edges_by_weight'] for r in group))==n
    assert sum(int(r['B'])==q for r in group)==full==2**(q-1)
    counts=Counter(int(r['N']) for r in group)
    assert max(counts)==maximum==5*2**q//3 and counts[maximum]==att
    for row in group:
        edges=pairs(row['edges_by_weight']); pick=pairs(row['one_maximum_choice'])
        assert [b-a for a,b in edges]==list(range(1,q+1))
        assert len(pick)==len(set(k for k,p in pick))==int(row['B'])
        assert int(row['attains_max_N'])==int(int(row['N'])==maximum)
        widths={k:j+1 for j,(k,p) in enumerate(pick)}
        lift=[i+sum(w for k,w in widths.items() if k<i) for i in range(q+1)]
        diffs=[lift[b]-lift[a] for a,b in edges]
        for k,p in pick:diffs.extend(abs(lift[k]+j-lift[p]) for j in range(1,widths[k]+1))
        assert sorted(diffs)==list(range(1,len(diffs)+1))
print('OK: 8 table rows, 4995 distinct labelled trees and witnesses.')

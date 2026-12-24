"""Reproduce the finite table and independently count pairwise compatible choices."""
import csv,sys
from pathlib import Path
from math import factorial
from itertools import combinations
if not __debug__: raise RuntimeError("Assertions required")
root=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(root/'Paper05Fix4'/'src'))
from slots import optimize,alltrees
out=Path(sys.argv[1]) if len(sys.argv)>1 else root/'regenerated'
out.mkdir(exist_ok=True,parents=True)

def insert(E,chosen):
    # Each selected gap receives exactly one leaf.
    gaps={k for k,p in chosen}
    if len(gaps)!=len(chosen):return False
    lab=[i+sum(k<i for k in gaps) for i in range(len(E)+1)]
    weights=[abs(lab[x]-lab[y]) for x,y in E]
    weights += [abs(lab[k]+1-lab[p]) for k,p in chosen]
    return sorted(weights)==list(range(1,len(weights)+1))

def independent(E):
    q=len(E)
    V=[(k,p) for k in range(q) for p in range(q+1) if insert(E,[(k,p)])]
    edges={v:set() for v in V}
    for v,w in combinations(V,2):
        if insert(E,[v,w]):edges[v].add(w)
    def count(left):
        n,b=1,0
        for v in left:
            size,height=count(left & edges[v])
            n+=size;b=max(b,height+1)
        return n,b
    return count(set(V))

def fmt(pairs):return ' '.join(f'{i}:{j}' for i,j in pairs)
with (out/'trees.csv').open('w',newline='') as file,(out/'summary.csv').open('w',newline='') as table:
    wr=csv.writer(file,lineterminator='\n'); totals=csv.writer(table,lineterminator='\n')
    wr.writerow(['q','id_within_q','edges_by_weight','N','B','one_maximum_choice','attains_max_N'])
    totals.writerow(['q','candidates','trees','full','max_N','attainers'])
    for q in range(1,9):
        values=[];full=0
        for idx,E in enumerate(alltrees(q),1):
            N,B,seq=optimize(E)
            assert independent(E)==(N,B),(E,N,B)
            witness=[(k,p) for _,k,p in seq]
            assert B==len(witness) and insert(E,witness)
            values.append(N);full+=int(B==q)
            wr.writerow([q,idx,fmt(E),N,B,fmt(witness),int(N==5*2**q//3)])
        assert max(values)==5*2**q//3 and full==2**(q-1)
        row=[q,factorial(q),len(values),full,max(values),values.count(max(values))]
        totals.writerow(row);print(*row,flush=True)

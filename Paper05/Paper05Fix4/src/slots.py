"""Fixed graceful tree. Edge endpoints must already be the labels 0..q."""
from itertools import product,combinations
from math import factorial
if not __debug__:raise RuntimeError('Assertions required')
def valid(E):
    n=len(E)+1
    if sorted(abs(x-y) for x,y in E)!=list(range(1,n)):return False
    par=list(range(n))
    def root(x):
        while x!=par[x]:x=par[x]
        return x
    for x,y in E:
        if not (0<=x<n and 0<=y<n):return False
        a,b=root(x),root(y)
        if a==b:return False
        par[a]=b
    return True

def literal(E,A,widths):
    def lift(x):return x+sum(r for (_,k,_),r in zip(A,widths) if k<x)
    W=[abs(lift(x)-lift(y)) for x,y in E]
    for (_,k,p),r in zip(A,widths):
        W.extend(abs(lift(k)+j-lift(p)) for j in range(1,r+1))
    return sorted(W)==list(range(1,len(W)+1))

def candidates(E):
    assert valid(E)
    q=len(E)
    groups={}
    for k in range(q):
        cross={abs(x-y) for x,y in E if min(x,y)<=k<max(x,y)}
        t=q-len(cross)
        if cross!=set(range(t+1,q+1)):continue
        assert t not in groups
        groups[t]=[(t,k,p) for p in [k-t,k+t+1] if 0<=p<=q]
    return [groups[t] for t in sorted(groups)]

def can_add(s,item):
    _,k,p=item
    x,y=2*k+1,2*p
    u,v=min(x,y),max(x,y)
    if s is None:return x,x,u,v
    a,b,c,d=s
    if u<=a and b<=v and (x<c or d<x):
        return min(a,x),max(b,x),min(c,u),max(d,v)

def optimize(E):
    # State values count all choices, track the optimum and one witness.
    states={None:(1,0,None)}
    for group in candidates(E):
        nxt=states.copy()
        for s,(count,best,path) in states.items():
            for item in group:
                target=can_add(s,item)
                if target is None:continue
                n,b,ptr=nxt.get(target,(0,-1,None))
                if best+1>b:b,ptr=best+1,(item,path)
                nxt[target]=(count+n,b,ptr)
        states=nxt
    _,size,ptr=max(states.values(),key=lambda z:z[1])
    answer=[]
    while ptr is not None:
        item,ptr=ptr;answer.append(item)
    return sum(v[0] for v in states.values()),size,answer[::-1]

def alltrees(q):
    for row in product(*(range(q+1-w) for w in range(1,q+1))):
        E=[(x,x+i+1) for i,x in enumerate(row)]
        if valid(E):yield E

def verify(q):
    trees=full=sets=checks=0
    first=None
    for E in alltrees(q):
        trees+=1
        groups=candidates(E)
        single={(k,p) for k in range(q) for p in range(q+1) if literal(E,[(0,k,p)],[1])}
        assert single=={(k,p) for g in groups for t,k,p in g}
        n,best,seq=optimize(E)
        assert len(seq)==best and literal(E,seq,range(1,best+1))
        full+=int(best==q)
        nested=all(x<=a and b<=y for (a,b),(x,y) in zip(E,E[1:]))
        assert nested==(best==q)
        if q>6:continue
        cnt=0;mx=0;complete=0
        for sel in product(*[[None]+g for g in groups]):
            A=[z for z in sel if z is not None];sets+=1
            ok=all(literal(E,[x,y],[1,1]) for x,y in combinations(A,2))
            if ok:
                cnt+=1;mx=max(mx,len(A))
                complete+=int(len(A)==q)
                for r in product((1,2),repeat=len(A)):
                    assert literal(E,A,r);checks+=1
            elif first is None:first=(E,A)
        assert (cnt,mx)==(n,best)
        assert complete==2*int(nested)
    assert full==2**(q-1)
    print(q,factorial(q),trees,full,sets,checks,flush=True)
    if q<=4 and first:print('incompatible',first)
if __name__=='__main__':
    print('q raw trees full families widths (last two only through 6)')
    for q in range(1,9):verify(q)

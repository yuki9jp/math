"""All solutions for one symmetric displacement multiset for each n.
Enumerate placements of positive and negative differences independently."""
if not __debug__:raise RuntimeError('Enable assertions')
def solve(n):
    D=[n-2]+list(range(n-3,6,-2))+[4,2,2]
    assert len(D)==n//2 and sum(D)+2==(n//2)**2
    steps=[s*d for d in D for s in (1,-1)]
    sols=set()
    p=[-1]*n
    def rec(j,used):
        if j==n:
            sols.add(tuple(p));return
        d=steps[j]
        for x in range(max(0,-d),min(n,n-d)):
            y=x+d
            if p[x]!=-1 or y in used:continue
            p[x]=y
            rec(j+1,used|{y})
            p[x]=-1
    rec(0,set())
    assert sols
    seen={next(iter(sols))}
    while True:
        new={p for p in sols if any(any(x==y for x,y in zip(p,q)) for q in seen)}
        if new==seen:break
        seen=new
    assert 0<len(seen)<len(sols)
    return len(sols),len(seen)
for n in range(8,82,2):
    a,b=solve(n)
    print(n,a,b)

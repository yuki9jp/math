from itertools import permutations
if not __debug__:raise RuntimeError('Enable assertions')
for n in (5,7):
    sol=[]
    for p in permutations(range(n)):
        d=tuple(abs(y-x) for x,y in zip(p,p[1:]))
        if len(set(d))==n-1:sol.append((p,d))
    assert len(sol)=={5:8,7:32}[n]
    for j in range(n):
        for v in (0,1):
            assert any(p[j]==v for p,d in sol)
    for j in range(n-1):
        for v in (n-1,n-2):
            assert any(d[j]==v for p,d in sol)
    for j in range(n-2):
        for x,y in [(0,1),(1,0)]:
            assert any((p[j],p[j+2])==(x,y) for p,d in sol)
    failures=[j for j in range(n-2) if not any(d[j:j+2]==(n-1,n-2) for p,d in sol)]
    assert failures==[n//2-1]
    print(n,len(sol),'missing start',failures)

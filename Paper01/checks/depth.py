"""Independent finite checks of the closed formula. No external packages."""
if not __debug__: raise RuntimeError('Do not use -O')
def construct(m,k):
    a=m+1;l=k-2;t=3*(l-1)//2
    assert l>=3 and a>=t
    M=3*a+t
    if l%2:
        h=(l+1)//2
        c=[x for j in range(h-1) for x in (j,h+j)]+[h-1,0]
    else:
        h=l//2
        c=[0]+[x for j in reversed(range(h)) for x in (j,h+j)]
    assert sorted(c[1:])==list(range(l)) and c.index(0,1)%2==1
    assert sorted(t-x-y for x,y in zip(c,c[1:]))==list(range(l))
    P=[M]+[M-a-x if i%2 else a+x for i,x in enumerate(c)]
    assert len(P)==len(set(P))==k
    parents={x:M if x<a+l else 0 for x in range(a,M+1)}
    parents.update(zip(P[1:],P))
    assert sorted(parents)==list(range(a,M+1))
    assert sorted(abs(u-v) for u,v in parents.items())==list(range(a,M+1))
    assert len(parents)==2*m+3+t
    reached={0}
    for u in parents:
        path=set()
        while u not in reached:
            assert u not in path
            path.add(u);u=parents[u]
        reached.update(path)
    return P
if __name__=='__main__':
    n=0
    for k in range(5,1001):
        t=3*(k-3)//2
        for m in (t-1,t,2*t+7):
            construct(m,k);n+=1
    print('AllDepth passed',n,'cases.')

"""Independent validation of finite witnesses and unbounded extension domains."""
import json
from pathlib import Path
from itertools import count
if not __debug__:raise RuntimeError("Do not use -O.")
def check(w,s,p,rank):
    n=len(w)
    if rank:
        for c in (0,1):
            assert sorted(w[c::2])==list(range((n+1-c)//2))
        w=[x if i%2==0 else n-1-x for i,x in enumerate(w)]
    assert sorted(w)==list(range(n))
    d=[abs(x-y) for x,y in zip(w,w[1:])]
    assert sorted(d)==list(range(1,n))
    assert d[p:p+s]==list(range(n-1,n-s-1,-1))
def impossible(n,s,p,alpha):
    # Assign the top block in both possible orientations, then both arms.
    # No assumption on the labels in the block besides the required weights.
    order=[(j,j-1) for j in range(p+1,p+s+1)]+[(j,j+1) for j in reversed(range(p))]+[(j,j-1) for j in range(p+s+1,n)]
    v=[-1]*n
    def rec(k,labels,diffs):
        if k==n-1:
            if not alpha:return True
            return any(all((x<t)!=(y<t) for x,y in zip(v,v[1:])) for t in range(1,n))
        i,j=order[k]
        for x in labels:
            d=abs(x-v[j])
            if d not in diffs or (k<s and d!=n-1-k):continue
            v[i]=x
            if rec(k+1,labels-{x},diffs-{d}):return True
        return False
    for x in [0,n-1]:
        v[p]=x
        assert not rec(0,set(range(n))-{x},set(range(1,n)))
def verify(s):
    D=json.loads(Path(__file__).with_name('Runs%d.json'%s).read_text())
    b=D['base'];N=D['start'];T=N-s-1
    assert b==40 and b>T and T==2*s+2-s%2
    assert D['cut']==[10,11,11,12,15,15,17][s-4]
    for p,w in D['seeds']:check(w,s,p,True)
    # Partition by which extension is shorter. Above b, m is a parity
    # representative and both requested lengths can increase by 2u.
    rows=iter(D['rows'])
    for side in (0,1):
        for m in range(b+2):
            for par in (0,1):
                j=max(m,T-m)
                j+=(par-j)%2
                while True:
                    side0,m0,j0,rev,ray,k=next(rows)
                    assert (side,m,j)==(side0,m0,j0)
                    p,w=D['seeds'][k]
                    l,r=(j,m) if side else (m,j)
                    n=len(w);q=n-1-p-s
                    assert l>=p and r>=q and (l-p)%2==(r-q)%2==0
                    # Coordinates of each affine form are constant, slope
                    # in u (both arms), slope in v (the longer arm only).
                    turn=int(m>=b)
                    A=((l-p)//2,turn,side*ray);B=((r-q)//2,turn,(1-side)*ray)
                    x,y=w[0],w[-1]
                    if rev:A,B,x,y=B,A,y,x
                    t=(n-1)//2
                    if any(A):assert A[0]+x>t
                    if any(B):assert B[0]+y>t+A[0] and B[1]>=A[1] and B[2]>=A[2]
                    if ray:break
                    j+=2
    assert next(rows,None) is None
    small=[s+1]+([3*s+1] if s in (6,8,10) else [])
    expected={'alpha'+str(n) for n in small}|{'ordinary'+str(n) for n in range(D['cut'],N) if n not in small}
    assert set(D['direct'])==expected
    num=0
    for name,tab in D['direct'].items():
        n=int(name.lstrip('alphaordinary'))
        assert len(tab)==n-s
        for p,w in enumerate(tab):
            assert len(w)==n
            check(w,s,p,name.startswith('alpha'));num+=1
    assert sorted(map(int,D['no']))==list(range(s+2,D['cut']))
    for k,p in D['no'].items():
        assert 0<=p<int(k)-s
        impossible(int(k),s,p,False)
    if s==4:impossible(13,4,6,True)
    print(s,len(D['seeds']),len(D['rows']),num,len(D['no'])+int(s==4))
if __name__=='__main__':
    print('s seeds domains direct exclusions')
    for s in range(4,11):verify(s)

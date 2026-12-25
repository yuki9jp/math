"""Check both explicit permutations. No third-party dependencies."""
from math import isqrt
from collections import Counter
if not __debug__: raise RuntimeError('Enable assertions')
def check(d,k):
    t=isqrt(d-1)-1
    g=d-1-t*t
    h=2*g+t
    assert 2*t+1<=g<=4*t+3 and 2*h+2<=18*isqrt(d-1)-4
    X=set(range(1,2*h))|{2*h+1}
    Y=set(range(1,2*h+1))
    Z=(Y-{1,2*h})|{0,2*h+1}
    assert Counter(x%g for x in Y)!=Counter(x%g for x in Z)
    groups=[[] for _ in range(g)]
    for i in sorted(X):groups[i%g].append(i)
    E=set()
    count=0
    for r,L in enumerate(groups):
        if len(L)==5:
            p=[2,3,4,0,1] if count<t else [3,4,0,1,2]
            count+=1
        else:
            assert len(L)==4
            p=[1,3,0,2] if r==2*t else [2,3,0,1]
        E.update((L[i],L[j]) for i,j in enumerate(p))
    assert count==2*t and len(groups[2*t])==4
    n=2*h+2*k+2
    S=[]
    for i in [0,1]:
        B=E.copy() if i==0 else {(2*h+1-x,2*h+1-y) for x,y in E}
        for j in range(1,k+1):
            i=1-i
            x=2-j if i==0 else -j
            y=x+2*h+2*j-1
            B.update([(x,y),(y,x)])
        x=i-k
        y=x+n-2
        B.update([(x,y),(y,x)])
        I=set(range(-k,n-k))
        assert len(B)==n and {x for x,y in B}=={y for x,y in B}==I
        D=Counter(y-x for x,y in B)
        assert D[0]==0 and all(D[a]==D[-a] for a in D)
        assert (n//2)**2-sum(a*D[a] for a in D if a>0)==d
        if S:assert D==prev and len(B&S[0])<=2*h-4
        prev=D
        S.append(B)
for d in range(5,2001):
    for k in (0,1,4):check(d,k)
print('Passed d=5..2000 and k=0,1,4.')
from itertools import permutations
for A,expected in zip([(1,3),(2,2,4),(1,1),(1,4,4,4)],[(0,1),(2,0),(0,1),(0,6)]):
    h=len(A)
    X=[*range(1,2*h),2*h+1]
    Y=list(range(1,2*h+1))
    Z=[0,*range(2,2*h),2*h+1]
    target=sorted(x for a in A for x in (a,-a))
    def count(R,C):
        return sum(sorted(y-x for x,y in zip(R,p))==target for p in permutations(C))
    assert (count(X,X),count(Y,Z))==expected
print("Small cores passed.")

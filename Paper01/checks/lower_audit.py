"""Exact small tests. Enumerate by weight, including arbitrary auxiliary parents."""
if not __debug__:raise RuntimeError('Enable assertions')
def can(m,r,k):
    if r<k:return False
    a=m+1
    M=m+r
    p=[-1]*(M+1)
    def rec(d):
        if d==m:
            longest=0
            for x in range(a,M+1):
                y=x;seen=set()
                while y>m:
                    if y in seen:return False
                    seen.add(y)
                    y=p[y]
                if y==0:longest=max(longest,len(seen))
            return longest>=k
        for x in range(a,M+1):
            if p[x]!=-1:continue
            for y in (x-d,x+d):
                if not 0<=y<=M:continue
                p[x]=y
                if rec(d-1):return True
                p[x]=-1
        return False
    return rec(M)
for m,k in [(1,5),(1,6),(2,5),(2,6),(3,5),(3,6)]:
    expected=2*m+3+3*(k-3)//2
    for r in range(k,expected):
        assert not can(m,r,k),(m,r,k)
    assert can(m,expected,k)
    print('Minimum',m,k,expected,flush=True)

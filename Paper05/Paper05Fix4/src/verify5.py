from slots import verify, alltrees, optimize
for q in range(1,9):
    verify(q)
    attained=0
    for E in alltrees(q):
        n,r,_=optimize(E)
        bound=5*2**q//3
        assert n<=bound
        if r==q:
            total=2**q
            for t,(a,b) in enumerate(E):
                left=not t or a<E[t-1][0]
                k=a if left else b-1
                if (left and k>=t) or (not left and k+t+1<=q):
                    assert q>2*t
                    total+=2**(q-2*t-1)
            assert n==total
        else:assert n<2**q
        attained+=n==bound
    assert attained==[1,2,2,6,2,14,2,18][q-1]
    assert optimize([(0,i) for i in range(1,q+1)])[0]==bound
    print('q',q,'max',bound,'maximisers',attained)

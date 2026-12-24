from itertools import permutations
def partial(n,s,p):
 w=[None]*n;w[p:p+s+1]=[j//2 for j in range(s+1)]
 order=[*range(p-1,-1,-1),*range(p+s+1,n)]
 def step(j,sums):
  if j==len(order):return
  i=order[j];prev=w[i+1 if i<p else i-1]
  for x in set(range((n+1-i%2)//2))-set(w[i%2::2]):
   if prev+x in sums or prev+x>=n-1:continue
   w[i]=x;count[j]+=1
   step(j+1,sums|{prev+x});w[i]=None
 count=[0]*len(order)
 step(0,set(range(s)));print((n,s,p),count)
for n,s,p in [(7,2,2),(9,2,1),(11,2,3),(11,3,3),(13,4,6)]:partial(n,s,p)

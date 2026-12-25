from pathlib import Path
import re,itertools,ast
S=set()
cnt=0
for p in sorted(Path('PFinite').glob('S?_*.lean')):
 s=p.read_text().splitlines()
 for j,line in enumerate(s):
  if not line.startswith('theorem '):continue
  name=line.split()[1]
  L=tuple(map(int,name.split('_')[1:]))
  assert tuple(ast.literal_eval(line.split('Covered ')[1].split(' :=')[0]))==L and L not in S
  S.add(L)
  codes=ast.literal_eval(s[j+1].split('certify _ ')[1])
  assert s[j+2:j+5]==['  decide +kernel','#check '+name,'#print axioms '+name]
  assert len(codes)==1+sum(L)
  for i,num in enumerate(codes):
   if L==(1,1,1,1,3) and i==5:assert num==0;continue
   f=num.to_bytes((num.bit_length()+7)//8,'little')
   a=[(num>>(j*6))&63 for j in range(len(codes))]
   assert a[i]==0 and sorted(a)==list(range(len(codes)))
   z=1;w=[]
   for m in L:
    arm=[a[0]]+a[z:z+m];z+=m
    w.extend(abs(x-y) for x,y in zip(arm,arm[1:]))
   assert sorted(w)==list(range(1,z))
   cnt+=1
assert S=={p for k,m in ((4,12),(5,12),(6,10),(7,8)) for p in itertools.combinations_with_replacement(range(1,m+1),k)}
assert cnt==464892
print('Rechecked exported data:',len(S),cnt)
assert __debug__
for a in itertools.permutations(range(1,8)):
 c,*leaves,b,d=a
 assert len({c,b,abs(b-d),*(abs(c-x) for x in leaves)})<7
print("Excluded site verified by all 5040 permutations.")
for k in range(4,8):
 T=[p for p in S if len(p)==k]
 print(k,len(T),sum(sum(p)+1 for p in T)-int(k==5),sum(sum(p)+1>14 for p in T))

"""Print CSV rows for the construction in Section 4, including all path vertices."""
import csv, sys
from depth import construct
out=csv.writer(sys.stdout,lineterminator='\n')
out.writerow(['m','k','T','r','M','path_including_zero'])
for k in range(5,1001):
    t=3*(k-3)//2
    for m in (t-1,t,2*t+7):
        p=construct(m,k)
        out.writerow([m,k,t,2*m+3+t,m+2*m+3+t,' '.join(map(str,[0]+p))])

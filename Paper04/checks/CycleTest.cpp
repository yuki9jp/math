// g++ -std=c++17 -O3 CycleTest.cpp -o CycleTest
// ./CycleTest 24
// Enumerate positive halves subject to the prefix bound.
// The central match has an involution. For the remaining four types,
// transpose and reversal reduce to the P->Qa and reflected P->Qb pair.
// Stop a fiber as soon as a witness meets the current global lower bound.
#include <algorithm>
#include <string>
#include <iostream>
#include <vector>
#include <cstdint>
using namespace std;
using U=uint64_t;
static int m,n,goal;
static vector<int> ds;
static U all;
static long long tested, feasible;
int ord[32];
vector<int> witness;
struct Plan{
 unsigned rows,cols;
 bool search(int step,int prev){
  if(step==m)return true;
  int d=ds[step];
  unsigned avail=rows & (cols>>d);
  if(step && d==ds[step-1])avail &= ~((2u<<prev)-1u);
  while(avail){
   int i=__builtin_ctz(avail);
   avail &= avail-1;
   rows^=1u<<i;cols^=1u<<(i+d);

   bool found=search(step+1,i);
   rows^=1u<<i;cols^=1u<<(i+d);
   if(found)return true;
  }
  return false;
 }
};
int longCycle(){
 unsigned seen=0;int best=0;
 for(int i=0;i<n;i++)if(!(seen>>i&1)){
  int l=0,j=i;
  while(!(seen>>j&1)){seen|=1u<<j;l++;j=ord[j];}
  best=max(best,l);
 }
 return best;
}
int best;
unsigned P,Q;
bool outer(int s,int prev){
 if(s==2*m){best=min(best,longCycle());return best<=goal;}
 int d=ds[s%m];unsigned avail=P&(Q>>d);
 if(s%m && d==ds[s%m-1])avail&=~((2u<<prev)-1u);
 while(avail){
  int i=__builtin_ctz(avail);avail&=avail-1;
  P^=1u<<i;Q^=1u<<(i+d);
  if(s<m)ord[i]=i+d;else ord[n-1-i]=n-1-i-d;
  auto a=P,b=Q;
  if(s==m-1){P=(1u<<m)-1;Q=(all^P)^(1u<<(m+1))^(1u<<(m-1));}
  bool stop=outer(s+1,i);
  P=a^(1u<<i);Q=b^(1u<<(i+d));
  if(stop)return true;
 }
 return false;
}
void run(){
 tested++;
 unsigned low=(1u<<m)-1;
 unsigned T=low^(1u<<(m-1))^(1u<<m);
 Plan c{T,unsigned(all^T)};
 if(c.search(0,0)){feasible++;return;}
 P=low;Q=(all^P)^(1u<<m)^(1u<<(m-2));
 Plan a{P,Q},b{low,unsigned((all^low)^(1u<<(m+1))^(1u<<(m-1)))};
 if(!a.search(0,0)||!b.search(0,0))return;
 feasible++;best=n+1;
 if(!outer(0,0)){
  goal=best;witness=ds;
 }
}
void dfs(int left,int sum,int hi){
 if(!left){if(sum==0)run();return;}
 int i=m-left;int prefix=m*m-2-sum;
 for(int d=min({hi,sum-left+1,(i+1)*(n-i-1)-prefix});d*left>=sum;--d){
  ds.push_back(d);dfs(left-1,sum-d,d);ds.pop_back();
 }
}
int main(int argc,char**argv){
 int limit=argc>1?stoi(argv[1]):20;
 if(limit>30||limit<6)return 1;
 for(m=3;2*m<=limit;m++){
  n=2*m;goal=2;witness.clear();all=(1u<<n)-1;tested=feasible=0;
  dfs(m,m*m-2,n-1);
  cout<<n<<" candidates "<<tested<<" feasible "<<feasible<<" F2 "<<goal<<" witness";
  for(int d:witness)cout<<" "<<d;
  cout<<endl;
 }
}

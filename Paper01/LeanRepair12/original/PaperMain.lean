import OriginalBridge
import AllDepth
namespace PathFive
theorem treeExactAll {G : SixStd.Arcs} (m k : ℕ) (T : SixStd.Tree m G)
    (hk : 5 ≤ k) (hm : 3*(k-3)/2 ≤ m+1) :
    IsLeast {r | SixStd.Preserved G m r k} (2*m+3+3*(k-3)/2) := by
  have h : 1 ≤ m := by omega
  have ans := AllDepth.exactAll m k hk hm
  constructor
  · exact (graphModel h T (2*m+3+3*(k-3)/2) k).mpr ans.1
  · intro r hr
    exact ans.2 ((graphModel h T r k).mp hr)
#check treeExactAll
#print axioms treeExactAll
end PathFive

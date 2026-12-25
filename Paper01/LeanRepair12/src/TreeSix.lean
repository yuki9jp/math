import TreeBridge
import SixExact
namespace SixStd
variable {m M : Nat} {G E : Arcs}

-- If the rooted tree retains every old edge as an undirected edge,
-- the orientation toward 0 is forced too.
theorem orientOld (T : Tree m G) (A : Tree M E)
    (keep : ∀ u y, G u y → Adj E u y) :
    ∀ u y, G u y → E u y := by
  have next (y) (h : Linked G y) :
      ∀ u, G u y → E u y := by
    induction h with
    | root =>
      intro u edge
      rcases keep u 0 edge with e | e
      · exact e
      · have := A.ends e
        omega
    | @step y z e rest ih =>
      intro u edge
      rcases keep u y edge with f | f
      · exact f
      · have eq : u = z := A.unique f (ih y e)
        subst u
        have sym : gap z y = gap y z := by unfold gap; omega
        have same := T.distinct edge e sym
        have pos := T.positive edge
        unfold gap at pos
        omega
  intro u y e
  exact next y (T.connected y (T.ends e).2.2) u e

def Preserved (G : Arcs) (m r k : Nat) : Prop :=
  ∃ E v, Tree (m+r) E ∧ (∀ x y, Adj G x y → Adj E x y) ∧
    2 ≤ k ∧ Route m (m+r) (k-2) E v

theorem preservedIff (hm : 1 ≤ m) (T : Tree m G) (r k : Nat) :
    Preserved G m r k ↔ CanGrow m r k := by
  rw [← treeIff hm T r k]
  constructor
  · rintro ⟨E,v,A,keep,hk,R⟩
    exact ⟨E,v,A,orientOld T A (fun u y e => keep u y (Or.inl e)),hk,R⟩
  · rintro ⟨E,v,A,keep,hk,R⟩
    refine ⟨E,v,A,?_,hk,R⟩
    intro x y h
    rcases h with e | e
    · exact Or.inl (keep x y e)
    · exact Or.inr (keep y x e)

theorem treeExactSix (hm : 1 ≤ m) (T : Tree m G) :
    Preserved G m (2*m+7) 6 ∧ ∀ r, Preserved G m r 6 → 2*m+7 ≤ r := by
  have ans := exactSix m hm
  exact ⟨(preservedIff hm T (2*m+7) 6).mpr ans.1,
    fun r h => ans.2 r ((preservedIff hm T r 6).mp h)⟩

#print axioms orientOld
#print axioms preservedIff
#check treeExactSix
#print axioms treeExactSix
end SixStd

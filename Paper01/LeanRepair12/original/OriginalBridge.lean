import CoreDepth
import TreeSix
namespace PathFive
variable {m a M l : ℕ} {p v : ℕ → ℕ}

theorem sameWalk (u i : ℕ) (f : ℕ → ℕ) :
    SixStd.walk f u i = (f^[i]) u := by
  induction i generalizing u with
  | zero => rfl
  | succ i ih =>
    rw [Function.iterate_succ_apply]
    exact ih (f u)

theorem sameExtension : Extension a M p ↔ SixStd.Extension a M p := by
  constructor
  · intro h
    exact ⟨h.pos,fun u hu => h.parent u (Finset.mem_Icc.mpr hu),
      fun _ hu => h.bij.1 hu,fun _ _ hu hv eq => h.bij.2.1 hu hv eq,
      fun _ hy => h.bij.2.2 hy⟩
  · intro h
    refine ⟨h.pos,fun u hu => h.parent u (Finset.mem_Icc.mp hu),?_,?_,?_⟩
    · intro u hu
      exact h.maps u hu
    · intro u hu v hv e
      exact h.inj u v hu hv e
    · intro y hy
      exact h.surj y hy

theorem sameChain : Chain a M l p v ↔ SixStd.Chain a M l p v := by
  constructor
  · intro h
    exact ⟨fun i hi => Finset.mem_Icc.mp (h.mem i hi),h.inj,h.root,h.step⟩
  · intro h
    exact ⟨fun i hi => Finset.mem_Icc.mpr (h.mem i hi),h.inj,h.root,h.step⟩

theorem sameGrow (m r k : ℕ) : CanGrow m r k ↔ SixStd.CanGrow m r k := by
  constructor
  · rintro ⟨p,v,H,R,b,C⟩
    refine ⟨p,v,sameExtension.mp H,?_,b,sameChain.mp C⟩
    intro u hu
    obtain ⟨i,hi⟩ := R u hu
    exact ⟨i,by rw [sameWalk]; exact hi⟩
  · rintro ⟨p,v,H,R,b,C⟩
    refine ⟨p,v,sameExtension.mpr H,?_,b,sameChain.mpr C⟩
    intro u hu
    obtain ⟨i,hi⟩ := R u hu
    exact ⟨i,by rw [← sameWalk]; exact hi⟩

theorem originalSix (m : ℕ) (hm : 1 ≤ m) :
    IsLeast {r | CanGrow m r 6} (2*m+7) := by
  have h := SixStd.exactSix m hm
  constructor
  · exact (sameGrow m (2*m+7) 6).mpr h.1
  · intro r hr
    exact h.2 r ((sameGrow m r 6).mp hr)

theorem graphModel {G : SixStd.Arcs} (hm : 1 ≤ m) (T : SixStd.Tree m G) (r k : ℕ) :
    SixStd.Preserved G m r k ↔ CanGrow m r k :=
  (SixStd.preservedIff hm T r k).trans (sameGrow m r k).symm

#print axioms sameGrow
#check originalSix
#print axioms originalSix
#check graphModel
#print axioms graphModel
end PathFive

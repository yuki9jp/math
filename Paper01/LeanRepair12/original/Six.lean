import Depth
namespace PathFive
open Finset
set_option maxHeartbeats 40000000
set_option maxRecDepth 16000
-- At a = 2, the prospective auxiliary vertex is already the third vertex.
def sixP (a u : ℕ) := if u=a then 3*a+4 else if u=2*a+1 then a else if u=a+1 then 2*a+1 else if u=2*a+4 then a+1 else if u=a+2 then 2*a+4 else if u=a+3 then 3*a+4 else 0
def sixInv (a u : ℕ) := if u=2*a+4 then a else if u=a+1 then 2*a+1 else if u=a then a+1 else if u=a+3 then 2*a+4 else if u=2*a+1 then a+3 else u
def sixV (a u : ℕ) := if u=0 then 3*a+4 else if u=1 then a else if u=2 then 2*a+1 else if u=3 then a+1 else if u=4 then 2*a+4 else a+2

theorem sixExtension (a : ℕ) (ha : 2≤a) : Extension a (3*a+4) (sixP a) := by
  have inv (u : ℕ) : sixInv a (wt (sixP a) u) = u := by
    unfold wt sixP
    split_ifs <;> unfold sixInv gap <;> split_ifs <;> omega
  refine ⟨ha, ?_, ?_, ?_, ?_⟩
  · intro u hu
    unfold sixP
    split_ifs <;> omega
  · intro u hu
    simp only [Set.mem_Icc,wt,gap,sixP] at hu ⊢
    split_ifs <;> omega
  · intro u _ v _ h
    exact (inv u).symm.trans ((congrArg (sixInv a) h).trans (inv v))
  · intro y hy
    refine ⟨sixInv a y, ?_, ?_⟩
    · simp only [Set.mem_Icc,sixInv] at hy ⊢
      split_ifs <;> omega
    · unfold wt sixInv
      split_ifs <;> unfold sixP gap <;> split_ifs <;> omega

theorem sixChain (a : ℕ) (ha : 2≤a) : Chain a (3*a+4) 4 (sixP a) (sixV a) := by
  constructor
  · intro i hi; rw [mem_Icc]; unfold sixV; split_ifs <;> omega
  · intro i j hi hj e; unfold sixV at e; split_ifs at e <;> omega
  · simp [sixV,sixP] <;> (try split_ifs) <;> omega
  · intro i hi
    interval_cases i <;> norm_num [sixV,sixP] <;> (try split_ifs) <;> omega

theorem sixReach (a : ℕ) (ha : 2≤a) : Reach a (sixP a) := by
  intro u _
  have e0 : sixP a (3*a+4) = 0 := by unfold sixP; split_ifs <;> omega
  have e1 : sixP a (a) = 3*a+4 := by unfold sixP; split_ifs <;> omega
  have e2 : sixP a (2*a+1) = a := by unfold sixP; split_ifs <;> omega
  have e3 : sixP a (a+1) = 2*a+1 := by unfold sixP; split_ifs <;> omega
  have e4 : sixP a (2*a+4) = a+1 := by unfold sixP; split_ifs <;> omega
  have e5 : sixP a (a+2) = 2*a+4 := by unfold sixP; split_ifs <;> omega
  by_cases h1 : u=a
  · subst u
    refine ⟨2, ?_⟩
    simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, e0, e1]
    omega
  by_cases h2 : u=2*a+1
  · subst u
    refine ⟨3, ?_⟩
    simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, e0, e1, e2]
    omega
  by_cases h3 : u=a+1
  · subst u
    refine ⟨4, ?_⟩
    simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, e0, e1, e2, e3]
    omega
  by_cases h4 : u=2*a+4
  · subst u
    refine ⟨5, ?_⟩
    simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, e0, e1, e2, e3, e4]
    omega
  by_cases h5 : u=a+2
  · subst u
    refine ⟨6, ?_⟩
    simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, e0, e1, e2, e3, e4, e5]
    omega
  by_cases h6 : u=a+3
  · subst u
    have e6 : sixP a (a+3) = 3*a+4 := by unfold sixP; split_ifs <;> omega
    refine ⟨2, ?_⟩
    simp only [Function.iterate_succ_apply, Function.iterate_zero_apply, e0, e6]
    omega

  refine ⟨1, ?_⟩
  change sixP a u < a
  unfold sixP
  split_ifs <;> omega

theorem exactSix (m : ℕ) (hm : 1 ≤ m) : IsLeast {r | CanGrow m r 6} (2*m+7) := by
  constructor
  · change CanGrow m (2*m+7) 6
    unfold CanGrow
    rw [show m+(2*m+7)=3*(m+1)+4 by omega]
    exact ⟨sixP (m+1),sixV (m+1),sixExtension _ (by omega),
      sixReach _ (by omega),by decide,sixChain _ (by omega)⟩
  · intro r hr
    have := growLower (show CanGrow m r 6 from hr) (by decide)
    omega

#check sixExtension
#print axioms sixExtension
#check sixChain
#print axioms sixChain
#check sixReach
#print axioms sixReach
#check exactSix
#print axioms exactSix
end PathFive

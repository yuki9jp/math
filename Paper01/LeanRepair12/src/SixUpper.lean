import SixModel
namespace SixStd
set_option maxHeartbeats 80000000
set_option maxRecDepth 16000
def sixP (a u : Nat) := if u=a then 3*a+4 else if u=2*a+1 then a else if u=a+1 then 2*a+1 else if u=2*a+4 then a+1 else if u=a+2 then 2*a+4 else if u=a+3 then 3*a+4 else 0
def sixInv (a u : Nat) := if u=2*a+4 then a else if u=a+1 then 2*a+1 else if u=a then a+1 else if u=a+3 then 2*a+4 else if u=2*a+1 then a+3 else u
def sixV (a u : Nat) := if u=0 then 3*a+4 else if u=1 then a else if u=2 then 2*a+1 else if u=3 then a+1 else if u=4 then 2*a+4 else a+2

theorem sixExtension (a : Nat) (ha : 2≤a) : Extension a (3*a+4) (sixP a) := by
  have inv (u : Nat) : sixInv a (wt (sixP a) u) = u := by
    unfold wt sixP
    (repeat' split) <;> unfold sixInv gap <;> (repeat' first | split | omega)
  refine ⟨ha, ?_, ?_, ?_, ?_⟩
  · intro u hu
    unfold sixP
    repeat' first | split | omega
  · intro u hu
    unfold wt gap sixP
    repeat' first | split | omega
  · intro u v _ _ h
    exact (inv u).symm.trans ((congrArg (sixInv a) h).trans (inv v))
  · intro y hy
    refine ⟨sixInv a y, ?_, ?_⟩
    · unfold sixInv
      repeat' first | split | omega
    · unfold wt sixInv
      (repeat' split) <;> unfold sixP gap <;> (repeat' first | split | omega)

theorem sixChain (a : Nat) (ha : 2≤a) : Chain a (3*a+4) 4 (sixP a) (sixV a) := by
  constructor
  · intro i hi
    unfold sixV
    repeat' first | split | omega
  · intro i j hi hj e
    unfold sixV at e
    repeat' first | split at e | omega
  · change sixP a (3*a+4) = 0
    unfold sixP
    repeat' first | split | omega
  · intro i hi
    have casesI : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
    rcases casesI with rfl | rfl | rfl | rfl | rfl <;>
      simp [sixV, sixP] <;> (repeat' first | split | omega)

theorem sixReach (a : Nat) (ha : 2≤a) : Reach a (sixP a) := by
  intro u _
  have e0 : sixP a (3*a+4) = 0 := by unfold sixP; repeat' first | split | omega
  have e1 : sixP a (a) = 3*a+4 := by unfold sixP; repeat' first | split | omega
  have e2 : sixP a (2*a+1) = a := by unfold sixP; repeat' first | split | omega
  have e3 : sixP a (a+1) = 2*a+1 := by unfold sixP; repeat' first | split | omega
  have e4 : sixP a (2*a+4) = a+1 := by unfold sixP; repeat' first | split | omega
  have e5 : sixP a (a+2) = 2*a+4 := by unfold sixP; repeat' first | split | omega
  by_cases h1 : u=a
  · subst u
    refine ⟨2, ?_⟩
    simp only [walk, e0, e1]
    omega
  by_cases h2 : u=2*a+1
  · subst u
    refine ⟨3, ?_⟩
    simp only [walk, e0, e1, e2]
    omega
  by_cases h3 : u=a+1
  · subst u
    refine ⟨4, ?_⟩
    simp only [walk, e0, e1, e2, e3]
    omega
  by_cases h4 : u=2*a+4
  · subst u
    refine ⟨5, ?_⟩
    simp only [walk, e0, e1, e2, e3, e4]
    omega
  by_cases h5 : u=a+2
  · subst u
    refine ⟨6, ?_⟩
    simp only [walk, e0, e1, e2, e3, e4, e5]
    omega
  by_cases h6 : u=a+3
  · subst u
    have e6 : sixP a (a+3) = 3*a+4 := by unfold sixP; repeat' first | split | omega
    refine ⟨2, ?_⟩
    simp only [walk, e0, e6]
    omega

  refine ⟨1, ?_⟩
  change sixP a u < a
  unfold sixP
  repeat' first | split | omega

#check sixExtension
#print axioms sixExtension
#check sixChain
#print axioms sixChain
#check sixReach
#print axioms sixReach
end SixStd

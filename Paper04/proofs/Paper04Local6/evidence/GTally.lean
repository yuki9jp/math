import GBarrier
namespace Displacement
set_option maxHeartbeats 30000000
set_option maxRecDepth 12000
open Finset
noncomputable section
open scoped Classical
def tally (S : Finset ℤ) (R : Region) := (S.filter R).card
def bit (S : Finset ℤ) (x : ℤ) : ℕ := if x ∈ S then 1 else 0
lemma takeOne (S : Finset ℤ) (R : Region) (x : ℤ) (hx : R x) :
    tally S (fun z => R z ∧ z≠x) + bit S x = tally S R := by
  have eq : tally S (fun z => R z ∧ z≠x) = ((S.filter R).erase x).card := by
    unfold tally; apply congrArg (fun T : Finset ℤ => T.card)
    ext u; simp [and_left_comm,and_assoc,and_comm]
  rw [eq]; unfold bit tally
  by_cases h : x ∈ S
  · rw [if_pos h,card_erase_of_mem (show x ∈ S.filter R from mem_filter.mpr ⟨h,hx⟩)]
    have := card_pos.mpr (show (S.filter R).Nonempty from ⟨x,mem_filter.mpr ⟨h,hx⟩⟩)
    omega
  · rw [if_neg h,erase_eq_of_notMem (show x ∉ S.filter R by simp [h]),add_zero]

lemma takeTwo (S : Finset ℤ) (R : Region) (x y : ℤ) (hx : R x) (hy : R y) (ne : x≠y) :
    tally S (dropAt R x y)+bit S x+bit S y=tally S R := by
  have a := takeOne S R x hx
  have b := takeOne S (fun z => R z ∧ z≠x) y ⟨hy,Ne.symm ne⟩
  have e : dropAt R x y = fun z => (R z ∧ z≠x) ∧ z≠y := by
    funext z; simp [dropAt,and_assoc]
  rw [e]; omega

lemma conserved (S : Finset ℤ) (B : Region) {R C : Region} {A : List ℤ}
    (r : ∀ x, R x → B x) (c : ∀ x, C x → B x)
    (inv : ∀ d ∈ A, ∀ x, B x → B (x+d) → bit S x=bit S (x+d))
    (h : Has R C A) : tally S R=tally S C := by
  induction A generalizing R C with
  | nil =>
    obtain ⟨e,H⟩ := h
    rw [real] at H
    have z : R=C := by funext x; exact propext (iff_of_false (H.2.1 x) (H.2.2 x))
    rw [z]
  | cons d ds ih =>
    obtain ⟨e,H⟩ := h
    rw [real] at H
    obtain ⟨x,y,t,⟨u,v,w,z,l,p⟩,_,ht⟩ := H
    have a := takeTwo S R x (y+d) u w l
    have b := takeTwo S C (x+d) y v z p
    have i := inv d (by simp) x (r x u) (c _ v)
    have j := inv d (by simp) y (c _ z) (r _ w)
    have m := ih (R:=dropAt R x (y+d)) (C:=dropAt C (x+d) y)
      (fun a ha => r a ha.1) (fun a ha => c a ha.1)
      (fun q hq => inv q (List.mem_cons_of_mem d hq)) ⟨t,ht⟩
    omega
end


end Displacement

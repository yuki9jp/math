import DeficitTwoFull
import DeficitGrowth

-- Forgetting the terminal empty-domain proof preserves a realisation.
namespace Displacement
theorem forgetEmpty {R C : Region} {A : List ℤ} {e : List Ed}
    (h : real R C A e) : DeficitTwoFull.real R C A e := by
  induction A generalizing R C e with
  | nil =>
    rw [real] at h
    rw [DeficitTwoFull.real]
    exact h.1
  | cons d ds ih =>
    rw [real] at h
    obtain ⟨x,y,t,ok,rfl,H⟩ := h
    rw [DeficitTwoFull.real]
    exact ⟨x,y,t,ok,rfl,ih H⟩
theorem sameMissing (e f : List Ed) : missing f e = DeficitTwoFull.missing f e := by
  induction e with
  | nil => rfl
  | cons z e ih => rw [missing,DeficitTwoFull.missing,ih]
#check forgetEmpty
#print axioms forgetEmpty
#check sameMissing
#print axioms sameMissing

open Finset
private theorem removeTwo (S : Finset ℤ) (x y : ℤ) (hx : x ∈ S) (hy : y ∈ S)
    (ne : x≠y) : ((S.erase x).erase y).card + 2 = S.card := by
  have m : y ∈ S.erase x := mem_erase.mpr ⟨Ne.symm ne,hy⟩
  have := card_erase_add_one m
  have := card_erase_add_one hx
  omega

theorem restoreEmpty {A : List ℤ} {e : List Ed} {R C : Region}
    (S T : Finset ℤ) (r : ∀ u, R u ↔ u ∈ S) (c : ∀ u, C u ↔ u ∈ T)
    (sr : S.card=2*A.length) (st : T.card=2*A.length)
    (h : DeficitTwoFull.real R C A e) : real R C A e := by
  induction A generalizing R C e S T with
  | nil =>
    rw [DeficitTwoFull.real] at h
    rw [real]
    have se : S=∅ := card_eq_zero.mp (by simpa using sr)
    have te : T=∅ := card_eq_zero.mp (by simpa using st)
    exact ⟨h,fun u hu => by simpa [se] using (r u).mp hu,
      fun u hu => by simpa [te] using (c u).mp hu⟩
  | cons d ds ih =>
    rw [DeficitTwoFull.real] at h
    obtain ⟨x,y,t,ok,rfl,H⟩ := h
    rw [real]
    refine ⟨x,y,t,ok,rfl,?_⟩
    obtain ⟨rx,cx,ry,cy,nr,nc⟩ := ok
    have rs := removeTwo S x (y+d) ((r _).mp rx) ((r _).mp ry) nr
    have ct := removeTwo T (x+d) y ((c _).mp cx) ((c _).mp cy) nc
    simp only [List.length_cons] at sr st
    refine ih ((S.erase x).erase (y+d)) ((T.erase (x+d)).erase y) ?_ ?_ (by omega) (by omega) H
    · intro u; simp only [dropAt,r,mem_erase]; tauto
    · intro u; simp only [dropAt,c,mem_erase]; tauto

theorem fullBox {k : ℕ} {A : List ℤ} {e : List Ed} (len : A.length=k+4)
    (h : DeficitTwoFull.real (DeficitTwoFull.box k) (DeficitTwoFull.box k) A e) :
    real (DeficitTwoFull.box k) (DeficitTwoFull.box k) A e := by
  let S := Icc (-(k:ℤ)) (7+(k:ℤ))
  have sz : S.card=2*A.length := by unfold S; rw [Int.card_Icc]; omega
  have eq : ∀ u, DeficitTwoFull.box k u ↔ u ∈ S := fun _ => mem_Icc.symm
  exact restoreEmpty S S eq eq sz sz h

theorem toRoute {k r : ℕ} {A : List ℤ} {e f : List Ed}
    (h : Walk (DeficitTwoFull.box k) A r e f) : DeficitTwoFull.Route k A r e f := by
  induction h with
  | refl => exact .refl
  | step _ g d ih => exact .step ih (forgetEmpty g) (by rw [← sameMissing]; exact d)

open scoped Classical
theorem exactTwo (k : ℕ) : M (k+4) 2 = 2*(k+4) := by
  apply Nat.le_antisymm (M_le _ _)
  suffices DeficitTwoFull.connectsAll k (M (k+4) 2) by
    have := (DeficitTwoFull.threshold k _).mp this
    omega
  intro A len sum pos e f E F
  have h : Connects (k+4) 2 (M (k+4) 2) := Nat.find_spec (hasRadius _ _)
  have u := h (-(k:ℤ)) A len (by push_cast; exact sum) pos e f
  have eq : (fun x : ℤ => -(k:ℤ)≤x ∧ x≤ -(k:ℤ)+2*((k+4:ℕ):ℤ)-1) =
      DeficitTwoFull.box k := by funext x; apply propext; unfold DeficitTwoFull.box; omega
  rw [eq] at u
  exact toRoute (u (fullBox len E) (fullBox len F))

#check restoreEmpty
#print axioms restoreEmpty
#check exactTwo
#print axioms exactTwo
end Displacement

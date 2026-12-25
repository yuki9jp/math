import ExtensionBase
namespace PathFive
open Finset
set_option maxHeartbeats 20000000
set_option maxRecDepth 12000

-- v 0 is the first new vertex. There are l+2 new vertices on the path.
structure Chain (a M l : ℕ) (p v : ℕ → ℕ) : Prop where
  mem : ∀ i, i ≤ l+1 → v i ∈ Icc a M
  inj : ∀ i j, i ≤ l+1 → j ≤ l+1 → v i = v j → i = j
  root : p (v 0) = 0
  step : ∀ i, i ≤ l → p (v (i+1)) = v i

def CanGrow (m r k : ℕ) : Prop :=
  ∃ p v, Extension (m+1) (m+r) p ∧ Reach (m+1) p ∧
    2 ≤ k ∧ Chain (m+1) (m+r) (k-2) p v

variable {a M l : ℕ} {p v : ℕ → ℕ}
def inner (p v : ℕ → ℕ) (i : ℕ) := wt p (v (i+2))

theorem tailBox (H : Extension a M p) (C : Chain a M l p v)
    (i : ℕ) (hi : i ≤ l) :
    a ≤ v (i+1) ∧ v (i+1)+a ≤ M ∧ a ≤ p (v (i+1)) := by
  have h := C.mem (i+1) (by omega)
  have u := mem_Icc.mp h
  have z := (mem_Icc.mp (C.mem i (by omega))).1
  have e := C.step i hi
  have ha := H.pos
  have b := big H _ h
  refine ⟨u.1,?_,by omega⟩
  by_contra! t
  have := b t
  omega

-- Expose the same index as inner, even for tactics that treat v as opaque.
theorem nextBox (H : Extension a M p) (C : Chain a M l p v)
    (i : ℕ) (hi : i < l) :
    a ≤ v (i+2) ∧ v (i+2)+a ≤ M ∧ a ≤ p (v (i+2)) :=
  tailBox H C (i+1) hi

private theorem gapBound {x y : ℕ}
    (lx : a ≤ x) (ux : x+a ≤ M) (ly : a ≤ y) (uy : y+a ≤ M) :
    gap x y + 2*a ≤ M := by
  unfold gap
  rcases le_total x y with h | h
  · rw [Nat.sub_eq_zero_of_le h]
    omega
  · rw [Nat.sub_eq_zero_of_le h]
    omega

theorem innerBox (H : Extension a M p) (C : Chain a M l p v)
    (i : ℕ) (hi : i < l) :
    a ≤ inner p v i ∧ inner p v i + 2*a ≤ M ∧
    inner p v i = gap (v (i+2)) (v (i+1)) := by
  have u := tailBox H C i (by omega)
  have z := nextBox H C i hi
  have w := H.bij.1 (mem_Icc.mp (C.mem (i+2) (by omega)))
  have step : p (v (i+2)) = v (i+1) := C.step (i+1) hi
  have eq : inner p v i = gap (v (i+2)) (v (i+1)) := by
    unfold inner wt
    rw [step]
  refine ⟨w.1, ?_, eq⟩
  rw [eq]
  exact gapBound z.1 z.2.1 u.1 u.2.1

#check nextBox
#print axioms nextBox
#check innerBox
#print axioms innerBox
end PathFive

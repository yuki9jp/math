import Std
namespace CountBound

-- Remaining width q, current first index t. The next index removes
-- two potential free gaps. D records availability of the other parent.
def extra (D : Nat → Bool) : Nat → Nat → Nat
  | 0, _ => 0
  | 1, t => if D t then 1 else 0
  | q+2, t => (if D t then 2^(q+1) else 0) + extra D q (t+1)

def full : Nat → Bool := fun _ => true

theorem dominates (D : Nat → Bool) (q t : Nat) :
    extra D q t ≤ extra full q t := by
  induction q using Nat.strongRecOn generalizing t with
  | ind q ih =>
    match q with
    | 0 => simp [extra]
    | 1 => cases e : D t <;> simp [extra,full,e]
    | n+2 =>
      have h := ih n (by omega) (t+1)
      simp only [extra]
      exact Nat.add_le_add (by cases e : D t <;> simp [full,e]) h

-- The remainder of twice the power of two modulo three is either 1 or 2.
theorem residual (q t : Nat) :
    3 * extra full q t + 1 ≤ 2 * 2^q ∧ 2 * 2^q ≤ 3 * extra full q t + 2 := by
  induction q using Nat.strongRecOn generalizing t with
  | ind q ih =>
    match q with
    | 0 => simp [extra]
    | 1 => simp [extra,full]
    | n+2 =>
      have h := ih n (by omega) (t+1)
      simp only [extra, full, ite_true, Nat.pow_succ] at h ⊢
      omega

theorem starValue (q : Nat) :
    2^q + extra full q 0 = 5 * 2^q / 3 := by
  have h := residual q 0
  omega

theorem nestedUpper (D : Nat → Bool) (q : Nat) :
    2^q + extra D q 0 ≤ 5 * 2^q / 3 := by
  rw [← starValue q]
  have h := dominates D q 0
  omega

theorem otherUpper (q N : Nat) (h : N < 2^q) : N < 5 * 2^q / 3 := by
  rw [← starValue q]
  omega

#check dominates
#print axioms dominates
#check residual
#print axioms residual
#check starValue
#print axioms starValue
#check nestedUpper
#print axioms nestedUpper
#check otherUpper
#print axioms otherUpper
end CountBound

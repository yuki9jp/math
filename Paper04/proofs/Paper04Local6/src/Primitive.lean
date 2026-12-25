import Mathlib

namespace DisplacementGap

-- Zero-based positions. Even allowing arbitrary multiplicities does not help.
theorem forbidden (m : ℕ) (hm : 3 ≤ m) (f : Equiv.Perm (Fin (2*m+1)))
    (h : ∀ i, (f i).val + m = i.val ∨
       (f i).val = i.val + (m-1) ∨ (f i).val = i.val+m) : False := by
  have forced (i : Fin (2*m+1)) (hi : m ≤ i.val) : (f i).val+m=i.val := by
    by_cases hi' : i.val ≤ 2*m-2
    · let j : Fin (2*m+1) := ⟨i.val-m,by omega⟩
      have hj : j.val=i.val-m := rfl
      obtain ⟨k,hk⟩ := f.surjective j
      have hh := h k
      rw [hk] at hh
      have eq : k=i := Fin.ext (by omega)
      subst k
      rw [hk]; omega
    · have hv := (f i).isLt
      have hh := h i
      omega
  let z : Fin (2*m+1) := ⟨0,by omega⟩
  have hz : z.val=0 := rfl
  have hh := h z
  let i : Fin (2*m+1) := ⟨(f z).val+m,by omega⟩
  have hi : i.val=(f z).val+m := rfl
  have hf := forced i (by omega)
  have eq := f.injective (show f i=f z from Fin.ext (by omega))
  have he := congrArg Fin.val eq
  omega

-- Descending list: m once, m-1 repeated m times, -m repeated m times.
def prefixSum (m h : ℤ) :=
  if h ≤ m+1 then m+(h-1)*(m-1) else m*(2*m+1-h)

theorem zeroSum (m : ℤ) : m+m*(m-1)+m*(-m)=0 := by ring

theorem primitive (m : ℕ) (hm : 3≤m) : Nat.Coprime m (m-1) := by
  unfold Nat.Coprime
  have h := Nat.dvd_sub (Nat.gcd_dvd_left m (m-1)) (Nat.gcd_dvd_right m (m-1))
  rw [show m-(m-1)=1 by omega] at h
  exact Nat.eq_one_of_dvd_one h

theorem properMajorization (m h : ℤ) (hm : 3≤m) (h1 : 1≤h) (h2 : h≤2*m) :
    prefixSum m h < h*(2*m+1-h) := by
  unfold prefixSum
  split
  · nlinarith [mul_nonneg (show 0≤h-1 by omega) (show 0≤m+1-h by omega)]
  · nlinarith [mul_pos (show 0<h-m by omega) (show 0<2*m+1-h by omega)]

#check forbidden
#print axioms forbidden
#check zeroSum
#print axioms zeroSum
#check primitive
#print axioms primitive
#check properMajorization
#print axioms properMajorization
end DisplacementGap

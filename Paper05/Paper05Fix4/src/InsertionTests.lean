import Mathlib
namespace InsertionTests
set_option maxHeartbeats 3000000

-- Slot t precedes old weight t+1. Its leaf packet has length r t.
-- All target weights in this file are numbered starting at 1.
-- C w t indicates whether old weight w crosses the cut of slot t.
-- D t s indicates whether the path along the label line from the
-- parent to slot t passes through the other slot s.
abbrev Matrix := Nat → Nat → Nat

def Single (m t : Nat) (C : Matrix) :=
  (∀ w, 1≤w → w≤m → w+C w t ≠ t+1) ∧
  (∀ w, 1≤w → w<m → w+C w t ≠ w+1+C (w+1) t)

theorem cutColumn (m t : Nat) (C : Matrix) (ht : t<m)
    (bit : ∀ w, C w t≤1) (ok : Single m t C) (w : Nat) (lo : 1≤w) (hi : w≤m) :
    C w t = if t<w then 1 else 0 := by
  have monotone (i : Nat) (a : 1≤i) (b : i<m) : C i t≤C (i+1) t := by
    have := ok.2 i a b
    have := bit i
    have := bit (i+1)
    omega
  have transit (i j : Nat) (a : 1≤i) (b : i≤j) (c : j≤m) : C i t≤C j t := by
    induction j with
    | zero => omega
    | succ j ih =>
      by_cases eq : i=j+1
      · subst i; exact Nat.le_refl _
      · exact Nat.le_trans (ih (by omega) (by omega)) (monotone j (by omega) (by omega))
  split
  · have := ok.1 (t+1) (by omega) (by omega)
    have := transit (t+1) w (by omega) (by omega) hi
    have := bit w
    omega
  · have := ok.1 t (by omega) (by omega)
    have := transit w t lo (by omega) (by omega)
    have := bit t
    omega

-- Only two of the noncollision conditions of a pair test are needed.
def PairTest (i j : Nat) (C D : Matrix) :=
  i+1+D i j ≠ i+1+C (i+1) i+C (i+1) j ∧
  j+1+D j i ≠ j+C j i+C j j

theorem pairColumn (m i j : Nat) (C D : Matrix) (lt : i<j) (hi : j<m)
    (u : ∀ w, C w i≤1) (v : ∀ w, C w j≤1)
    (a : Single m i C) (b : Single m j C)
    (d : D i j≤1) (f : D j i≤1) (ok : PairTest i j C D) :
    D i j=0 ∧ D j i=1 := by
  unfold PairTest at ok
  rw [cutColumn m i C (by omega) u a (i+1) (by omega) (by omega),
      cutColumn m j C hi v b (i+1) (by omega) (by omega),
      cutColumn m i C (by omega) u a j (by omega) (by omega),
      cutColumn m j C hi v b j (by omega) (Nat.le_of_lt hi)] at ok
  simp only [ite_eq_left (by omega : i<i+1), ite_eq_right (by omega : ¬ j<i+1), ite_eq_left lt, ite_eq_right (by omega : ¬ j<j)] at ok
  omega

def total (r : Nat → Nat) : Nat → Nat
  | 0 => 0
  | t+1 => total r t+r t

def pref (r : Nat → Nat) (t : Nat) := t+total r t

theorem cover (r : Nat → Nat) (m y : Nat) (lo : 0<y) (hi : y≤pref r m) :
    ∃! t, t<m ∧ pref r t<y ∧ y≤pref r t+r t+1 := by
  have step (t : Nat) : pref r (t+1)=pref r t+r t+1 := by
    unfold pref; rw [total]; omega
  have mono (i j : Nat) (h : i≤j) : pref r i≤pref r j := by
    induction j with
    | zero =>
      have e : i=0 := by omega
      subst i; exact Nat.le_refl _
    | succ j ih =>
      by_cases e : i=j+1
      · subst i; exact Nat.le_refl _
      · have := ih (by omega)
        have := step j
        omega
  have existSlot (k : Nat) (h : y≤pref r k) :
      ∃ t, t<k ∧ pref r t<y ∧ y≤pref r t+r t+1 := by
    induction k with
    | zero => simp [pref,total] at h; omega
    | succ k ih =>
      by_cases le : y≤pref r k
      · obtain ⟨t,lt,a,b⟩ := ih le
        exact ⟨t,by omega,a,b⟩
      · rw [step] at h
        exact ⟨k,by omega,by omega,h⟩
  obtain ⟨t,a,b,c⟩ := existSlot m hi
  refine ⟨t,⟨a,b,c⟩,?_⟩
  rintro s ⟨d,e,f⟩
  by_cases h : s<t
  · have := mono (s+1) t h
    rw [step] at this; omega
  by_cases g : t<s
  · have := mono (t+1) s g
    rw [step] at this; omega
  omega

-- Ranges of leaf weights are read in increasing order, reversing the
-- order of leaves for parents to the right of their gap.
def shift (r : Nat → Nat) (c : Nat → Nat) : Nat → Nat
  | 0 => 0
  | j+1 => shift r c j + if c j=1 then r j else 0

theorem prefixShift (r c : Nat → Nat) (t m : Nat)
    (A : ∀ j, j<m → 0<r j → c j=(if j<t then 1 else 0)) :
    shift r c m=total r (min m t) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [shift,ih (fun j hj => A j (by omega))]
    by_cases h : m<t
    · rw [Nat.min_eq_left (by omega : m+1≤t),Nat.min_eq_left (by omega : m≤t),total]
      by_cases z : r m=0
      · simp [z]
      · rw [A m (by omega) (by omega),ite_eq_left h,ite_eq_left rfl]
    · rw [Nat.min_eq_right (by omega : t≤m+1),Nat.min_eq_right (by omega : t≤m)]
      by_cases z : r m=0
      · simp [z]
      · rw [A m (by omega) (by omega),ite_eq_right h,ite_eq_right (by decide : (0:Nat)≠1),Nat.add_zero]

theorem allWidths (m : Nat) (r : Nat → Nat) (C D : Matrix)
    (bits : ∀ w i, C w i≤1) (dbits : ∀ i j, D i j≤1)
    (diag : ∀ i, D i i=0)
    (single : ∀ i, i<m → 0<r i → Single m i C)
    (pairs : ∀ i j, i<j → j<m → 0<r i → 0<r j → PairTest i j C D) :
    (∀ t, t<m → t+1+shift r (C (t+1)) m = pref r t + r t + 1) ∧
    (∀ t, t<m → 0<r t → t+shift r (D t) m = pref r t) ∧
    (∀ y, 0<y → y≤pref r m → ∃! t, t<m ∧ pref r t<y ∧ y≤pref r t+r t+1) := by
  refine ⟨?_,?_,cover r m⟩
  · intro t ht
    have H (j : Nat) (hj : j<m) (z : 0<r j) :
        C (t+1) j=(if j<t+1 then 1 else 0) :=
      cutColumn m j C hj (fun w => bits w j) (single j hj z) (t+1) (by omega) ht
    rw [prefixShift r _ (t+1) m H,Nat.min_eq_right ht,total]
    unfold pref; omega
  · intro t ht u
    have H (j : Nat) (hj : j<m) (z : 0<r j) :
        D t j=(if j<t then 1 else 0) := by
      by_cases h : j<t
      · rw [ite_eq_left h]
        exact (pairColumn m j t C D h ht (fun w => bits w j) (fun w => bits w t)
          (single j hj z) (single t ht u) (dbits j t) (dbits t j) (pairs j t h ht z u)).2
      rw [ite_eq_right h]
      by_cases eq : t=j
      · subst j; exact diag t
      have lt : t<j := by omega
      exact (pairColumn m t j C D lt hj (fun w => bits w t) (fun w => bits w j)
        (single t ht u) (single j hj z) (dbits t j) (dbits j t) (pairs t j lt hj u z)).1
    rw [prefixShift r _ t m H,Nat.min_eq_right (by omega : t≤m)] <;> rfl

-- q is the edge count of the old tree AFTER its old insertions.
-- l = r+u is the total number of leaves of U. h is the new H-leaf count.
-- U has the largest label q+h+l+1, H has label l.
def band (s n z : Nat) := s<z ∧ z≤s+n

theorem graftLabels (q h l y : Nat) (hy : y≤q+h+l+1) :
    (y<l ∨ (l≤y ∧ y≤l+q) ∨ band (l+q) h y ∨ y=q+h+l+1) ∧
    ¬(y<l ∧ l≤y) ∧ ¬(y≤l+q ∧ band (l+q) h y) ∧
    ¬(band (l+q) h y ∧ y=q+h+l+1) := by
  unfold band; omega

theorem graftWeights (q h l z : Nat) (lo : 1≤z) (hi : z≤q+h+l+1) :
    (z≤q ∨ band q h z ∨ z=q+h+1 ∨ band (q+h+1) l z) ∧
    (band q h z ↔ ∃ y, band (l+q) h y ∧ z=y-l) ∧
    (z=q+h+1 ↔ z=(q+h+l+1)-l) ∧
    (band (q+h+1) l z ↔ ∃ y, y<l ∧ z=(q+h+l+1)-y) := by
  unfold band
  refine ⟨by omega,⟨?_,?_⟩,by omega,⟨?_,?_⟩⟩
  · intro h1; exact ⟨z+l,by omega⟩
  · rintro ⟨y,h1,h2⟩; omega
  · intro h1; exact ⟨q+h+l+1-z,by omega⟩
  · rintro ⟨y,h1,h2⟩; omega

theorem graftUnique (q h l u v : Nat) (hu : u<l) (hv : v<l) :
    ((q+h+l+1)-u=(q+h+l+1)-v ↔ u=v) := by omega

-- All cuts 0,...,r-1 may be used simultaneously for the same U.
-- A block just after old leaf k starts at pref r k + 1.
theorem lowGaps (r : Nat → Nat) (m y : Nat) (hy : y<pref r m) :
    ∃! t, t<m ∧ pref r t≤y ∧ y≤pref r t+r t := by
  obtain ⟨t,⟨a,b,c⟩,uniq⟩ := cover r m (y+1) (by omega) (by omega)
  refine ⟨t,⟨a,by omega,by omega⟩,?_⟩
  rintro s ⟨d,e,f⟩
  exact uniq s ⟨d,by omega,by omega⟩

#check graftLabels
#print axioms graftLabels
#check graftWeights
#print axioms graftWeights
#check graftUnique
#print axioms graftUnique
#check lowGaps
#print axioms lowGaps

#check cutColumn
#print axioms cutColumn
#check pairColumn
#print axioms pairColumn
#check cover
#print axioms cover
#check allWidths
#print axioms allWidths
end InsertionTests

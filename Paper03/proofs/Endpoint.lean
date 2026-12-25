import Mathlib
import PathClassification
namespace PathAudit
open Finset
set_option maxHeartbeats 10000000

def rr (n t : ℕ) (f : SeqN) (i : ℕ) := if f i < t then f i else n-1-f i

theorem sideParity {n t : ℕ} {f : SeqN} (A : Alt n t f) (i : ℕ) (hi : i<n) :
    (f i < t ↔ if i%2=0 then f 0 < t else ¬f 0 < t) := by
  induction i with
  | zero => simp
  | succ i ih =>
    have h := ih (by omega)
    have g := A.side i hi
    split_ifs at * <;> omega

theorem rankBack {n t : ℕ} {f : SeqN} (A : Alt n t f) :
    Rank n (rr n t f) ∧
    ∀ i, i+1<n → diff (f i) (f (i+1)) + plus (rr n t f) i = n-1 := by
  let w := rr n t f
  have cross (i j : ℕ) (hi : i<n) (hj : j<n) (h : i%2≠j%2) : w i + w j + 1 < n := by
    have I := sideParity A i hi
    have J := sideParity A j hj
    have fi := A.lt i hi
    have fj := A.lt j hj
    unfold w rr
    split_ifs at * <;> omega
  have inj (i j : ℕ) (hi : i<n) (hj : j<n) (h : i%2=j%2) (e : w i=w j) : i=j := by
    have I := sideParity A i hi
    have J := sideParity A j hj
    have := A.lt i hi
    have := A.lt j hj
    apply A.inj i j hi hj
    unfold w rr at e
    split_ifs at * <;> omega
  have D (i : ℕ) (hi : i+1<n) : diff (f i) (f (i+1)) + plus w i = n-1 := by
    have := A.lt i (by omega)
    have := A.lt (i+1) hi
    have := A.side i hi
    unfold diff plus w rr
    split_ifs <;> omega
  refine ⟨⟨?_,inj,?_,?_⟩,D⟩
  · intro i hi
    let a := i%2
    let b := (n+a)/2
    let g := fun j => w (2*j+(1-a))
    have hcard : b ≤ n-1-w i := by
      have hh : (range b).image g ⊆ range (n-1-w i) := by
        intro z hz
        obtain ⟨j,hj,rfl⟩ := mem_image.mp hz
        rw [mem_range] at hj ⊢
        have := cross i (2*j+(1-a)) hi (by unfold b a at hj; unfold a; omega)
          (by unfold a; omega)
        unfold g
        omega
      have hginj : Set.InjOn g (range b : Finset ℕ) := by
        intro j hj k hk eq
        have J := mem_range.mp hj
        have K := mem_range.mp hk
        have u := inj (2*j+(1-a)) (2*k+(1-a))
          (by unfold b a at J; unfold a; omega) (by unfold b a at K; unfold a; omega) (by omega) eq
        omega
      have c := card_le_card hh
      rw [card_image_of_injOn hginj,card_range,card_range] at c
      exact c
    have wi : w i<n := by
      have := A.lt i hi
      unfold w rr; split <;> omega
    change 2*w i + i%2 < n
    unfold b a at hcard
    omega
  · intro i hi
    have := cross i (i+1) (by omega) hi (by omega)
    change w i+w (i+1)+1<n
    have e := A.inj i (i+1) (by omega) hi
    have q := D i hi
    unfold plus diff at q
    by_cases u : f i=f (i+1)
    · have := e u; omega
    · omega
  · intro i j hi hj eq
    change plus w i=plus w j at eq
    have := D i hi
    have := D j hj
    exact A.dinj i j hi hj (by omega)

theorem permSum (n : ℕ) (g : SeqN) (h : ∀ i, i<n → g i<n)
    (j : ∀ i k, i<n → k<n → g i=g k → i=k) :
    (∑ i ∈ range n, g i) = ∑ i ∈ range n, i := by
  have u : Set.InjOn g (range n : Finset ℕ) :=
    fun i hi k hk => j i k (mem_range.mp hi) (mem_range.mp hk)
  have e : (range n).image g = range n := by
    apply eq_of_subset_of_card_le
    · intro y hy
      obtain ⟨i,hi,rfl⟩ := mem_image.mp hy
      exact mem_range.mpr (h _ (mem_range.mp hi))
    · rw [card_image_of_injOn u]
  calc
    _ = ∑ i ∈ (range n).image g, i := by rw [sum_image u]
    _ = _ := by rw [e]

theorem paritySum (n : ℕ) : (∑ i ∈ range n, i%2) = n/2 := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ,ih]; omega

theorem rankEnds {n : ℕ} {w : SeqN} (R : Rank n w) (hn : 0<n) :
    w 0+w (n-1)=(n-1)/2 := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n≠0)
  have V := permSum (k+1) (fun i => 2*w i+i%2) R.bound (by
    intro i j hi hj e
    exact R.inj _ _ hi hj (by omega) (by omega))
  have E := permSum k (plus w) (fun i hi => by have := R.eb i (by omega); omega)
    (fun i j hi hj => R.ei i j (by omega) (by omega))
  rw [sum_add_distrib,paritySum,← Finset.mul_sum,sum_range_succ w,
      sum_range_succ (fun i : ℕ => i)] at V
  have shift : (∑ i ∈ range k, w (i+1))+w 0 = (∑ i ∈ range k, w i)+w k := by
    rw [← sum_range_succ' w, sum_range_succ w]
  unfold plus at E
  rw [sum_add_distrib] at E
  change w 0 + w k = k/2
  omega

-- The first edge of the prescribed block is the second edge of the path.
theorem secondEdge {n s : ℕ} (hs : 2 ≤ s) (hn : 1+s<n) (H : Fits n s 1 true) :
    3*s+1+s%2 ≤ n ∧ (n%2=0 → 3*s+4-s%2 ≤ n) := by
  obtain ⟨f,F,T,h⟩ := H
  obtain ⟨t,A⟩ := h rfl
  obtain ⟨R,D⟩ := rankBack A
  let w := rr n t f
  have top (i : ℕ) (hi : i < s) : plus w (1+i)=i := by
    have hD := D (1+i) (by omega)
    rw [T i hi] at hD
    unfold w
    omega
  have block (j : ℕ) (hj : j ≤ s) : w (1+j)=j/2 := by
    induction j with
    | zero =>
      have := top 0 (by omega)
      change w (1+0) + w (1+0+1) = 0 at this
      omega
    | succ j ih =>
      have := ih (by omega)
      have e := top j (by omega)
      unfold plus at e
      rw [show 1+j.succ=1+j+1 by omega]
      omega
  have left : s≤w 0 := by
    by_contra! small
    have z := block 0 (by omega)
    have y := top (w 0) small
    have u := R.ei 0 (1+w 0) (by omega) (by omega)
    change plus w 0=plus w (1+w 0) → 0=1+w 0 at u
    have z1 : w 1 = 0 := z
    have := u (by rw [y]; change w 0 + w 1 = w 0; rw [z1, Nat.add_zero])
    omega
  have ends : w 0+w (n-1)=(n-1)/2 := rankEnds R (by omega)
  have extra : 1+s<n-1 := by
    have : 0≤w (n-1) := Nat.zero_le _
    omega
  let j := 2*w (n-1)+n%2
  have large : s < j := by
    by_contra! bad
    have r := block j bad
    have u := R.inj (1+j) (n-1) (by omega) (by omega)
      (by unfold j; omega) (show w (1+j)=w (n-1) by rw [r]; unfold j; omega)
    omega
  unfold j at large
  omega

-- Last uniform obstruction, including the even/odd distinction in s.
theorem thresholdLower (s : ℕ) (hs : 2 ≤ s) : ¬ AllAt (3*s+2-s%2) s true := by
  intro H
  have u := secondEdge hs (by omega : 1+s<3*s+2-s%2) (H 1 (by omega))
  have v : (3*s+2-s%2)%2=0 := by omega
  have := u.2 v
  omega

#check rankBack
#print axioms rankBack
#check rankEnds
#print axioms rankEnds
#check secondEdge
#print axioms secondEdge
#check thresholdLower
#print axioms thresholdLower
end PathAudit

import CoreDepth
namespace PathFive
open Finset
set_option maxHeartbeats 12000000
-- Stop at the first vertex whose weight is below the high band.
inductive Trace (a : ℕ) (p : ℕ → ℕ) : ℕ → ℕ → Prop
  | stop {u} : wt p u < 2*a → Trace a p u u
  | step {z u} : 2*a ≤ wt p z → Trace a p (wt p z) u → Trace a p z u

private theorem rangeConstNat (n t : ℕ) :
    (∑ _i ∈ range n, t) = n * t := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ, ih, Nat.succ_mul]

variable {a M l : ℕ} {p v : ℕ → ℕ}

theorem uniqueTrace {z u w : ℕ} (h : Trace a p z u) (g : Trace a p z w) : u=w := by
  induction h generalizing w with
  | stop b => cases g with
    | stop => rfl
    | step c _ => omega
  | step b _ ih => cases g with
    | stop c => omega
    | step _ r => exact ih r

theorem feed (H : Extension a M p) (small : M<4*a) (u : ℕ) (hu : 2*a≤u)
    (cap : u≤M) (low : wt p u < 2*a) :
    ∃ z, a≤z ∧ z+u≤M ∧ Trace a p z u := by
  suffices ∀ n x, M-x=n → u≤x → x≤M → wt p x < x → Trace a p x u →
      ∃ z, a≤z ∧ z+u≤M ∧ Trace a p z u by
    exact this (M-u) u rfl le_rfl cap (by omega) (.stop low)
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro x hn ux xm dec T
    obtain ⟨z,hz,e⟩ := H.bij.2.2 (show x ∈ Set.Icc a M from ⟨by omega,xm⟩)
    have za := hz.1
    have zm := hz.2
    have zp := H.parent z (mem_Icc.mpr hz)
    have next : Trace a p z u := Trace.step (by omega) (by rw [e]; exact T)
    by_cases g : x<z
    · exact ih (M-z) (by omega) z rfl (by omega) zm (by omega) next
    have ne : z≠x := by intro h; subst z; omega
    unfold wt gap at e
    exact ⟨z,za,by omega,next⟩

-- Twice the sum of distinct natural numbers is at least n(n-1).
theorem stairs (n : ℕ) (f : ℕ → ℕ)
    (inj : ∀ i j, i<n → j<n → f i=f j → i=j) :
    n*(n-1) ≤ 2*∑ i ∈ range n, f i := by
  have lower (S : Finset ℕ) : S.card*(S.card-1) ≤ 2*∑ x ∈ S, x := by
    induction S using Finset.strongInductionOn
    · rename_i S ih
      by_cases h : S.Nonempty
      · let b := S.max' h
        have m : b ∈ S := S.max'_mem h
        have r := ih (S.erase b) (erase_ssubset m)
        have le : S.erase b ⊆ range b := by
          intro z hz
          obtain ⟨ne,t⟩ := mem_erase.mp hz
          have u : z≤b := S.le_max' z t
          exact mem_range.mpr (by omega)
        have c := card_le_card le
        rw [card_range] at c
        have k := card_erase_add_one m
        rw [← sum_erase_add _ _ m, ← k]
        generalize (S.erase b).card = d at c r ⊢
        cases d with
        | zero => simp
        | succ d =>
          rw [Nat.succ_sub_one] at r
          rw [Nat.add_sub_cancel]
          nlinarith
      · rw [not_nonempty_iff_eq_empty.mp h]; simp
  have I : Set.InjOn f (range n : Finset ℕ) :=
    fun i hi j hj => inj i j (mem_range.mp hi) (mem_range.mp hj)
  have L := lower ((range n).image f)
  rw [card_image_of_injOn I,card_range,sum_image I] at L
  exact L

def slack (a M x : ℕ) := min (x-a) (M-a-x)

theorem spacing (H : Extension a M p) (C : Chain a M l p v)
    (small : M<4*a) (hl : 3≤l) :
    3*a+3*(l-1)/2 ≤ M := by
  let c := fun i => slack a M (v (i+1))
  let t := M-3*a
  let d := fun i => inner p v i - a
  have wide : 3*a ≤ M := by
    have := innerBox H C 0 (by omega)
    omega
  have edge (i : ℕ) (hi : i<l) : d i+c i+c (i+1)≤t := by
    have b := innerBox H C i hi
    have u := tailBox H C i (by omega)
    have w := nextBox H C i hi
    unfold gap at b
    rw [show c (i+1) = slack a M (v (i+2)) from rfl]
    unfold d c slack t
    omega
  have I (i j : ℕ) (hi : i<l) (hj : j<l) (e : d i=d j) : i=j := by
    have u := innerBox H C i hi
    have w := innerBox H C j hj
    unfold d at e
    have f : inner p v i=inner p v j := by omega
    have b := H.bij.2.1 (mem_Icc.mp (C.mem (i+2) (by omega)))
      (mem_Icc.mp (C.mem (j+2) (by omega))) f
    have := C.inj _ _ (by omega) (by omega) b
    omega
  have supply : ∀ i, i<l → ∃ z, a≤z ∧ z≤a+c (i+1) ∧ Trace a p z (v (i+2)) := by
    intro i hi
    have w := nextBox H C i hi
    have q := innerBox H C i hi
    have low : wt p (v (i+2))<2*a := by unfold inner at q; omega
    have left := tailBox H C i (by omega)
    unfold gap at q
    rw [show c (i+1) = slack a M (v (i+2)) from rfl]
    unfold slack
    by_cases h : 2*a≤v (i+2)
    · obtain ⟨z,b,r,u⟩ := feed H small _ h (by omega) low
      exact ⟨z,b,by omega,u⟩
    · exact ⟨v (i+2),w.1,by omega,.stop low⟩
  classical
  choose! z h using supply
  let f := fun i => z i-a
  have L (n : ℕ) (hn : n≤l) : n*(n-1) ≤ 2*∑ i ∈ range n, c (i+1) := by
    have inj (i j : ℕ) (hi : i<n) (hj : j<n) (e : f i=f j) : i=j := by
      obtain ⟨b,_,u⟩ := h i (by omega)
      obtain ⟨g,_,w⟩ := h j (by omega)
      unfold f at e
      rw [show z i=z j by omega] at u
      have eq := uniqueTrace u w
      have := C.inj _ _ (by omega) (by omega) eq
      omega
    apply (stairs n f inj).trans
    apply Nat.mul_le_mul_left
    apply sum_le_sum
    intro i hi
    have := h i (by have := mem_range.mp hi; omega)
    unfold f; omega
  have A := L l le_rfl
  have B := L (l-1) (by omega)
  have D := stairs l d I
  have E := sum_le_sum (s:=range l) (f:=fun i => d i+c i+c (i+1))
    (g:=fun _ => t) (fun i hi => edge i (mem_range.mp hi))
  rw [sum_add_distrib,sum_add_distrib,rangeConstNat] at E
  have shift : (∑ i ∈ range l, c i) = (∑ i ∈ range (l-1), c (i+1))+c 0 := by
    rw [← sum_range_succ' c, Nat.sub_add_cancel (by omega : 1≤l)]
  rw [shift] at E
  have bound : l*(l-1)+l*(l-1)+(l-1)*(l-1-1) ≤ 2*(l*t) := by omega
  have b : 3*(l-1)/2≤t := by
    by_contra! bad
    have R : 2*t+2≤3*(l-1) := by omega
    have Q := Nat.mul_le_mul_left l R
    have e : l=l-1-1+2 := by omega
    generalize l-1-1 = u at e bound
    have w : l-1=u+1 := by omega
    rw [w] at Q bound
    rw [e] at Q bound
    nlinarith
  unfold t at b; omega

theorem longLower {m r k : ℕ} (h : CanGrow m r k) (hk : 5≤k) :
    2*m+3+min (m+1) (3*(k-3)/2) ≤ r := by
  obtain ⟨p,v,H,_,_,C⟩ := h
  by_cases e : m+r<4*(m+1)
  · have := spacing H C e (by omega)
    rw [show k-2-1=k-3 by omega] at this
    omega
  · omega

#check uniqueTrace
#print axioms uniqueTrace
#check feed
#print axioms feed
#check stairs
#print axioms stairs
#check spacing
#print axioms spacing
#check longLower
#print axioms longLower
end PathFive

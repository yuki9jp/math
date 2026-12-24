import PathClassification
namespace PathAudit
set_option maxHeartbeats 12000000

theorem forcedBlock {n s p : Nat} {f : SeqN}
    (F : PathOK n f) (T : Top n s p f) (hp : p+s<n) (base : f p=0)
    (j : Nat) (hj : j ≤ s) :
    (j%2=0 → f (p+j)=j/2) ∧ (j%2=1 → f (p+j)+j/2=n-1) := by
  induction j using Nat.strongRecOn with
  | ind j ih =>
    by_cases h : j=0
    · subst j; simp [base]
    let i := j-1
    have ij : i+1=j := by unfold i; omega
    have prev := ih i (by omega) (by omega)
    have edge := T i (by omega)
    rw [show p+i+1=p+j by omega] at edge
    unfold diff at edge
    have bound := F.lt (p+j) (by omega)
    by_cases e : i%2=0
    · have u := prev.1 e
      have gt : f (p+i)<f (p+j) := by
        apply Classical.byContradiction; intro bad
        let r := 2*f (p+j)
        have lt : r < j := by unfold r; omega
        have t := (ih r lt (by omega)).1 (by unfold r; omega)
        have eq : f (p+r)=f (p+j) := by
          have half : r/2 = f (p+j) := by unfold r; omega
          exact t.trans half
        have := F.inj (p+r) (p+j) (by omega) (by omega) eq
        omega
      omega
    · have u := prev.2 (by omega)
      have lt : f (p+j)<f (p+i) := by
        apply Classical.byContradiction; intro bad
        let r := 2*(n-1-f (p+j))+1
        have lt : r < j := by unfold r; omega
        have t := (ih r lt (by omega)).2 (by unfold r; omega)
        have eq : f (p+r)=f (p+j) := by
          have half : r/2 = n-1-f (p+j) := by unfold r; omega
          omega
        have := F.inj (p+r) (p+j) (by omega) (by omega) eq
        omega
      omega

theorem normalized {n s p : Nat} (H : Fits n s p false)
    (hs : 0 < s) (hp : p+s<n) :
    ∃ f, PathOK n f ∧ Top n s p f ∧ f p=0 := by
  obtain ⟨f,F,T,_⟩ := H
  by_cases h : f p=0
  · exact ⟨f,F,T,h⟩
  let g : SeqN := fun i => n-1-f i
  have D (i : Nat) (hi : i+1<n) :
      diff (g i) (g (i+1)) = diff (f i) (f (i+1)) := by
    have := F.lt i (by omega)
    have := F.lt (i+1) hi
    unfold diff g
    omega
  refine ⟨g,⟨?_,?_,?_⟩,?_,?_⟩
  · intro i hi; unfold g; omega
  · intro i j hi hj e
    have := F.lt i hi
    have := F.lt j hj
    apply F.inj i j hi hj
    unfold g at e
    omega
  · intro i j hi hj e
    rw [D i hi,D j hj] at e
    exact F.dinj i j hi hj e
  · intro j hj
    rw [D (p+j) (by omega)]
    exact T j hj
  · have e := T 0 hs
    simp only [Nat.add_zero,Nat.sub_zero,diff] at e
    have := F.lt p (by omega)
    have := F.lt (p+1) (by omega)
    unfold g; omega

theorem ordinarySecond {n s : Nat} (hs : 1 ≤ s) (hn : 1+s<n)
    (H : Fits n s 1 false) : s+s/2+2≤n := by
  obtain ⟨f,F,T,h⟩ := normalized H hs hn
  have l : s/2<f 0 := by
    apply Classical.byContradiction; intro bad
    have t := (forcedBlock F T hn h (2*f 0) (by omega)).1 (by omega)
    have := F.inj (1+2*f 0) 0 (by omega) (by omega) (by omega)
    omega
  have u := F.lt 0 (by omega)
  apply Classical.byContradiction; intro bad
  let j := n-1-f 0
  have hj : j < s := by unfold j; omega
  have t := T j hj
  have eq : diff (f 0) (f (0+1)) = diff (f (1+j)) (f (1+j+1)) := by
    change diff (f 0) (f 1) = _
    rw [t, h]
    unfold diff j
    omega
  have := F.dinj 0 (1+j) (by omega) (by omega) eq
  omega

theorem ordinaryLower {n s : Nat} (hs : 1 ≤ s) (hn : s<n)
    (H : AllAt n s false) : n=s+1 ∨ s+s/2+2≤n := by
  by_cases h : n=s+1
  · exact Or.inl h
  · exact Or.inr (ordinarySecond hs (by omega) (H 1 (by omega)))

#check forcedBlock
#print axioms forcedBlock
#check normalized
#print axioms normalized
#check ordinarySecond
#print axioms ordinarySecond
#check ordinaryLower
#print axioms ordinaryLower
end PathAudit

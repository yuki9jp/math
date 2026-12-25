import GSmall3
namespace Displacement
set_option maxHeartbeats 30000000
set_option maxRecDepth 12000
open Finset
def keepFour (R C : Region) : Prop :=
  (∀ u, R u → X 4 u) ∧ (∀ u, C u → X 4 u) ∧ R 4 ∧ C 4 ∧
  ((R 1 ∧ R 9) ∨ ((R 1 ∨ R 9) ∧ ¬ C 5))

lemma keepFourStep {R C : Region} {x y : ℤ}
    (k : keepFour R C) (a : admissible R C 4 x y) :
    keepFour (dropAt R x (y+4)) (dropAt C (x+4) y) := by
  obtain ⟨r,c,r4,c4,ends⟩ := k
  obtain ⟨rx,cx,ry,cy,_,ne⟩ := a
  have bounds (u : ℤ) (p : X 4 u) (q : X 4 (u+4)) :
      1 ≤ u ∧ u ≤ 5 ∧ u ≠ 4 := by
    unfold X at p q
    omega
  obtain ⟨xl,xh,xn⟩ := bounds x (r x rx) (c _ cx)
  obtain ⟨yl,yh,yn⟩ := bounds y (c y cy) (r _ ry)
  refine ⟨fun u hu => r u hu.1, fun u hu => c u hu.1,
    ⟨r4, xn.symm, by omega⟩, ⟨c4, by omega, yn.symm⟩, ?_⟩
  rcases ends with ⟨one,nine⟩ | ⟨survives,used⟩
  · by_cases h : x = 1
    · exact Or.inr ⟨Or.inr ⟨nine,by omega,by omega⟩, fun m => m.2.1 (by omega)⟩
    · have left : dropAt R x (y+4) 1 := ⟨one,Ne.symm h,by omega⟩
      by_cases j : y = 5
      · exact Or.inr ⟨Or.inl left,fun m => m.2.2 j.symm⟩
      · exact Or.inl ⟨left,⟨nine,by omega,by omega⟩⟩
  · have nx : x+4 ≠ 5 := fun e => used (e ▸ cx)
    have ny : y ≠ 5 := fun e => used (e ▸ cy)
    refine Or.inr ⟨?_, fun m => used m.1⟩
    rcases survives with one | nine
    · exact Or.inl ⟨one,by omega,by omega⟩
    · exact Or.inr ⟨nine,by omega,by omega⟩

lemma keepFourLast {R C : Region} (k : keepFour R C) (h : Has R C [1]) : False := by
  obtain ⟨_,_,r4,c4,ends⟩ := k
  obtain ⟨e,H⟩ := h
  rw [real] at H
  obtain ⟨x,y,t,_,_,ht⟩ := H
  rw [real] at ht
  have row (u : ℤ) (hu : R u) : u=x ∨ u=y+1 := by
    by_cases a : u=x
    · exact Or.inl a
    · exact Or.inr (by by_contra b; exact ht.2.1 u ⟨hu,a,b⟩)
  have col : 4=x+1 ∨ 4=y := by
    by_cases a : 4=x+1
    · exact Or.inl a
    · exact Or.inr (by by_contra b; exact ht.2.2 4 ⟨c4,a,b⟩)
  have mid := row 4 r4
  have edge : R 1 ∨ R 9 := ends.elim (fun p => Or.inl p.1) (fun p => p.1)
  rcases edge with l | r
  · have lo := row 1 l
    omega
  · have hi := row 9 r
    omega

lemma keepFourDrop {R C : Region} {A : List ℤ}
    (k : keepFour R C) (h : Has R C (4::A)) :
    ∃ U V : Region, keepFour U V ∧ Has U V A := by
  obtain ⟨e,H⟩ := h
  rw [real] at H
  obtain ⟨x,y,t,a,_,ht⟩ := H
  exact ⟨_,_,keepFourStep k a,⟨t,ht⟩⟩


end Displacement

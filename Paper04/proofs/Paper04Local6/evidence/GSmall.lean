import GStrip
namespace Displacement
set_option maxHeartbeats 30000000
set_option maxRecDepth 12000
open Finset
lemma small1 : Core 1 2 := by
  have ok : Has (Y 2) (Z 2) [3, 1] := by
    apply push 2 0
    · norm_num [admissible,dropAt,X,Y,Z]
    apply push 1 3
    · norm_num [admissible,dropAt,X,Y,Z]
    refine ⟨[],?_⟩
    rw [real]
    refine ⟨rfl,?_,?_⟩ <;> intro i <;> simp only [dropAt,X,Y,Z] <;> omega
  have no : ¬ Has (X 2) (X 2) [3, 1] := by
    rintro ⟨e0,H⟩
    rw [real] at H
    obtain ⟨x0,y0,e1,a0,_,H⟩ := H
    rw [real] at H
    obtain ⟨x1,y1,e2,a1,_,H⟩ := H
    simp only [admissible,dropAt,X,Y,Z] at a0 a1
    omega
  let P : Data := ⟨2,by decide,[3, 1],by decide,by simp <;> omega⟩
  refine ⟨P,rfl,by norm_num [P],true,?_,by decide⟩
  exact seedY P ok no

lemma small2 : Core 2 3 4 := by
  have ok : Has (X 3) (X 3) [4, 2, 2] := by
    apply push 3 1
    · norm_num [admissible,dropAt,X,Y,Z]
    apply push 1 2
    · norm_num [admissible,dropAt,X,Y,Z]
    apply push 2 5
    · norm_num [admissible,dropAt,X,Y,Z]
    refine ⟨[],?_⟩
    rw [real]
    refine ⟨rfl,?_,?_⟩ <;> intro i <;> simp only [dropAt,X,Y,Z] <;> omega
  have no : ¬ Has (Y 3) (Z 3) [4, 2, 2] := by
    rintro ⟨e0,H⟩
    rw [real] at H
    obtain ⟨x0,y0,e1,a0,_,H⟩ := H
    rw [real] at H
    obtain ⟨x1,y1,e2,a1,_,H⟩ := H
    rw [real] at H
    obtain ⟨x2,y2,e3,a2,_,H⟩ := H
    simp only [admissible,dropAt,X,Y,Z] at a0 a1 a2
    omega
  let P : Data := ⟨3,by decide,[4, 2, 2],by decide,by simp <;> omega⟩
  refine ⟨P,rfl,by norm_num [P],false,?_,by decide⟩
  exact seedX P ok no (fun u => no (transposeHas u))


end Displacement

import GSmall
namespace Displacement
set_option maxHeartbeats 30000000
set_option maxRecDepth 12000
open Finset
lemma small3 : Core 3 2 := by
  have ok : Has (Y 2) (Z 2) [1, 1] := by
    apply push 2 0
    · norm_num [admissible,dropAt,X,Y,Z]
    apply push 4 2
    · norm_num [admissible,dropAt,X,Y,Z]
    refine ⟨[],?_⟩
    rw [real]
    refine ⟨rfl,?_,?_⟩ <;> intro i <;> simp only [dropAt,X,Y,Z] <;> omega
  have no : ¬ Has (X 2) (X 2) [1, 1] := by
    rintro ⟨e0,H⟩
    rw [real] at H
    obtain ⟨x0,y0,e1,a0,_,H⟩ := H
    rw [real] at H
    obtain ⟨x1,y1,e2,a1,_,H⟩ := H
    simp only [admissible,dropAt,X,Y,Z] at a0 a1
    omega
  let P : Data := ⟨2,by decide,[1, 1],by decide,by simp <;> omega⟩
  refine ⟨P,rfl,by norm_num [P],true,?_,by decide⟩
  exact seedY P ok no

-- At distance four, rows 1 and 9 compete for column 5.
-- Row 4 and column 4 have no neighbour at that distance.

end Displacement

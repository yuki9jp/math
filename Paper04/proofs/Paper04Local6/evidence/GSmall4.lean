import GKeepFour
namespace Displacement
set_option maxHeartbeats 30000000
set_option maxRecDepth 12000
open Finset
lemma small4 : Core 4 4 := by
  have ok : Has (Y 4) (Z 4) [4, 4, 4, 1] := by
    apply push 2 2
    · norm_num [admissible,dropAt,X,Y,Z]
    apply push 3 3
    · norm_num [admissible,dropAt,X,Y,Z]
    apply push 5 4
    · norm_num [admissible,dropAt,X,Y,Z]
    apply push 4 0
    · norm_num [admissible,dropAt,X,Y,Z]
    refine ⟨[],?_⟩
    rw [real]
    refine ⟨rfl,?_,?_⟩ <;> intro i <;> simp only [dropAt,X,Y,Z] <;> omega
  have no : ¬ Has (X 4) (X 4) [4, 4, 4, 1] := by
    intro h
    have init : keepFour (X 4) (X 4) :=
      ⟨fun _ p => p,fun _ p => p,by norm_num [X],by norm_num [X],Or.inl ⟨by norm_num [X],by norm_num [X]⟩⟩
    obtain ⟨_,_,k1,h1⟩ := keepFourDrop init h
    obtain ⟨_,_,k2,h2⟩ := keepFourDrop k1 h1
    obtain ⟨_,_,k3,h3⟩ := keepFourDrop k2 h2
    exact keepFourLast k3 h3
  let P : Data := ⟨4,by decide,[4, 4, 4, 1],by decide,by simp <;> omega⟩
  refine ⟨P,rfl,by norm_num [P],true,?_,by decide⟩
  exact seedY P ok no

-- All origins are allowed, since translating a whole interval preserves the metric.

end Displacement

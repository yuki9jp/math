import Center
import Two
import L3
import L4
import L5
import L6
import L7
import L8
import L9
import L10
import L11
import L12
import L13
import L14
import L15
import L16
import L17
import L18

namespace Spider
theorem large (k l : Nat) (hk : 3≤k) (hl : 19≤l) : Goal k l := by
 apply reduce hk
 constructor
 · by_cases e : l%2=1
   · apply viaPath hk hl (by simp [Valid]; omega) (by simp [Valid]; omega)
     · simp [edgePos]; omega
     · simp [edgePos]; omega
     · exact .inl e
   · have eq : l=2*(l/2) := by omega
     rw [eq]
     apply hub k _ hk (by omega)
 · intro j hj
   constructor
   · by_cases h : j=0
     · subst j; exact innerFirst hk hl
     apply viaPath hk hl (by simp [Valid]; omega) (by simp [Valid]; omega)
     all_goals simp [edgePos] <;> omega
   · apply viaPath hk hl (by simp [Valid]; omega) (by simp [Valid]; omega)
     all_goals simp [edgePos] <;> omega

theorem main (k l : Nat) (hk : 3≤k) (hl : 2≤l) : Goal k l := by
 by_cases h : l=2
 · subst l; exact length_two k hk
 by_cases h3 : l=3
 · subst l; exact length_3 k hk
 by_cases h4 : l=4
 · subst l; exact length_4 k hk
 by_cases h5 : l=5
 · subst l; exact length_5 k hk
 by_cases h6 : l=6
 · subst l; exact length_6 k hk
 by_cases h7 : l=7
 · subst l; exact length_7 k hk
 by_cases h8 : l=8
 · subst l; exact length_8 k hk
 by_cases h9 : l=9
 · subst l; exact length_9 k hk
 by_cases h10 : l=10
 · subst l; exact length_10 k hk
 by_cases h11 : l=11
 · subst l; exact length_11 k hk
 by_cases h12 : l=12
 · subst l; exact length_12 k hk
 by_cases h13 : l=13
 · subst l; exact length_13 k hk
 by_cases h14 : l=14
 · subst l; exact length_14 k hk
 by_cases h15 : l=15
 · subst l; exact length_15 k hk
 by_cases h16 : l=16
 · subst l; exact length_16 k hk
 by_cases h17 : l=17
 · subst l; exact length_17 k hk
 by_cases h18 : l=18
 · subst l; exact length_18 k hk
 exact large k l hk (by omega)

theorem ordered_adjacent_edges (k l : Nat) (hk : 3≤k) (hl : 2≤l)
    (e f : Edge) (he : Valid k l e) (hf : Valid k l f) (ha : Adj e f) :
    ∃ F : Label,
      ((verts k l).map F).Perm (List.range (k*l+1)) ∧
      ((grid k l).map (weight F)).Perm ((List.range (k*l)).map Nat.succ) ∧
      weight F e = k*l ∧ weight F f = k*l-1 := by
 obtain ⟨F,⟨V,W⟩,x,y⟩ := main k l hk hl e f he hf ha
 exact ⟨F,V,W,x,y⟩
#print axioms ordered_adjacent_edges
end Spider

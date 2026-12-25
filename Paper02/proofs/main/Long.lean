import Mark
namespace Spider
set_option maxHeartbeats 4000000
theorem longMark (l p o : Nat) (hl : 19≤l) (hp : p<l) (ho : o≤1) : Has l p o := by
 by_cases h0 : p=0
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 1 0 0 0 (l-1-0) [0, 0, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 1 0 1 0 (l-1-0) [1, 0, 0]
     · decide +kernel
     all_goals omega
 by_cases h1 : p=1
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 3 1 2 0 (l-3-0) [2, 0, 0, 1, 3, 2, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 3 1 1 0 (l-3-0) [1, 1, 0, 0, 3, 2, 2]
     · decide +kernel
     all_goals omega
 by_cases h2 : p=2
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 7 2 4 0 (l-7-0) [4, 2, 0, 0, 1, 3, 2, 1, 6, 4, 5, 6, 7, 5, 3]
     · decide +kernel
     all_goals omega
   · apply useSeed 1 0 1 1 (l-1-1) [1, 0, 0]
     · decide +kernel
     all_goals omega
 by_cases h3 : p=3
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 3 3 2 0 (l-3-0) [2, 2, 3, 0, 0, 1, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 3 3 1 0 (l-3-0) [1, 2, 3, 1, 0, 0, 2]
     · decide +kernel
     all_goals omega
 by_cases h4 : p=4
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 1 0 0 2 (l-1-2) [0, 0, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 1 0 1 2 (l-1-2) [1, 0, 0]
     · decide +kernel
     all_goals omega
 by_cases h5 : p=5
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 3 1 2 2 (l-3-2) [2, 0, 0, 1, 3, 2, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 6 5 1 0 (l-6-0) [1, 2, 4, 4, 3, 1, 0, 0, 2, 3, 6, 5, 5]
     · decide +kernel
     all_goals omega
 by_cases h6 : p=6
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 1 0 0 3 (l-1-3) [0, 0, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 1 0 1 3 (l-1-3) [1, 0, 0]
     · decide +kernel
     all_goals omega
 by_cases h7 : p=7
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 3 1 2 3 (l-3-3) [2, 0, 0, 1, 3, 2, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 3 1 1 3 (l-3-3) [1, 1, 0, 0, 3, 2, 2]
     · decide +kernel
     all_goals omega
 by_cases h8 : p=8
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 1 0 0 4 (l-1-4) [0, 0, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 1 0 1 4 (l-1-4) [1, 0, 0]
     · decide +kernel
     all_goals omega
 by_cases h9 : p=9
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 3 1 2 4 (l-3-4) [2, 0, 0, 1, 3, 2, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 3 1 1 4 (l-3-4) [1, 1, 0, 0, 3, 2, 2]
     · decide +kernel
     all_goals omega
 by_cases h10 : p=10
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 1 0 0 5 (l-1-5) [0, 0, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 1 0 1 5 (l-1-5) [1, 0, 0]
     · decide +kernel
     all_goals omega
 by_cases h11 : p=11
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 3 1 2 5 (l-3-5) [2, 0, 0, 1, 3, 2, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 3 1 1 5 (l-3-5) [1, 1, 0, 0, 3, 2, 2]
     · decide +kernel
     all_goals omega
 by_cases h12 : p=12
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 1 0 0 6 (l-1-6) [0, 0, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 1 0 1 6 (l-1-6) [1, 0, 0]
     · decide +kernel
     all_goals omega
 by_cases h13 : p=13
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 3 1 2 6 (l-3-6) [2, 0, 0, 1, 3, 2, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 3 1 1 6 (l-3-6) [1, 1, 0, 0, 3, 2, 2]
     · decide +kernel
     all_goals omega
 by_cases h14 : p=14
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 1 0 0 7 (l-1-7) [0, 0, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 1 0 1 7 (l-1-7) [1, 0, 0]
     · decide +kernel
     all_goals omega
 by_cases h15 : p=15
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 4 5 1 5 (l-4-5) [1, 2, 4, 3, 2, 0, 0, 1, 3]
     · decide +kernel
     all_goals omega
   · apply useSeed 3 3 1 6 (l-3-6) [1, 2, 3, 1, 0, 0, 2]
     · decide +kernel
     all_goals omega
 by_cases h16 : p=16
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 1 0 0 8 (l-1-8) [0, 0, 1]
     · decide +kernel
     all_goals omega
   · apply useSeed 5 6 2 5 (l-5-5) [2, 1, 5, 4, 4, 3, 1, 0, 0, 2, 3]
     · decide +kernel
     all_goals omega
 by_cases h17 : p=17
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 4 5 1 6 (l-4-6) [1, 2, 4, 3, 2, 0, 0, 1, 3]
     · decide +kernel
     all_goals omega
   · apply useSeed 5 7 2 5 (l-5-5) [2, 2, 4, 3, 5, 4, 1, 1, 0, 0, 3]
     · decide +kernel
     all_goals omega
 by_cases h18 : p%2=0
 · rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
   · apply useSeed 6 8 2 (5+((p-18)/2)) (l-6-(5+((p-18)/2))) [2, 1, 3, 3, 6, 5, 5, 2, 0, 0, 1, 4, 4]
     · decide +kernel
     all_goals omega
   · apply useSeed 6 8 2 (5+((p-18)/2)) (l-6-(5+((p-18)/2))) [2, 2, 3, 5, 6, 4, 5, 1, 1, 0, 0, 3, 4]
     · decide +kernel
     all_goals omega
 have h19 : p%2=1 := by omega
 rcases (show o=0 ∨ o=1 by omega) with rfl|rfl
 · apply useSeed 4 5 1 (7+((p-19)/2)) (l-4-(7+((p-19)/2))) [1, 2, 4, 3, 2, 0, 0, 1, 3]
   · decide +kernel
   all_goals omega
 · apply useSeed 5 7 2 (6+((p-19)/2)) (l-5-(6+((p-19)/2))) [2, 2, 4, 3, 5, 4, 1, 1, 0, 0, 3]
   · decide +kernel
   all_goals omega
#print axioms longMark
end Spider

import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex6_0_0 (k : Nat) (hk : 3≤k) : Realizes k 6 (0,5) (0,4) := by
 apply fromCertificate 2 7 3 0 [[10, 2, 11, 1, 12, 0], [9, 4, 8, 5, 7, 6]] [2, 3, 1, 4, 0, 5] (by omega) <;> decide +kernel
theorem ex6_0_1 (k : Nat) (hk : 3≤k) : Realizes k 6 (0,4) (0,5) := by
 apply fromCertificate 2 7 2 0 [[11, 3, 10, 0, 12, 1], [8, 6, 7, 4, 9, 5]] [1, 3, 2, 5, 0, 4] (by omega) <;> decide +kernel
theorem ex6_1_0 (k : Nat) (hk : 3≤k) : Realizes k 6 (0,4) (0,3) := by
 apply fromCertificate 2 7 1 0 [[10, 3, 11, 0, 12, 2], [7, 6, 8, 5, 9, 4]] [0, 5, 1, 4, 2, 3] (by omega) <;> decide +kernel
theorem ex6_1_1 (k : Nat) (hk : 3≤k) : Realizes k 6 (0,3) (0,4) := by
 apply fromCertificate 2 7 2 0 [[10, 3, 12, 0, 11, 1], [8, 6, 7, 4, 9, 5]] [1, 3, 2, 5, 0, 4] (by omega) <;> decide +kernel
theorem ex6_2_0 (k : Nat) (hk : 3≤k) : Realizes k 6 (0,3) (0,2) := by
 apply fromCertificate 2 7 5 0 [[11, 1, 12, 0, 9, 4], [8, 6, 7, 3, 10, 2]] [4, 2, 3, 0, 5, 1] (by omega) <;> decide +kernel
theorem ex6_2_1 (k : Nat) (hk : 3≤k) : Realizes k 6 (0,2) (0,3) := by
 apply fromCertificate 2 7 5 0 [[8, 0, 12, 1, 11, 2], [7, 6, 10, 3, 9, 4]] [4, 2, 3, 0, 5, 1] (by omega) <;> decide +kernel
theorem ex6_3_0 (k : Nat) (hk : 3≤k) : Realizes k 6 (0,2) (0,1) := by
 apply fromCertificate 2 7 1 0 [[11, 0, 12, 3, 10, 2], [7, 6, 8, 5, 9, 4]] [0, 5, 1, 4, 2, 3] (by omega) <;> decide +kernel
theorem ex6_3_1 (k : Nat) (hk : 3≤k) : Realizes k 6 (0,1) (0,2) := by
 apply fromCertificate 2 7 2 0 [[12, 0, 11, 3, 10, 1], [8, 6, 7, 4, 9, 5]] [1, 3, 2, 5, 0, 4] (by omega) <;> decide +kernel
theorem ex6_4_0 (k : Nat) (hk : 3≤k) : Realizes k 6 (0,1) (0,0) := by
 apply fromCertificate 2 7 1 0 [[12, 0, 10, 3, 11, 2], [7, 6, 8, 5, 9, 4]] [0, 5, 1, 4, 2, 3] (by omega) <;> decide +kernel
theorem ex6_4_1 (k : Nat) (hk : 3≤k) : Realizes k 6 (0,0) (0,1) := by
 apply fromCertificate 1 4 0 0 [[6, 1, 5, 2, 4, 3]] [2, 3, 1, 4, 0, 5] (by omega) <;> decide +kernel
theorem ex6_5_0 (k : Nat) (hk : 3≤k) : Realizes k 6 (0,0) (1,0) := by
 apply fromCertificate 3 9 0 1 [[18, 12, 4, 13, 6, 11], [17, 7, 10, 8, 9, 5], [16, 1, 15, 2, 14, 3]] [3, 2, 4, 1, 5, 0] (by omega) <;> decide +kernel
theorem length_6 (k : Nat) (hk : 3≤k) : Goal k 6 := by
 apply reduce hk
 refine ⟨ex6_5_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex6_4_1 k hk,ex6_4_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex6_3_1 k hk,ex6_3_0 k hk⟩
 by_cases h : j=2
 · subst j; exact ⟨ex6_2_1 k hk,ex6_2_0 k hk⟩
 by_cases h : j=3
 · subst j; exact ⟨ex6_1_1 k hk,ex6_1_0 k hk⟩
 by_cases h : j=4
 · subst j; exact ⟨ex6_0_1 k hk,ex6_0_0 k hk⟩
 omega
#print axioms length_6
end Spider

import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex8_0_0 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,7) (0,6) := by
 apply fromCertificate 2 9 4 0 [[13, 3, 14, 2, 15, 1, 16, 0], [12, 5, 11, 6, 10, 7, 9, 8]] [3, 4, 2, 5, 1, 6, 0, 7] (by omega) <;> decide +kernel
theorem ex8_0_1 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,6) (0,7) := by
 apply fromCertificate 2 9 5 0 [[12, 2, 15, 3, 14, 0, 16, 1], [13, 4, 10, 8, 9, 6, 11, 7]] [4, 3, 5, 2, 6, 1, 7, 0] (by omega) <;> decide +kernel
theorem ex8_1_0 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,6) (0,5) := by
 apply fromCertificate 2 9 7 0 [[11, 1, 14, 3, 15, 0, 16, 2], [10, 8, 9, 4, 13, 5, 12, 6]] [6, 1, 7, 0, 4, 3, 5, 2] (by omega) <;> decide +kernel
theorem ex8_1_1 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,5) (0,6) := by
 apply fromCertificate 2 9 5 0 [[12, 2, 14, 3, 16, 0, 15, 1], [13, 4, 10, 8, 9, 6, 11, 7]] [4, 3, 5, 2, 6, 1, 7, 0] (by omega) <;> decide +kernel
theorem ex8_2_0 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,5) (0,4) := by
 apply fromCertificate 2 9 2 0 [[12, 6, 13, 1, 16, 0, 14, 5], [15, 4, 9, 8, 10, 7, 11, 3]] [1, 6, 0, 7, 3, 4, 2, 5] (by omega) <;> decide +kernel
theorem ex8_2_1 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,4) (0,5) := by
 apply fromCertificate 2 9 4 0 [[13, 5, 12, 0, 16, 1, 15, 2], [14, 3, 9, 8, 10, 7, 11, 6]] [3, 4, 2, 5, 1, 6, 0, 7] (by omega) <;> decide +kernel
theorem ex8_3_0 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,4) (0,3) := by
 apply fromCertificate 2 9 7 0 [[11, 1, 15, 0, 16, 3, 14, 2], [10, 8, 9, 4, 13, 5, 12, 6]] [6, 1, 7, 0, 4, 3, 5, 2] (by omega) <;> decide +kernel
theorem ex8_3_1 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,3) (0,4) := by
 apply fromCertificate 2 9 5 0 [[12, 2, 16, 0, 15, 3, 14, 1], [13, 4, 10, 8, 9, 6, 11, 7]] [4, 3, 5, 2, 6, 1, 7, 0] (by omega) <;> decide +kernel
theorem ex8_4_0 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,3) (0,2) := by
 apply fromCertificate 2 9 7 0 [[11, 1, 16, 0, 14, 3, 15, 2], [10, 8, 9, 4, 13, 5, 12, 6]] [6, 1, 7, 0, 4, 3, 5, 2] (by omega) <;> decide +kernel
theorem ex8_4_1 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,2) (0,3) := by
 apply fromCertificate 2 9 7 0 [[10, 0, 16, 1, 15, 2, 14, 3], [9, 8, 12, 4, 13, 6, 11, 5]] [6, 1, 7, 0, 4, 3, 5, 2] (by omega) <;> decide +kernel
theorem ex8_5_0 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,2) (0,1) := by
 apply fromCertificate 2 9 3 0 [[15, 0, 16, 2, 13, 4, 14, 1], [11, 6, 12, 5, 9, 8, 10, 7]] [2, 5, 3, 4, 0, 7, 1, 6] (by omega) <;> decide +kernel
theorem ex8_5_1 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,1) (0,2) := by
 apply fromCertificate 2 9 2 0 [[16, 0, 15, 3, 12, 4, 14, 1], [13, 6, 11, 5, 9, 8, 10, 7]] [1, 6, 0, 7, 3, 4, 2, 5] (by omega) <;> decide +kernel
theorem ex8_6_0 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,1) (0,0) := by
 apply fromCertificate 2 9 1 0 [[16, 0, 14, 4, 13, 2, 15, 3], [9, 8, 10, 7, 11, 6, 12, 5]] [0, 7, 1, 6, 2, 5, 3, 4] (by omega) <;> decide +kernel
theorem ex8_6_1 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,0) (0,1) := by
 apply fromCertificate 1 5 0 0 [[8, 1, 7, 2, 6, 3, 5, 4]] [3, 4, 2, 5, 1, 6, 0, 7] (by omega) <;> decide +kernel
theorem ex8_7_0 (k : Nat) (hk : 3≤k) : Realizes k 8 (0,0) (1,0) := by
 apply fromCertificate 3 12 0 1 [[24, 16, 7, 12, 11, 13, 10, 14], [23, 9, 15, 8, 18, 5, 17, 6], [22, 1, 21, 2, 20, 3, 19, 4]] [4, 3, 5, 2, 6, 1, 7, 0] (by omega) <;> decide +kernel
theorem length_8 (k : Nat) (hk : 3≤k) : Goal k 8 := by
 apply reduce hk
 refine ⟨ex8_7_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex8_6_1 k hk,ex8_6_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex8_5_1 k hk,ex8_5_0 k hk⟩
 by_cases h : j=2
 · subst j; exact ⟨ex8_4_1 k hk,ex8_4_0 k hk⟩
 by_cases h : j=3
 · subst j; exact ⟨ex8_3_1 k hk,ex8_3_0 k hk⟩
 by_cases h : j=4
 · subst j; exact ⟨ex8_2_1 k hk,ex8_2_0 k hk⟩
 by_cases h : j=5
 · subst j; exact ⟨ex8_1_1 k hk,ex8_1_0 k hk⟩
 by_cases h : j=6
 · subst j; exact ⟨ex8_0_1 k hk,ex8_0_0 k hk⟩
 omega
#print axioms length_8
end Spider

import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex7_0_0 (k : Nat) (hk : 3≤k) : Realizes k 7 (0,6) (0,5) := by
 apply fromCertificate 2 7 3 0 [[11, 2, 12, 1, 13, 0, 14], [10, 4, 9, 5, 8, 6, 7]] [3, 4, 2, 5, 1, 6, 0] (by omega) <;> decide +kernel
theorem ex7_0_1 (k : Nat) (hk : 3≤k) : Realizes k 7 (0,5) (0,6) := by
 apply fromCertificate 2 7 4 0 [[12, 1, 11, 2, 14, 0, 13], [9, 3, 10, 6, 7, 5, 8]] [4, 2, 3, 0, 6, 1, 5] (by omega) <;> decide +kernel
theorem ex7_1_0 (k : Nat) (hk : 3≤k) : Realizes k 7 (0,5) (0,4) := by
 apply fromCertificate 2 7 5 0 [[13, 2, 11, 1, 14, 0, 12], [8, 6, 7, 3, 10, 4, 9]] [5, 1, 6, 0, 3, 2, 4] (by omega) <;> decide +kernel
theorem ex7_1_1 (k : Nat) (hk : 3≤k) : Realizes k 7 (0,4) (0,5) := by
 apply fromCertificate 2 7 4 0 [[12, 2, 11, 0, 14, 1, 13], [9, 3, 10, 6, 7, 5, 8]] [4, 2, 3, 0, 6, 1, 5] (by omega) <;> decide +kernel
theorem ex7_2_0 (k : Nat) (hk : 3≤k) : Realizes k 7 (0,4) (0,3) := by
 apply fromCertificate 2 7 1 0 [[12, 3, 13, 0, 14, 2, 10], [8, 4, 9, 6, 7, 5, 11]] [1, 5, 0, 6, 3, 4, 2] (by omega) <;> decide +kernel
theorem ex7_2_1 (k : Nat) (hk : 3≤k) : Realizes k 7 (0,3) (0,4) := by
 apply fromCertificate 2 7 5 0 [[8, 4, 14, 0, 13, 1, 12], [7, 6, 11, 2, 10, 3, 9]] [5, 1, 6, 0, 3, 2, 4] (by omega) <;> decide +kernel
theorem ex7_3_0 (k : Nat) (hk : 3≤k) : Realizes k 7 (0,3) (0,2) := by
 apply fromCertificate 2 7 5 0 [[13, 1, 14, 0, 11, 2, 12], [8, 6, 7, 3, 10, 4, 9]] [5, 1, 6, 0, 3, 2, 4] (by omega) <;> decide +kernel
theorem ex7_3_1 (k : Nat) (hk : 3≤k) : Realizes k 7 (0,2) (0,3) := by
 apply fromCertificate 2 7 4 0 [[12, 0, 14, 1, 11, 2, 13], [9, 3, 10, 6, 7, 5, 8]] [4, 2, 3, 0, 6, 1, 5] (by omega) <;> decide +kernel
theorem ex7_4_0 (k : Nat) (hk : 3≤k) : Realizes k 7 (0,2) (0,1) := by
 apply fromCertificate 2 7 5 0 [[13, 0, 14, 2, 11, 1, 12], [8, 6, 7, 3, 10, 4, 9]] [5, 1, 6, 0, 3, 2, 4] (by omega) <;> decide +kernel
theorem ex7_4_1 (k : Nat) (hk : 3≤k) : Realizes k 7 (0,1) (0,2) := by
 apply fromCertificate 2 7 6 0 [[14, 0, 13, 1, 12, 2, 11], [7, 5, 8, 4, 9, 3, 10]] [6, 0, 5, 1, 4, 2, 3] (by omega) <;> decide +kernel
theorem ex7_5_0 (k : Nat) (hk : 3≤k) : Realizes k 7 (0,1) (0,0) := by
 apply fromCertificate 2 7 1 0 [[14, 0, 12, 3, 10, 2, 13], [11, 5, 7, 6, 9, 4, 8]] [1, 5, 0, 6, 3, 4, 2] (by omega) <;> decide +kernel
theorem ex7_5_1 (k : Nat) (hk : 3≤k) : Realizes k 7 (0,0) (0,1) := by
 apply fromCertificate 1 4 0 0 [[7, 1, 6, 2, 5, 3, 4]] [3, 4, 2, 5, 1, 6, 0] (by omega) <;> decide +kernel
theorem ex7_6_0 (k : Nat) (hk : 3≤k) : Realizes k 7 (0,0) (1,0) := by
 apply fromCertificate 2 7 0 0 [[14, 2, 7, 6, 8, 5, 9], [13, 4, 10, 3, 11, 1, 12]] [0, 6, 1, 5, 2, 4, 3] (by omega) <;> decide +kernel
theorem length_7 (k : Nat) (hk : 3≤k) : Goal k 7 := by
 apply reduce hk
 refine ⟨ex7_6_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex7_5_1 k hk,ex7_5_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex7_4_1 k hk,ex7_4_0 k hk⟩
 by_cases h : j=2
 · subst j; exact ⟨ex7_3_1 k hk,ex7_3_0 k hk⟩
 by_cases h : j=3
 · subst j; exact ⟨ex7_2_1 k hk,ex7_2_0 k hk⟩
 by_cases h : j=4
 · subst j; exact ⟨ex7_1_1 k hk,ex7_1_0 k hk⟩
 by_cases h : j=5
 · subst j; exact ⟨ex7_0_1 k hk,ex7_0_0 k hk⟩
 omega
#print axioms length_7
end Spider

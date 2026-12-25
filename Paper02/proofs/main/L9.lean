import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex9_0_0 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,8) (0,7) := by
 apply fromCertificate 2 9 4 0 [[14, 3, 15, 2, 16, 1, 17, 0, 18], [13, 5, 12, 6, 11, 7, 10, 8, 9]] [4, 5, 3, 6, 2, 7, 1, 8, 0] (by omega) <;> decide +kernel
theorem ex9_0_1 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,7) (0,8) := by
 apply fromCertificate 2 9 3 0 [[13, 4, 16, 1, 15, 2, 18, 0, 17], [14, 6, 11, 5, 12, 8, 9, 7, 10]] [3, 5, 4, 7, 0, 8, 2, 6, 1] (by omega) <;> decide +kernel
theorem ex9_1_0 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,7) (0,6) := by
 apply fromCertificate 2 9 4 0 [[12, 5, 17, 2, 15, 1, 18, 0, 16], [13, 3, 14, 8, 9, 7, 10, 6, 11]] [4, 5, 3, 6, 2, 7, 1, 8, 0] (by omega) <;> decide +kernel
theorem ex9_1_1 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,6) (0,7) := by
 apply fromCertificate 2 9 3 0 [[13, 4, 16, 2, 15, 0, 18, 1, 17], [14, 6, 11, 5, 12, 8, 9, 7, 10]] [3, 5, 4, 7, 0, 8, 2, 6, 1] (by omega) <;> decide +kernel
theorem ex9_2_0 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,6) (0,5) := by
 apply fromCertificate 2 9 1 0 [[13, 4, 14, 3, 17, 0, 18, 2, 15], [16, 8, 9, 7, 10, 6, 11, 5, 12]] [1, 6, 2, 8, 0, 7, 4, 5, 3] (by omega) <;> decide +kernel
theorem ex9_2_1 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,5) (0,6) := by
 apply fromCertificate 2 9 2 0 [[14, 3, 13, 4, 18, 0, 17, 1, 16], [15, 7, 10, 8, 9, 5, 12, 6, 11]] [2, 6, 1, 7, 0, 8, 5, 3, 4] (by omega) <;> decide +kernel
theorem ex9_3_0 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,5) (0,4) := by
 apply fromCertificate 2 9 4 0 [[12, 5, 17, 1, 18, 0, 15, 2, 16], [13, 3, 14, 8, 9, 7, 10, 6, 11]] [4, 5, 3, 6, 2, 7, 1, 8, 0] (by omega) <;> decide +kernel
theorem ex9_3_1 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,4) (0,5) := by
 apply fromCertificate 2 9 3 0 [[13, 4, 16, 0, 18, 1, 15, 2, 17], [14, 6, 11, 5, 12, 8, 9, 7, 10]] [3, 5, 4, 7, 0, 8, 2, 6, 1] (by omega) <;> decide +kernel
theorem ex9_4_0 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,4) (0,3) := by
 apply fromCertificate 2 9 4 0 [[12, 5, 17, 0, 18, 2, 15, 1, 16], [13, 3, 14, 8, 9, 7, 10, 6, 11]] [4, 5, 3, 6, 2, 7, 1, 8, 0] (by omega) <;> decide +kernel
theorem ex9_4_1 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,3) (0,4) := by
 apply fromCertificate 2 9 7 0 [[11, 6, 18, 0, 17, 1, 16, 2, 15], [10, 8, 9, 3, 14, 4, 13, 5, 12]] [7, 2, 6, 0, 8, 1, 4, 3, 5] (by omega) <;> decide +kernel
theorem ex9_5_0 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,3) (0,2) := by
 apply fromCertificate 2 9 5 0 [[15, 1, 18, 0, 16, 3, 14, 2, 17], [12, 4, 13, 7, 9, 8, 11, 6, 10]] [5, 3, 4, 1, 8, 0, 6, 2, 7] (by omega) <;> decide +kernel
theorem ex9_5_1 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,2) (0,3) := by
 apply fromCertificate 2 9 3 0 [[16, 0, 18, 1, 15, 4, 14, 2, 17], [12, 5, 13, 7, 9, 8, 11, 6, 10]] [3, 5, 4, 7, 0, 8, 2, 6, 1] (by omega) <;> decide +kernel
theorem ex9_6_0 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,2) (0,1) := by
 apply fromCertificate 2 9 7 0 [[17, 0, 18, 2, 14, 3, 16, 1, 15], [10, 8, 9, 5, 13, 4, 11, 6, 12]] [7, 2, 6, 0, 8, 1, 4, 3, 5] (by omega) <;> decide +kernel
theorem ex9_6_1 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,1) (0,2) := by
 apply fromCertificate 2 9 8 0 [[18, 0, 17, 1, 16, 2, 15, 3, 14], [9, 7, 10, 6, 11, 5, 12, 4, 13]] [8, 0, 7, 1, 6, 2, 5, 3, 4] (by omega) <;> decide +kernel
theorem ex9_7_0 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,1) (0,0) := by
 apply fromCertificate 2 9 1 0 [[18, 0, 14, 8, 9, 7, 10, 6, 11], [17, 2, 12, 5, 13, 4, 15, 3, 16]] [1, 6, 2, 8, 0, 7, 4, 5, 3] (by omega) <;> decide +kernel
theorem ex9_7_1 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,0) (0,1) := by
 apply fromCertificate 1 5 0 0 [[9, 1, 8, 2, 7, 3, 6, 4, 5]] [4, 5, 3, 6, 2, 7, 1, 8, 0] (by omega) <;> decide +kernel
theorem ex9_8_0 (k : Nat) (hk : 3≤k) : Realizes k 9 (0,0) (1,0) := by
 apply fromCertificate 2 9 0 0 [[18, 3, 14, 8, 9, 7, 10, 6, 11], [17, 1, 13, 4, 12, 5, 15, 2, 16]] [0, 8, 1, 7, 2, 6, 3, 5, 4] (by omega) <;> decide +kernel
theorem length_9 (k : Nat) (hk : 3≤k) : Goal k 9 := by
 apply reduce hk
 refine ⟨ex9_8_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex9_7_1 k hk,ex9_7_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex9_6_1 k hk,ex9_6_0 k hk⟩
 by_cases h : j=2
 · subst j; exact ⟨ex9_5_1 k hk,ex9_5_0 k hk⟩
 by_cases h : j=3
 · subst j; exact ⟨ex9_4_1 k hk,ex9_4_0 k hk⟩
 by_cases h : j=4
 · subst j; exact ⟨ex9_3_1 k hk,ex9_3_0 k hk⟩
 by_cases h : j=5
 · subst j; exact ⟨ex9_2_1 k hk,ex9_2_0 k hk⟩
 by_cases h : j=6
 · subst j; exact ⟨ex9_1_1 k hk,ex9_1_0 k hk⟩
 by_cases h : j=7
 · subst j; exact ⟨ex9_0_1 k hk,ex9_0_0 k hk⟩
 omega
#print axioms length_9
end Spider

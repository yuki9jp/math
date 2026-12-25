import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex10_0_0 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,9) (0,8) := by
 apply fromCertificate 2 11 5 0 [[16, 4, 17, 3, 18, 2, 19, 1, 20, 0], [15, 6, 14, 7, 13, 8, 12, 9, 11, 10]] [4, 5, 3, 6, 2, 7, 1, 8, 0, 9] (by omega) <;> decide +kernel
theorem ex10_0_1 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,8) (0,9) := by
 apply fromCertificate 2 11 4 0 [[17, 5, 16, 2, 19, 3, 18, 0, 20, 1], [14, 7, 15, 6, 12, 10, 11, 8, 13, 9]] [3, 6, 4, 5, 1, 9, 0, 7, 2, 8] (by omega) <;> decide +kernel
theorem ex10_1_0 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,8) (0,7) := by
 apply fromCertificate 2 11 5 0 [[16, 6, 15, 1, 18, 3, 19, 0, 20, 2], [17, 4, 12, 9, 11, 10, 14, 7, 13, 8]] [4, 5, 3, 6, 2, 7, 1, 8, 0, 9] (by omega) <;> decide +kernel
theorem ex10_1_1 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,7) (0,8) := by
 apply fromCertificate 2 11 4 0 [[17, 5, 16, 2, 18, 3, 20, 0, 19, 1], [14, 7, 15, 6, 12, 10, 11, 8, 13, 9]] [3, 6, 4, 5, 1, 9, 0, 7, 2, 8] (by omega) <;> decide +kernel
theorem ex10_2_0 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,7) (0,6) := by
 apply fromCertificate 2 11 2 0 [[19, 5, 16, 4, 17, 1, 20, 0, 18, 3], [12, 9, 11, 10, 14, 6, 15, 8, 13, 7]] [1, 8, 0, 9, 3, 5, 4, 7, 2, 6] (by omega) <;> decide +kernel
theorem ex10_2_1 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,6) (0,7) := by
 apply fromCertificate 2 11 3 0 [[18, 4, 17, 5, 16, 0, 20, 1, 19, 2], [13, 9, 12, 10, 11, 6, 15, 7, 14, 8]] [2, 6, 3, 5, 4, 9, 0, 8, 1, 7] (by omega) <;> decide +kernel
theorem ex10_3_0 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,6) (0,5) := by
 apply fromCertificate 2 11 5 0 [[16, 6, 15, 1, 19, 0, 20, 3, 18, 2], [17, 4, 12, 9, 11, 10, 14, 7, 13, 8]] [4, 5, 3, 6, 2, 7, 1, 8, 0, 9] (by omega) <;> decide +kernel
theorem ex10_3_1 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,5) (0,6) := by
 apply fromCertificate 2 11 4 0 [[17, 5, 16, 2, 20, 0, 19, 3, 18, 1], [14, 7, 15, 6, 12, 10, 11, 8, 13, 9]] [3, 6, 4, 5, 1, 9, 0, 7, 2, 8] (by omega) <;> decide +kernel
theorem ex10_4_0 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,5) (0,4) := by
 apply fromCertificate 2 11 5 0 [[16, 6, 15, 1, 20, 0, 18, 3, 19, 2], [17, 4, 12, 9, 11, 10, 14, 7, 13, 8]] [4, 5, 3, 6, 2, 7, 1, 8, 0, 9] (by omega) <;> decide +kernel
theorem ex10_4_1 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,4) (0,5) := by
 apply fromCertificate 2 11 9 0 [[13, 8, 14, 0, 20, 1, 19, 2, 18, 3], [12, 10, 11, 4, 17, 5, 16, 6, 15, 7]] [8, 1, 9, 0, 6, 4, 5, 2, 7, 3] (by omega) <;> decide +kernel
theorem ex10_5_0 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,4) (0,3) := by
 apply fromCertificate 2 11 1 0 [[18, 3, 19, 0, 20, 2, 16, 5, 17, 4], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6]] [0, 9, 1, 8, 2, 7, 3, 6, 4, 5] (by omega) <;> decide +kernel
theorem ex10_5_1 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,3) (0,4) := by
 apply fromCertificate 2 11 6 0 [[17, 2, 20, 0, 19, 3, 16, 4, 18, 1], [15, 5, 13, 8, 14, 7, 11, 10, 12, 9]] [5, 4, 6, 3, 7, 2, 8, 1, 9, 0] (by omega) <;> decide +kernel
theorem ex10_6_0 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,3) (0,2) := by
 apply fromCertificate 2 11 8 0 [[13, 1, 20, 0, 18, 4, 17, 2, 19, 3], [12, 9, 11, 10, 16, 5, 15, 6, 14, 7]] [7, 3, 6, 4, 5, 0, 9, 1, 8, 2] (by omega) <;> decide +kernel
theorem ex10_6_1 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,2) (0,3) := by
 apply fromCertificate 2 11 9 0 [[12, 0, 20, 1, 19, 2, 18, 3, 17, 4], [11, 10, 14, 7, 13, 8, 16, 5, 15, 6]] [8, 1, 9, 0, 6, 4, 5, 2, 7, 3] (by omega) <;> decide +kernel
theorem ex10_7_0 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,2) (0,1) := by
 apply fromCertificate 2 11 1 0 [[19, 0, 20, 3, 18, 2, 16, 5, 17, 4], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6]] [0, 9, 1, 8, 2, 7, 3, 6, 4, 5] (by omega) <;> decide +kernel
theorem ex10_7_1 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,1) (0,2) := by
 apply fromCertificate 2 11 3 0 [[20, 0, 19, 1, 16, 5, 17, 4, 18, 2], [13, 9, 12, 10, 11, 6, 15, 7, 14, 8]] [2, 6, 3, 5, 4, 9, 0, 8, 1, 7] (by omega) <;> decide +kernel
theorem ex10_8_0 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,1) (0,0) := by
 apply fromCertificate 2 11 1 0 [[20, 0, 18, 3, 19, 2, 16, 5, 17, 4], [11, 10, 12, 9, 13, 8, 14, 7, 15, 6]] [0, 9, 1, 8, 2, 7, 3, 6, 4, 5] (by omega) <;> decide +kernel
theorem ex10_8_1 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,0) (0,1) := by
 apply fromCertificate 1 6 0 0 [[10, 1, 9, 2, 8, 3, 7, 4, 6, 5]] [4, 5, 3, 6, 2, 7, 1, 8, 0, 9] (by omega) <;> decide +kernel
theorem ex10_9_0 (k : Nat) (hk : 3≤k) : Realizes k 10 (0,0) (1,0) := by
 apply fromCertificate 3 15 0 1 [[30, 20, 6, 23, 7, 22, 9, 21, 10, 18], [29, 11, 16, 12, 19, 13, 15, 14, 17, 8], [28, 1, 27, 2, 26, 3, 25, 4, 24, 5]] [5, 4, 6, 3, 7, 2, 8, 1, 9, 0] (by omega) <;> decide +kernel
theorem length_10 (k : Nat) (hk : 3≤k) : Goal k 10 := by
 apply reduce hk
 refine ⟨ex10_9_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex10_8_1 k hk,ex10_8_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex10_7_1 k hk,ex10_7_0 k hk⟩
 by_cases h : j=2
 · subst j; exact ⟨ex10_6_1 k hk,ex10_6_0 k hk⟩
 by_cases h : j=3
 · subst j; exact ⟨ex10_5_1 k hk,ex10_5_0 k hk⟩
 by_cases h : j=4
 · subst j; exact ⟨ex10_4_1 k hk,ex10_4_0 k hk⟩
 by_cases h : j=5
 · subst j; exact ⟨ex10_3_1 k hk,ex10_3_0 k hk⟩
 by_cases h : j=6
 · subst j; exact ⟨ex10_2_1 k hk,ex10_2_0 k hk⟩
 by_cases h : j=7
 · subst j; exact ⟨ex10_1_1 k hk,ex10_1_0 k hk⟩
 by_cases h : j=8
 · subst j; exact ⟨ex10_0_1 k hk,ex10_0_0 k hk⟩
 omega
#print axioms length_10
end Spider

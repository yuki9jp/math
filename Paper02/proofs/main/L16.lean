import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex16_0_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,15) (0,14) := by
 apply fromCertificate 2 17 8 0 [[25, 7, 26, 6, 27, 5, 28, 4, 29, 3, 30, 2, 31, 1, 32, 0], [24, 9, 23, 10, 22, 11, 21, 12, 20, 13, 19, 14, 18, 15, 17, 16]] [7, 8, 6, 9, 5, 10, 4, 11, 3, 12, 2, 13, 1, 14, 0, 15] (by omega) <;> decide +kernel
theorem ex16_0_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,14) (0,15) := by
 apply fromCertificate 2 17 9 0 [[24, 6, 27, 7, 26, 4, 29, 5, 28, 2, 31, 3, 30, 0, 32, 1], [25, 8, 22, 11, 23, 10, 20, 13, 21, 12, 18, 16, 17, 14, 19, 15]] [8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15, 0] (by omega) <;> decide +kernel
theorem ex16_1_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,14) (0,13) := by
 apply fromCertificate 2 17 8 0 [[25, 9, 24, 4, 29, 5, 28, 6, 27, 1, 30, 3, 31, 0, 32, 2], [26, 7, 21, 12, 22, 11, 23, 10, 18, 15, 17, 16, 20, 13, 19, 14]] [7, 8, 6, 9, 5, 10, 4, 11, 3, 12, 2, 13, 1, 14, 0, 15] (by omega) <;> decide +kernel
theorem ex16_1_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,13) (0,14) := by
 apply fromCertificate 2 17 9 0 [[24, 6, 27, 7, 26, 4, 29, 5, 28, 2, 30, 3, 32, 0, 31, 1], [25, 8, 22, 11, 23, 10, 20, 13, 21, 12, 18, 16, 17, 14, 19, 15]] [8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15, 0] (by omega) <;> decide +kernel
theorem ex16_2_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,13) (0,12) := by
 apply fromCertificate 2 17 7 0 [[26, 8, 25, 9, 24, 2, 31, 5, 28, 4, 29, 1, 32, 0, 30, 3], [27, 6, 20, 14, 19, 15, 18, 16, 17, 10, 23, 11, 22, 12, 21, 13]] [6, 9, 7, 8, 4, 11, 5, 10, 2, 13, 3, 12, 0, 15, 1, 14] (by omega) <;> decide +kernel
theorem ex16_2_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,12) (0,13) := by
 apply fromCertificate 2 17 6 0 [[27, 7, 26, 8, 25, 3, 30, 4, 29, 5, 28, 0, 32, 1, 31, 2], [22, 11, 23, 10, 24, 9, 19, 15, 18, 16, 17, 12, 21, 13, 20, 14]] [5, 10, 6, 9, 7, 8, 2, 14, 1, 15, 0, 11, 4, 12, 3, 13] (by omega) <;> decide +kernel
theorem ex16_3_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,12) (0,11) := by
 apply fromCertificate 2 17 8 0 [[25, 9, 24, 4, 29, 5, 28, 6, 27, 1, 31, 0, 32, 3, 30, 2], [26, 7, 21, 12, 22, 11, 23, 10, 18, 15, 17, 16, 20, 13, 19, 14]] [7, 8, 6, 9, 5, 10, 4, 11, 3, 12, 2, 13, 1, 14, 0, 15] (by omega) <;> decide +kernel
theorem ex16_3_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,11) (0,12) := by
 apply fromCertificate 2 17 9 0 [[24, 6, 27, 7, 26, 4, 29, 5, 28, 2, 32, 0, 31, 3, 30, 1], [25, 8, 22, 11, 23, 10, 20, 13, 21, 12, 18, 16, 17, 14, 19, 15]] [8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15, 0] (by omega) <;> decide +kernel
theorem ex16_4_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,11) (0,10) := by
 apply fromCertificate 2 17 8 0 [[25, 9, 24, 4, 29, 5, 28, 6, 27, 1, 32, 0, 30, 3, 31, 2], [26, 7, 21, 12, 22, 11, 23, 10, 18, 15, 17, 16, 20, 13, 19, 14]] [7, 8, 6, 9, 5, 10, 4, 11, 3, 12, 2, 13, 1, 14, 0, 15] (by omega) <;> decide +kernel
theorem ex16_4_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,10) (0,11) := by
 apply fromCertificate 2 17 11 0 [[22, 4, 29, 5, 28, 6, 27, 7, 26, 0, 32, 1, 31, 2, 30, 3], [23, 10, 24, 9, 25, 8, 18, 15, 17, 16, 20, 12, 21, 14, 19, 13]] [10, 5, 9, 6, 8, 7, 13, 1, 14, 0, 15, 4, 11, 3, 12, 2] (by omega) <;> decide +kernel
theorem ex16_5_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,10) (0,9) := by
 apply fromCertificate 2 17 8 0 [[25, 9, 24, 10, 23, 1, 30, 3, 31, 0, 32, 2, 28, 5, 29, 4], [26, 7, 27, 6, 18, 15, 17, 16, 20, 13, 19, 14, 22, 11, 21, 12]] [7, 8, 6, 9, 5, 10, 4, 11, 3, 12, 2, 13, 1, 14, 0, 15] (by omega) <;> decide +kernel
theorem ex16_5_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,9) (0,10) := by
 apply fromCertificate 2 17 7 0 [[26, 8, 25, 5, 27, 6, 29, 2, 32, 0, 31, 3, 28, 4, 30, 1], [23, 10, 24, 9, 21, 12, 22, 11, 19, 14, 20, 13, 17, 16, 18, 15]] [6, 9, 7, 8, 4, 11, 5, 10, 2, 13, 3, 12, 0, 15, 1, 14] (by omega) <;> decide +kernel
theorem ex16_6_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,9) (0,8) := by
 apply fromCertificate 2 17 5 0 [[28, 6, 27, 7, 26, 8, 25, 1, 32, 0, 30, 4, 29, 2, 31, 3], [21, 12, 22, 11, 23, 10, 24, 9, 17, 16, 18, 15, 19, 14, 20, 13]] [4, 11, 5, 10, 6, 9, 7, 8, 0, 15, 1, 14, 2, 13, 3, 12] (by omega) <;> decide +kernel
theorem ex16_6_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,8) (0,9) := by
 apply fromCertificate 2 17 6 0 [[27, 7, 26, 8, 25, 9, 24, 0, 32, 1, 31, 2, 30, 3, 29, 4], [28, 5, 19, 14, 18, 15, 17, 16, 22, 11, 23, 10, 20, 13, 21, 12]] [5, 10, 6, 9, 7, 8, 2, 14, 1, 15, 0, 11, 4, 12, 3, 13] (by omega) <;> decide +kernel
theorem ex16_7_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,8) (0,7) := by
 apply fromCertificate 2 17 13 0 [[20, 12, 21, 1, 30, 3, 31, 0, 32, 2, 28, 6, 27, 4, 29, 5], [19, 14, 18, 15, 17, 16, 26, 7, 25, 8, 24, 9, 23, 10, 22, 11]] [12, 3, 13, 2, 14, 1, 15, 0, 8, 7, 9, 6, 10, 5, 11, 4] (by omega) <;> decide +kernel
theorem ex16_7_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,7) (0,8) := by
 apply fromCertificate 2 17 10 0 [[23, 11, 22, 2, 30, 3, 32, 0, 31, 1, 27, 6, 28, 5, 29, 4], [24, 9, 25, 8, 26, 7, 17, 16, 18, 15, 19, 14, 20, 13, 21, 12]] [9, 6, 8, 7, 11, 4, 10, 5, 13, 2, 12, 3, 15, 0, 14, 1] (by omega) <;> decide +kernel
theorem ex16_8_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,7) (0,6) := by
 apply fromCertificate 2 17 8 0 [[25, 9, 24, 10, 23, 1, 32, 0, 30, 3, 31, 2, 28, 5, 29, 4], [26, 7, 27, 6, 18, 15, 17, 16, 20, 13, 19, 14, 22, 11, 21, 12]] [7, 8, 6, 9, 5, 10, 4, 11, 3, 12, 2, 13, 1, 14, 0, 15] (by omega) <;> decide +kernel
theorem ex16_8_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,6) (0,7) := by
 apply fromCertificate 2 17 14 0 [[20, 13, 21, 12, 22, 0, 32, 1, 31, 2, 30, 3, 29, 4, 28, 5], [19, 15, 18, 16, 17, 6, 27, 7, 26, 8, 25, 9, 24, 10, 23, 11]] [13, 2, 14, 1, 15, 0, 10, 6, 9, 7, 8, 3, 12, 4, 11, 5] (by omega) <;> decide +kernel
theorem ex16_9_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,6) (0,5) := by
 apply fromCertificate 2 17 14 0 [[19, 1, 30, 3, 31, 0, 32, 2, 28, 5, 29, 4, 26, 7, 27, 6], [18, 15, 17, 16, 22, 11, 21, 12, 20, 13, 25, 8, 24, 9, 23, 10]] [13, 2, 14, 1, 15, 0, 10, 6, 9, 7, 8, 3, 12, 4, 11, 5] (by omega) <;> decide +kernel
theorem ex16_9_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,5) (0,6) := by
 apply fromCertificate 2 17 13 0 [[20, 2, 30, 3, 32, 0, 31, 1, 27, 6, 26, 7, 29, 4, 28, 5], [19, 14, 18, 15, 17, 16, 24, 9, 25, 8, 22, 12, 21, 10, 23, 11]] [12, 3, 13, 2, 14, 1, 15, 0, 8, 7, 9, 6, 10, 5, 11, 4] (by omega) <;> decide +kernel
theorem ex16_10_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,5) (0,4) := by
 apply fromCertificate 2 17 13 0 [[20, 12, 21, 1, 32, 0, 30, 3, 31, 2, 28, 6, 27, 4, 29, 5], [19, 14, 18, 15, 17, 16, 26, 7, 25, 8, 24, 9, 23, 10, 22, 11]] [12, 3, 13, 2, 14, 1, 15, 0, 8, 7, 9, 6, 10, 5, 11, 4] (by omega) <;> decide +kernel
theorem ex16_10_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,4) (0,5) := by
 apply fromCertificate 2 17 14 0 [[19, 13, 20, 0, 32, 1, 31, 2, 30, 3, 29, 4, 28, 5, 27, 6], [18, 15, 17, 16, 24, 9, 25, 8, 26, 7, 21, 12, 22, 11, 23, 10]] [13, 2, 14, 1, 15, 0, 10, 6, 9, 7, 8, 3, 12, 4, 11, 5] (by omega) <;> decide +kernel
theorem ex16_11_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,4) (0,3) := by
 apply fromCertificate 2 17 1 0 [[30, 3, 31, 0, 32, 2, 28, 5, 29, 4, 26, 8, 25, 6, 27, 7], [17, 16, 18, 15, 19, 14, 20, 13, 21, 12, 22, 11, 23, 10, 24, 9]] [0, 15, 1, 14, 2, 13, 3, 12, 4, 11, 5, 10, 6, 9, 7, 8] (by omega) <;> decide +kernel
theorem ex16_11_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,3) (0,4) := by
 apply fromCertificate 2 17 2 0 [[30, 3, 32, 0, 31, 1, 27, 7, 26, 8, 25, 4, 29, 5, 28, 6], [18, 15, 17, 16, 20, 13, 19, 14, 22, 11, 21, 12, 24, 9, 23, 10]] [1, 14, 0, 15, 3, 12, 2, 13, 5, 10, 4, 11, 7, 8, 6, 9] (by omega) <;> decide +kernel
theorem ex16_12_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,3) (0,2) := by
 apply fromCertificate 2 17 14 0 [[19, 1, 32, 0, 30, 3, 31, 2, 28, 5, 29, 4, 26, 7, 27, 6], [18, 15, 17, 16, 22, 11, 21, 12, 20, 13, 25, 8, 24, 9, 23, 10]] [13, 2, 14, 1, 15, 0, 10, 6, 9, 7, 8, 3, 12, 4, 11, 5] (by omega) <;> decide +kernel
theorem ex16_12_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,2) (0,3) := by
 apply fromCertificate 2 17 15 0 [[18, 0, 32, 1, 31, 2, 30, 3, 29, 4, 28, 5, 27, 6, 26, 7], [17, 16, 20, 13, 19, 14, 22, 11, 21, 12, 24, 8, 25, 10, 23, 9]] [14, 1, 15, 0, 12, 3, 13, 2, 10, 5, 11, 4, 8, 7, 9, 6] (by omega) <;> decide +kernel
theorem ex16_13_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,2) (0,1) := by
 apply fromCertificate 2 17 3 0 [[31, 0, 32, 2, 29, 4, 30, 1, 25, 8, 26, 7, 27, 6, 28, 5], [19, 14, 18, 15, 17, 16, 22, 10, 23, 9, 24, 13, 20, 12, 21, 11]] [2, 13, 1, 14, 0, 15, 5, 9, 6, 8, 7, 12, 3, 11, 4, 10] (by omega) <;> decide +kernel
theorem ex16_13_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,1) (0,2) := by
 apply fromCertificate 2 17 2 0 [[32, 0, 31, 3, 30, 1, 27, 7, 26, 8, 25, 4, 29, 5, 28, 6], [18, 15, 17, 16, 20, 13, 19, 14, 22, 11, 21, 12, 24, 9, 23, 10]] [1, 14, 0, 15, 3, 12, 2, 13, 5, 10, 4, 11, 7, 8, 6, 9] (by omega) <;> decide +kernel
theorem ex16_14_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,1) (0,0) := by
 apply fromCertificate 2 17 1 0 [[32, 0, 30, 3, 31, 2, 28, 5, 29, 4, 26, 8, 25, 6, 27, 7], [17, 16, 18, 15, 19, 14, 20, 13, 21, 12, 22, 11, 23, 10, 24, 9]] [0, 15, 1, 14, 2, 13, 3, 12, 4, 11, 5, 10, 6, 9, 7, 8] (by omega) <;> decide +kernel
theorem ex16_14_1 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,0) (0,1) := by
 apply fromCertificate 1 9 0 0 [[16, 1, 15, 2, 14, 3, 13, 4, 12, 5, 11, 6, 10, 7, 9, 8]] [7, 8, 6, 9, 5, 10, 4, 11, 3, 12, 2, 13, 1, 14, 0, 15] (by omega) <;> decide +kernel
theorem ex16_15_0 (k : Nat) (hk : 3≤k) : Realizes k 16 (0,0) (1,0) := by
 apply fromCertificate 3 24 0 1 [[48, 32, 14, 33, 16, 31, 21, 25, 22, 24, 23, 28, 19, 27, 20, 26], [47, 17, 30, 18, 29, 15, 35, 12, 34, 13, 37, 9, 38, 11, 36, 10], [46, 1, 45, 2, 44, 3, 43, 4, 42, 5, 41, 6, 40, 7, 39, 8]] [8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15, 0] (by omega) <;> decide +kernel
theorem length_16 (k : Nat) (hk : 3≤k) : Goal k 16 := by
 apply reduce hk
 refine ⟨ex16_15_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex16_14_1 k hk,ex16_14_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex16_13_1 k hk,ex16_13_0 k hk⟩
 by_cases h : j=2
 · subst j; exact ⟨ex16_12_1 k hk,ex16_12_0 k hk⟩
 by_cases h : j=3
 · subst j; exact ⟨ex16_11_1 k hk,ex16_11_0 k hk⟩
 by_cases h : j=4
 · subst j; exact ⟨ex16_10_1 k hk,ex16_10_0 k hk⟩
 by_cases h : j=5
 · subst j; exact ⟨ex16_9_1 k hk,ex16_9_0 k hk⟩
 by_cases h : j=6
 · subst j; exact ⟨ex16_8_1 k hk,ex16_8_0 k hk⟩
 by_cases h : j=7
 · subst j; exact ⟨ex16_7_1 k hk,ex16_7_0 k hk⟩
 by_cases h : j=8
 · subst j; exact ⟨ex16_6_1 k hk,ex16_6_0 k hk⟩
 by_cases h : j=9
 · subst j; exact ⟨ex16_5_1 k hk,ex16_5_0 k hk⟩
 by_cases h : j=10
 · subst j; exact ⟨ex16_4_1 k hk,ex16_4_0 k hk⟩
 by_cases h : j=11
 · subst j; exact ⟨ex16_3_1 k hk,ex16_3_0 k hk⟩
 by_cases h : j=12
 · subst j; exact ⟨ex16_2_1 k hk,ex16_2_0 k hk⟩
 by_cases h : j=13
 · subst j; exact ⟨ex16_1_1 k hk,ex16_1_0 k hk⟩
 by_cases h : j=14
 · subst j; exact ⟨ex16_0_1 k hk,ex16_0_0 k hk⟩
 omega
#print axioms length_16
end Spider

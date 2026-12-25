import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex17_0_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,16) (0,15) := by
 apply fromCertificate 2 17 8 0 [[26, 7, 27, 6, 28, 5, 29, 4, 30, 3, 31, 2, 32, 1, 33, 0, 34], [25, 9, 24, 10, 23, 11, 22, 12, 21, 13, 20, 14, 19, 15, 18, 16, 17]] [8, 9, 7, 10, 6, 11, 5, 12, 4, 13, 3, 14, 2, 15, 1, 16, 0] (by omega) <;> decide +kernel
theorem ex17_0_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,15) (0,16) := by
 apply fromCertificate 2 17 7 0 [[25, 8, 28, 5, 27, 6, 30, 3, 29, 4, 32, 1, 31, 2, 34, 0, 33], [26, 10, 23, 9, 24, 12, 21, 11, 22, 14, 19, 13, 20, 16, 17, 15, 18]] [7, 9, 8, 11, 4, 12, 6, 10, 5, 14, 2, 13, 3, 16, 0, 15, 1] (by omega) <;> decide +kernel
theorem ex17_1_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,15) (0,14) := by
 apply fromCertificate 2 17 6 0 [[26, 7, 25, 8, 30, 3, 29, 4, 28, 5, 33, 2, 31, 1, 34, 0, 32], [27, 11, 22, 10, 23, 9, 24, 14, 18, 15, 17, 16, 21, 12, 20, 13, 19]] [6, 10, 7, 9, 8, 13, 3, 12, 4, 11, 5, 16, 0, 15, 1, 14, 2] (by omega) <;> decide +kernel
theorem ex17_1_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,14) (0,15) := by
 apply fromCertificate 2 17 7 0 [[25, 8, 28, 5, 27, 6, 30, 3, 29, 4, 32, 2, 31, 0, 34, 1, 33], [26, 10, 23, 9, 24, 12, 21, 11, 22, 14, 19, 13, 20, 16, 17, 15, 18]] [7, 9, 8, 11, 4, 12, 6, 10, 5, 14, 2, 13, 3, 16, 0, 15, 1] (by omega) <;> decide +kernel
theorem ex17_2_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,14) (0,13) := by
 apply fromCertificate 2 17 5 0 [[27, 6, 26, 7, 25, 8, 32, 1, 29, 4, 30, 3, 33, 0, 34, 2, 31], [28, 12, 21, 11, 22, 10, 23, 9, 24, 16, 17, 15, 18, 14, 19, 13, 20]] [5, 11, 6, 10, 7, 9, 8, 15, 2, 14, 0, 16, 1, 12, 4, 13, 3] (by omega) <;> decide +kernel
theorem ex17_2_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,13) (0,14) := by
 apply fromCertificate 2 17 10 0 [[28, 5, 27, 6, 26, 7, 31, 2, 30, 3, 29, 4, 34, 0, 33, 1, 32], [23, 9, 24, 8, 25, 13, 20, 12, 21, 11, 22, 16, 17, 15, 18, 14, 19]] [10, 6, 9, 7, 8, 3, 13, 4, 12, 5, 11, 0, 16, 1, 15, 2, 14] (by omega) <;> decide +kernel
theorem ex17_3_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,13) (0,12) := by
 apply fromCertificate 2 17 6 0 [[26, 7, 25, 8, 30, 3, 29, 4, 28, 5, 33, 1, 34, 0, 31, 2, 32], [27, 11, 22, 10, 23, 9, 24, 14, 18, 15, 17, 16, 21, 12, 20, 13, 19]] [6, 10, 7, 9, 8, 13, 3, 12, 4, 11, 5, 16, 0, 15, 1, 14, 2] (by omega) <;> decide +kernel
theorem ex17_3_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,12) (0,13) := by
 apply fromCertificate 2 17 7 0 [[25, 8, 28, 5, 27, 6, 30, 3, 29, 4, 32, 0, 34, 1, 31, 2, 33], [26, 10, 23, 9, 24, 12, 21, 11, 22, 14, 19, 13, 20, 16, 17, 15, 18]] [7, 9, 8, 11, 4, 12, 6, 10, 5, 14, 2, 13, 3, 16, 0, 15, 1] (by omega) <;> decide +kernel
theorem ex17_4_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,12) (0,11) := by
 apply fromCertificate 2 17 6 0 [[26, 7, 25, 8, 30, 3, 29, 4, 28, 5, 33, 0, 34, 2, 31, 1, 32], [27, 11, 22, 10, 23, 9, 24, 14, 18, 15, 17, 16, 21, 12, 20, 13, 19]] [6, 10, 7, 9, 8, 13, 3, 12, 4, 11, 5, 16, 0, 15, 1, 14, 2] (by omega) <;> decide +kernel
theorem ex17_4_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,11) (0,12) := by
 apply fromCertificate 2 17 9 0 [[23, 10, 30, 3, 29, 4, 28, 5, 27, 6, 34, 0, 33, 1, 32, 2, 31], [24, 8, 25, 7, 26, 14, 19, 15, 18, 16, 17, 11, 22, 12, 21, 13, 20]] [9, 7, 8, 5, 12, 4, 10, 6, 11, 2, 14, 3, 13, 0, 16, 1, 15] (by omega) <;> decide +kernel
theorem ex17_5_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,11) (0,10) := by
 apply fromCertificate 2 17 6 0 [[26, 7, 25, 8, 24, 9, 33, 2, 31, 1, 34, 0, 32, 4, 29, 3, 30], [27, 5, 28, 14, 19, 15, 18, 16, 17, 11, 22, 10, 23, 13, 20, 12, 21]] [6, 10, 7, 9, 8, 13, 3, 12, 4, 11, 5, 16, 0, 15, 1, 14, 2] (by omega) <;> decide +kernel
theorem ex17_5_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,10) (0,11) := by
 apply fromCertificate 2 17 9 0 [[27, 6, 26, 7, 29, 5, 28, 3, 32, 0, 34, 1, 31, 4, 30, 2, 33], [24, 8, 25, 11, 22, 10, 23, 13, 20, 12, 21, 15, 17, 16, 19, 14, 18]] [9, 7, 8, 5, 12, 4, 10, 6, 11, 2, 14, 3, 13, 0, 16, 1, 15] (by omega) <;> decide +kernel
theorem ex17_6_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,10) (0,9) := by
 apply fromCertificate 2 17 11 0 [[29, 4, 28, 5, 27, 6, 26, 7, 33, 0, 34, 2, 30, 3, 32, 1, 31], [22, 10, 23, 9, 24, 8, 25, 15, 18, 16, 17, 13, 21, 12, 19, 14, 20]] [11, 5, 10, 6, 9, 7, 8, 1, 14, 2, 16, 0, 15, 4, 12, 3, 13] (by omega) <;> decide +kernel
theorem ex17_6_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,9) (0,10) := by
 apply fromCertificate 2 17 4 0 [[28, 5, 27, 6, 26, 7, 25, 8, 34, 0, 33, 1, 32, 2, 31, 3, 30], [29, 13, 20, 14, 19, 15, 18, 16, 17, 9, 24, 10, 23, 11, 22, 12, 21]] [4, 12, 3, 13, 2, 14, 1, 15, 0, 16, 9, 7, 8, 5, 11, 6, 10] (by omega) <;> decide +kernel
theorem ex17_7_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,9) (0,8) := by
 apply fromCertificate 2 17 13 0 [[20, 12, 21, 11, 33, 2, 31, 1, 34, 0, 32, 4, 28, 5, 30, 3, 29], [19, 14, 18, 15, 17, 16, 27, 6, 26, 7, 25, 8, 24, 9, 23, 10, 22]] [13, 3, 12, 4, 15, 0, 16, 2, 14, 1, 8, 7, 9, 6, 10, 5, 11] (by omega) <;> decide +kernel
theorem ex17_7_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,8) (0,9) := by
 apply fromCertificate 2 17 8 0 [[24, 9, 23, 10, 32, 2, 31, 0, 34, 1, 33, 5, 28, 4, 29, 3, 30], [25, 7, 26, 6, 27, 15, 18, 16, 17, 13, 20, 14, 19, 11, 22, 12, 21]] [8, 9, 7, 10, 6, 11, 5, 12, 4, 13, 3, 14, 2, 15, 1, 16, 0] (by omega) <;> decide +kernel
theorem ex17_8_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,8) (0,7) := by
 apply fromCertificate 2 17 6 0 [[26, 7, 25, 8, 24, 9, 33, 0, 34, 2, 31, 1, 32, 4, 29, 3, 30], [27, 5, 28, 14, 19, 15, 18, 16, 17, 11, 22, 10, 23, 13, 20, 12, 21]] [6, 10, 7, 9, 8, 13, 3, 12, 4, 11, 5, 16, 0, 15, 1, 14, 2] (by omega) <;> decide +kernel
theorem ex17_8_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,7) (0,8) := by
 apply fromCertificate 2 17 7 0 [[25, 8, 24, 9, 23, 10, 34, 0, 33, 1, 32, 2, 31, 3, 30, 4, 29], [26, 6, 27, 5, 28, 16, 17, 15, 18, 14, 19, 13, 20, 12, 21, 11, 22]] [7, 9, 8, 11, 4, 12, 6, 10, 5, 14, 2, 13, 3, 16, 0, 15, 1] (by omega) <;> decide +kernel
theorem ex17_9_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,7) (0,6) := by
 apply fromCertificate 2 17 14 0 [[20, 13, 33, 2, 31, 1, 34, 0, 32, 4, 29, 3, 30, 6, 27, 5, 28], [19, 15, 18, 16, 17, 9, 24, 8, 25, 7, 26, 12, 21, 11, 22, 10, 23]] [14, 2, 15, 1, 16, 0, 11, 5, 12, 4, 13, 3, 8, 7, 9, 6, 10] (by omega) <;> decide +kernel
theorem ex17_9_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,6) (0,7) := by
 apply fromCertificate 2 17 13 0 [[21, 12, 32, 2, 31, 0, 34, 1, 33, 5, 28, 6, 27, 3, 30, 4, 29], [20, 14, 19, 15, 18, 16, 17, 7, 26, 8, 25, 9, 24, 10, 23, 11, 22]] [13, 3, 12, 4, 15, 0, 16, 2, 14, 1, 8, 7, 9, 6, 10, 5, 11] (by omega) <;> decide +kernel
theorem ex17_10_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,6) (0,5) := by
 apply fromCertificate 2 17 13 0 [[20, 12, 21, 11, 33, 0, 34, 2, 31, 1, 32, 4, 28, 5, 30, 3, 29], [19, 14, 18, 15, 17, 16, 27, 6, 26, 7, 25, 8, 24, 9, 23, 10, 22]] [13, 3, 12, 4, 15, 0, 16, 2, 14, 1, 8, 7, 9, 6, 10, 5, 11] (by omega) <;> decide +kernel
theorem ex17_10_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,5) (0,6) := by
 apply fromCertificate 2 17 14 0 [[20, 13, 21, 12, 34, 0, 33, 1, 32, 2, 31, 3, 30, 4, 29, 5, 28], [19, 15, 18, 16, 17, 7, 26, 6, 27, 9, 24, 8, 25, 11, 22, 10, 23]] [14, 2, 15, 1, 16, 0, 11, 5, 12, 4, 13, 3, 8, 7, 9, 6, 10] (by omega) <;> decide +kernel
theorem ex17_11_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,5) (0,4) := by
 apply fromCertificate 2 17 15 0 [[33, 2, 31, 1, 34, 0, 32, 4, 29, 3, 30, 6, 26, 7, 28, 5, 27], [18, 16, 17, 13, 20, 14, 19, 11, 22, 12, 21, 9, 25, 8, 23, 10, 24]] [15, 1, 16, 0, 13, 3, 14, 2, 11, 6, 10, 4, 12, 5, 8, 7, 9] (by omega) <;> decide +kernel
theorem ex17_11_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,4) (0,5) := by
 apply fromCertificate 2 17 14 0 [[32, 2, 31, 0, 34, 1, 33, 5, 27, 6, 26, 7, 30, 3, 29, 4, 28], [19, 15, 18, 16, 17, 11, 22, 12, 21, 13, 20, 8, 25, 9, 24, 10, 23]] [14, 2, 15, 1, 16, 0, 11, 5, 12, 4, 13, 3, 8, 7, 9, 6, 10] (by omega) <;> decide +kernel
theorem ex17_12_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,4) (0,3) := by
 apply fromCertificate 2 17 14 0 [[20, 13, 33, 0, 34, 2, 31, 1, 32, 4, 29, 3, 30, 6, 27, 5, 28], [19, 15, 18, 16, 17, 9, 24, 8, 25, 7, 26, 12, 21, 11, 22, 10, 23]] [14, 2, 15, 1, 16, 0, 11, 5, 12, 4, 13, 3, 8, 7, 9, 6, 10] (by omega) <;> decide +kernel
theorem ex17_12_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,3) (0,4) := by
 apply fromCertificate 2 17 15 0 [[19, 14, 34, 0, 33, 1, 32, 2, 31, 3, 30, 4, 29, 5, 28, 6, 27], [18, 16, 17, 11, 22, 12, 21, 13, 20, 8, 25, 7, 26, 10, 23, 9, 24]] [15, 1, 16, 0, 13, 3, 14, 2, 11, 6, 10, 4, 12, 5, 8, 7, 9] (by omega) <;> decide +kernel
theorem ex17_13_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,3) (0,2) := by
 apply fromCertificate 2 17 13 0 [[31, 1, 34, 0, 32, 3, 30, 2, 33, 7, 26, 6, 27, 5, 28, 4, 29], [20, 14, 19, 15, 18, 16, 17, 9, 24, 8, 25, 11, 21, 12, 23, 10, 22]] [13, 3, 12, 4, 15, 0, 16, 2, 14, 1, 8, 7, 9, 6, 10, 5, 11] (by omega) <;> decide +kernel
theorem ex17_13_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,2) (0,3) := by
 apply fromCertificate 2 17 2 0 [[31, 0, 34, 1, 33, 5, 28, 4, 29, 3, 30, 8, 25, 7, 26, 6, 27], [32, 16, 17, 15, 18, 14, 19, 13, 20, 12, 21, 11, 22, 10, 23, 9, 24]] [2, 14, 1, 15, 0, 16, 5, 11, 4, 12, 3, 13, 8, 9, 7, 10, 6] (by omega) <;> decide +kernel
theorem ex17_14_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,2) (0,1) := by
 apply fromCertificate 2 17 15 0 [[33, 0, 34, 2, 31, 1, 32, 4, 29, 3, 30, 6, 26, 7, 28, 5, 27], [18, 16, 17, 13, 20, 14, 19, 11, 22, 12, 21, 9, 25, 8, 23, 10, 24]] [15, 1, 16, 0, 13, 3, 14, 2, 11, 6, 10, 4, 12, 5, 8, 7, 9] (by omega) <;> decide +kernel
theorem ex17_14_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,1) (0,2) := by
 apply fromCertificate 2 17 16 0 [[34, 0, 33, 1, 32, 2, 31, 3, 30, 4, 29, 5, 28, 6, 27, 7, 26], [17, 15, 18, 14, 19, 13, 20, 12, 21, 11, 22, 10, 23, 9, 24, 8, 25]] [16, 0, 15, 1, 14, 2, 13, 3, 12, 4, 11, 5, 10, 6, 9, 7, 8] (by omega) <;> decide +kernel
theorem ex17_15_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,1) (0,0) := by
 apply fromCertificate 2 17 1 0 [[34, 0, 32, 3, 30, 2, 33, 7, 26, 8, 25, 5, 29, 4, 27, 6, 28], [31, 15, 18, 16, 17, 13, 20, 14, 19, 11, 22, 12, 21, 9, 24, 10, 23]] [1, 15, 0, 16, 3, 13, 2, 14, 5, 10, 6, 12, 4, 11, 8, 9, 7] (by omega) <;> decide +kernel
theorem ex17_15_1 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,0) (0,1) := by
 apply fromCertificate 1 9 0 0 [[17, 1, 16, 2, 15, 3, 14, 4, 13, 5, 12, 6, 11, 7, 10, 8, 9]] [8, 9, 7, 10, 6, 11, 5, 12, 4, 13, 3, 14, 2, 15, 1, 16, 0] (by omega) <;> decide +kernel
theorem ex17_16_0 (k : Nat) (hk : 3≤k) : Realizes k 17 (0,0) (1,0) := by
 apply fromCertificate 2 17 0 0 [[34, 2, 30, 16, 17, 15, 18, 14, 19, 13, 20, 12, 21, 11, 22, 10, 23], [33, 3, 32, 1, 27, 4, 31, 6, 26, 5, 29, 7, 25, 8, 24, 9, 28]] [0, 16, 1, 15, 2, 14, 3, 13, 4, 12, 5, 11, 6, 10, 7, 9, 8] (by omega) <;> decide +kernel
theorem length_17 (k : Nat) (hk : 3≤k) : Goal k 17 := by
 apply reduce hk
 refine ⟨ex17_16_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex17_15_1 k hk,ex17_15_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex17_14_1 k hk,ex17_14_0 k hk⟩
 by_cases h : j=2
 · subst j; exact ⟨ex17_13_1 k hk,ex17_13_0 k hk⟩
 by_cases h : j=3
 · subst j; exact ⟨ex17_12_1 k hk,ex17_12_0 k hk⟩
 by_cases h : j=4
 · subst j; exact ⟨ex17_11_1 k hk,ex17_11_0 k hk⟩
 by_cases h : j=5
 · subst j; exact ⟨ex17_10_1 k hk,ex17_10_0 k hk⟩
 by_cases h : j=6
 · subst j; exact ⟨ex17_9_1 k hk,ex17_9_0 k hk⟩
 by_cases h : j=7
 · subst j; exact ⟨ex17_8_1 k hk,ex17_8_0 k hk⟩
 by_cases h : j=8
 · subst j; exact ⟨ex17_7_1 k hk,ex17_7_0 k hk⟩
 by_cases h : j=9
 · subst j; exact ⟨ex17_6_1 k hk,ex17_6_0 k hk⟩
 by_cases h : j=10
 · subst j; exact ⟨ex17_5_1 k hk,ex17_5_0 k hk⟩
 by_cases h : j=11
 · subst j; exact ⟨ex17_4_1 k hk,ex17_4_0 k hk⟩
 by_cases h : j=12
 · subst j; exact ⟨ex17_3_1 k hk,ex17_3_0 k hk⟩
 by_cases h : j=13
 · subst j; exact ⟨ex17_2_1 k hk,ex17_2_0 k hk⟩
 by_cases h : j=14
 · subst j; exact ⟨ex17_1_1 k hk,ex17_1_0 k hk⟩
 by_cases h : j=15
 · subst j; exact ⟨ex17_0_1 k hk,ex17_0_0 k hk⟩
 omega
#print axioms length_17
end Spider

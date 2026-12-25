import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex15_0_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,14) (0,13) := by
 apply fromCertificate 2 15 7 0 [[23, 6, 24, 5, 25, 4, 26, 3, 27, 2, 28, 1, 29, 0, 30], [22, 8, 21, 9, 20, 10, 19, 11, 18, 12, 17, 13, 16, 14, 15]] [7, 8, 6, 9, 5, 10, 4, 11, 3, 12, 2, 13, 1, 14, 0] (by omega) <;> decide +kernel
theorem ex15_0_1 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,13) (0,14) := by
 apply fromCertificate 2 15 8 0 [[24, 5, 23, 6, 26, 3, 25, 4, 28, 1, 27, 2, 30, 0, 29], [21, 7, 22, 10, 19, 9, 20, 12, 17, 11, 18, 14, 15, 13, 16]] [8, 6, 7, 4, 10, 5, 9, 2, 12, 3, 11, 0, 14, 1, 13] (by omega) <;> decide +kernel
theorem ex15_1_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,13) (0,12) := by
 apply fromCertificate 2 15 7 0 [[21, 8, 26, 3, 25, 4, 24, 5, 29, 2, 27, 1, 30, 0, 28], [22, 6, 23, 11, 18, 10, 19, 9, 20, 14, 15, 13, 16, 12, 17]] [7, 8, 6, 9, 5, 10, 4, 11, 3, 12, 2, 13, 1, 14, 0] (by omega) <;> decide +kernel
theorem ex15_1_1 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,12) (0,13) := by
 apply fromCertificate 2 15 8 0 [[24, 5, 23, 6, 26, 3, 25, 4, 28, 2, 27, 0, 30, 1, 29], [21, 7, 22, 10, 19, 9, 20, 12, 17, 11, 18, 14, 15, 13, 16]] [8, 6, 7, 4, 10, 5, 9, 2, 12, 3, 11, 0, 14, 1, 13] (by omega) <;> decide +kernel
theorem ex15_2_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,12) (0,11) := by
 apply fromCertificate 2 15 6 0 [[22, 7, 21, 8, 28, 1, 25, 4, 26, 3, 29, 0, 30, 2, 27], [23, 5, 24, 12, 17, 13, 16, 14, 15, 9, 20, 10, 19, 11, 18]] [6, 8, 7, 10, 4, 9, 5, 12, 2, 11, 3, 14, 0, 13, 1] (by omega) <;> decide +kernel
theorem ex15_2_1 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,11) (0,12) := by
 apply fromCertificate 2 15 5 0 [[23, 6, 22, 7, 27, 2, 26, 3, 25, 4, 30, 0, 29, 1, 28], [24, 10, 19, 9, 20, 8, 21, 13, 16, 14, 15, 11, 18, 12, 17]] [5, 9, 6, 8, 7, 12, 1, 13, 0, 14, 4, 10, 3, 11, 2] (by omega) <;> decide +kernel
theorem ex15_3_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,11) (0,10) := by
 apply fromCertificate 2 15 7 0 [[21, 8, 26, 3, 25, 4, 24, 5, 29, 1, 30, 0, 27, 2, 28], [22, 6, 23, 11, 18, 10, 19, 9, 20, 14, 15, 13, 16, 12, 17]] [7, 8, 6, 9, 5, 10, 4, 11, 3, 12, 2, 13, 1, 14, 0] (by omega) <;> decide +kernel
theorem ex15_3_1 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,10) (0,11) := by
 apply fromCertificate 2 15 8 0 [[24, 5, 23, 6, 26, 3, 25, 4, 28, 0, 30, 1, 27, 2, 29], [21, 7, 22, 10, 19, 9, 20, 12, 17, 11, 18, 14, 15, 13, 16]] [8, 6, 7, 4, 10, 5, 9, 2, 12, 3, 11, 0, 14, 1, 13] (by omega) <;> decide +kernel
theorem ex15_4_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,10) (0,9) := by
 apply fromCertificate 2 15 7 0 [[21, 8, 26, 3, 25, 4, 24, 5, 29, 0, 30, 2, 27, 1, 28], [22, 6, 23, 11, 18, 10, 19, 9, 20, 14, 15, 13, 16, 12, 17]] [7, 8, 6, 9, 5, 10, 4, 11, 3, 12, 2, 13, 1, 14, 0] (by omega) <;> decide +kernel
theorem ex15_4_1 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,9) (0,10) := by
 apply fromCertificate 2 15 10 0 [[26, 3, 25, 4, 24, 5, 23, 6, 30, 0, 29, 1, 28, 2, 27], [19, 9, 20, 8, 21, 7, 22, 14, 15, 13, 16, 12, 17, 11, 18]] [10, 4, 9, 5, 8, 6, 7, 0, 14, 1, 13, 2, 12, 3, 11] (by omega) <;> decide +kernel
theorem ex15_5_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,9) (0,8) := by
 apply fromCertificate 2 15 7 0 [[21, 8, 20, 9, 29, 2, 27, 1, 30, 0, 28, 4, 25, 3, 26], [22, 6, 23, 5, 24, 14, 15, 13, 16, 12, 17, 11, 18, 10, 19]] [7, 8, 6, 9, 5, 10, 4, 11, 3, 12, 2, 13, 1, 14, 0] (by omega) <;> decide +kernel
theorem ex15_5_1 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,8) (0,9) := by
 apply fromCertificate 2 15 6 0 [[22, 7, 25, 5, 24, 3, 28, 0, 30, 1, 27, 4, 26, 2, 29], [23, 9, 20, 8, 21, 11, 18, 10, 19, 13, 15, 14, 17, 12, 16]] [6, 8, 7, 10, 4, 9, 5, 12, 2, 11, 3, 14, 0, 13, 1] (by omega) <;> decide +kernel
theorem ex15_6_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,8) (0,7) := by
 apply fromCertificate 2 15 4 0 [[24, 5, 23, 6, 22, 7, 29, 0, 30, 2, 26, 3, 28, 1, 27], [25, 11, 17, 12, 16, 13, 15, 14, 21, 8, 20, 9, 19, 10, 18]] [4, 10, 5, 9, 6, 8, 7, 14, 0, 13, 1, 12, 2, 11, 3] (by omega) <;> decide +kernel
theorem ex15_6_1 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,7) (0,8) := by
 apply fromCertificate 2 15 5 0 [[23, 6, 22, 7, 21, 8, 30, 0, 29, 1, 28, 2, 27, 3, 26], [24, 4, 25, 13, 16, 14, 15, 11, 18, 12, 17, 9, 20, 10, 19]] [5, 9, 6, 8, 7, 12, 1, 13, 0, 14, 4, 10, 3, 11, 2] (by omega) <;> decide +kernel
theorem ex15_7_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,7) (0,6) := by
 apply fromCertificate 2 15 12 0 [[18, 11, 29, 2, 27, 1, 30, 0, 28, 4, 24, 5, 26, 3, 25], [17, 13, 16, 14, 15, 7, 22, 6, 23, 9, 19, 10, 21, 8, 20]] [12, 3, 11, 4, 10, 0, 14, 1, 13, 2, 7, 6, 8, 5, 9] (by omega) <;> decide +kernel
theorem ex15_7_1 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,6) (0,7) := by
 apply fromCertificate 2 15 11 0 [[18, 10, 28, 2, 27, 0, 30, 1, 29, 5, 24, 4, 25, 3, 26], [17, 12, 16, 13, 15, 14, 23, 6, 22, 7, 21, 8, 20, 9, 19]] [11, 3, 12, 2, 13, 1, 14, 0, 7, 6, 8, 5, 9, 4, 10] (by omega) <;> decide +kernel
theorem ex15_8_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,6) (0,5) := by
 apply fromCertificate 2 15 7 0 [[21, 8, 20, 9, 29, 0, 30, 2, 27, 1, 28, 4, 25, 3, 26], [22, 6, 23, 5, 24, 14, 15, 13, 16, 12, 17, 11, 18, 10, 19]] [7, 8, 6, 9, 5, 10, 4, 11, 3, 12, 2, 13, 1, 14, 0] (by omega) <;> decide +kernel
theorem ex15_8_1 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,5) (0,6) := by
 apply fromCertificate 2 15 12 0 [[18, 11, 19, 10, 30, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25], [17, 13, 16, 14, 15, 5, 24, 6, 23, 7, 22, 8, 21, 9, 20]] [12, 3, 11, 4, 10, 0, 14, 1, 13, 2, 7, 6, 8, 5, 9] (by omega) <;> decide +kernel
theorem ex15_9_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,5) (0,4) := by
 apply fromCertificate 2 15 13 0 [[29, 2, 27, 1, 30, 0, 28, 4, 25, 3, 26, 6, 23, 5, 24], [16, 14, 15, 11, 18, 12, 17, 9, 20, 10, 19, 7, 22, 8, 21]] [13, 1, 14, 0, 11, 3, 12, 2, 9, 5, 10, 4, 7, 6, 8] (by omega) <;> decide +kernel
theorem ex15_9_1 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,4) (0,5) := by
 apply fromCertificate 2 15 12 0 [[28, 2, 27, 0, 30, 1, 29, 5, 24, 6, 23, 3, 26, 4, 25], [17, 13, 16, 14, 15, 9, 21, 8, 22, 7, 18, 11, 19, 10, 20]] [12, 3, 11, 4, 10, 0, 14, 1, 13, 2, 7, 6, 8, 5, 9] (by omega) <;> decide +kernel
theorem ex15_10_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,4) (0,3) := by
 apply fromCertificate 2 15 12 0 [[18, 11, 29, 0, 30, 2, 27, 1, 28, 4, 24, 5, 26, 3, 25], [17, 13, 16, 14, 15, 7, 22, 6, 23, 9, 19, 10, 21, 8, 20]] [12, 3, 11, 4, 10, 0, 14, 1, 13, 2, 7, 6, 8, 5, 9] (by omega) <;> decide +kernel
theorem ex15_10_1 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,3) (0,4) := by
 apply fromCertificate 2 15 13 0 [[17, 12, 30, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 24], [16, 14, 15, 9, 20, 10, 19, 11, 18, 6, 23, 7, 22, 8, 21]] [13, 1, 14, 0, 11, 3, 12, 2, 9, 5, 10, 4, 7, 6, 8] (by omega) <;> decide +kernel
theorem ex15_11_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,3) (0,2) := by
 apply fromCertificate 2 15 13 0 [[29, 1, 30, 0, 27, 2, 28, 4, 25, 3, 26, 6, 23, 5, 24], [16, 14, 15, 11, 18, 12, 17, 9, 20, 10, 19, 7, 22, 8, 21]] [13, 1, 14, 0, 11, 3, 12, 2, 9, 5, 10, 4, 7, 6, 8] (by omega) <;> decide +kernel
theorem ex15_11_1 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,2) (0,3) := by
 apply fromCertificate 2 15 2 0 [[27, 0, 30, 1, 29, 5, 23, 6, 22, 7, 26, 3, 25, 4, 24], [28, 14, 15, 13, 16, 12, 17, 11, 18, 10, 19, 9, 20, 8, 21]] [2, 11, 3, 10, 4, 14, 0, 13, 1, 12, 7, 8, 6, 9, 5] (by omega) <;> decide +kernel
theorem ex15_12_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,2) (0,1) := by
 apply fromCertificate 2 15 13 0 [[29, 0, 30, 2, 27, 1, 28, 4, 25, 3, 26, 6, 23, 5, 24], [16, 14, 15, 11, 18, 12, 17, 9, 20, 10, 19, 7, 22, 8, 21]] [13, 1, 14, 0, 11, 3, 12, 2, 9, 5, 10, 4, 7, 6, 8] (by omega) <;> decide +kernel
theorem ex15_12_1 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,1) (0,2) := by
 apply fromCertificate 2 15 14 0 [[30, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 24, 6, 23], [15, 13, 16, 12, 17, 11, 18, 10, 19, 9, 20, 8, 21, 7, 22]] [14, 0, 13, 1, 12, 2, 11, 3, 10, 4, 9, 5, 8, 6, 7] (by omega) <;> decide +kernel
theorem ex15_13_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,1) (0,0) := by
 apply fromCertificate 2 15 1 0 [[30, 0, 28, 3, 26, 2, 29, 7, 22, 6, 23, 5, 24, 4, 25], [27, 13, 16, 14, 15, 11, 18, 12, 17, 9, 21, 8, 19, 10, 20]] [1, 13, 0, 14, 3, 11, 2, 12, 5, 9, 4, 10, 7, 8, 6] (by omega) <;> decide +kernel
theorem ex15_13_1 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,0) (0,1) := by
 apply fromCertificate 1 8 0 0 [[15, 1, 14, 2, 13, 3, 12, 4, 11, 5, 10, 6, 9, 7, 8]] [7, 8, 6, 9, 5, 10, 4, 11, 3, 12, 2, 13, 1, 14, 0] (by omega) <;> decide +kernel
theorem ex15_14_0 (k : Nat) (hk : 3≤k) : Realizes k 15 (0,0) (1,0) := by
 apply fromCertificate 2 15 0 0 [[30, 2, 26, 14, 15, 13, 16, 12, 17, 11, 18, 10, 19, 9, 20], [29, 3, 28, 1, 24, 4, 23, 5, 27, 6, 22, 7, 21, 8, 25]] [0, 14, 1, 13, 2, 12, 3, 11, 4, 10, 5, 9, 6, 8, 7] (by omega) <;> decide +kernel
theorem length_15 (k : Nat) (hk : 3≤k) : Goal k 15 := by
 apply reduce hk
 refine ⟨ex15_14_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex15_13_1 k hk,ex15_13_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex15_12_1 k hk,ex15_12_0 k hk⟩
 by_cases h : j=2
 · subst j; exact ⟨ex15_11_1 k hk,ex15_11_0 k hk⟩
 by_cases h : j=3
 · subst j; exact ⟨ex15_10_1 k hk,ex15_10_0 k hk⟩
 by_cases h : j=4
 · subst j; exact ⟨ex15_9_1 k hk,ex15_9_0 k hk⟩
 by_cases h : j=5
 · subst j; exact ⟨ex15_8_1 k hk,ex15_8_0 k hk⟩
 by_cases h : j=6
 · subst j; exact ⟨ex15_7_1 k hk,ex15_7_0 k hk⟩
 by_cases h : j=7
 · subst j; exact ⟨ex15_6_1 k hk,ex15_6_0 k hk⟩
 by_cases h : j=8
 · subst j; exact ⟨ex15_5_1 k hk,ex15_5_0 k hk⟩
 by_cases h : j=9
 · subst j; exact ⟨ex15_4_1 k hk,ex15_4_0 k hk⟩
 by_cases h : j=10
 · subst j; exact ⟨ex15_3_1 k hk,ex15_3_0 k hk⟩
 by_cases h : j=11
 · subst j; exact ⟨ex15_2_1 k hk,ex15_2_0 k hk⟩
 by_cases h : j=12
 · subst j; exact ⟨ex15_1_1 k hk,ex15_1_0 k hk⟩
 by_cases h : j=13
 · subst j; exact ⟨ex15_0_1 k hk,ex15_0_0 k hk⟩
 omega
#print axioms length_15
end Spider

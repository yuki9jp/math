import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex14_0_0 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,13) (0,12) := by
 apply fromCertificate 2 15 7 0 [[22, 6, 23, 5, 24, 4, 25, 3, 26, 2, 27, 1, 28, 0], [21, 8, 20, 9, 19, 10, 18, 11, 17, 12, 16, 13, 15, 14]] [6, 7, 5, 8, 4, 9, 3, 10, 2, 11, 1, 12, 0, 13] (by omega) <;> decide +kernel
theorem ex14_0_1 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,12) (0,13) := by
 apply fromCertificate 2 15 6 0 [[23, 7, 22, 4, 25, 5, 24, 2, 27, 3, 26, 0, 28, 1], [20, 9, 21, 8, 18, 11, 19, 10, 16, 14, 15, 12, 17, 13]] [5, 8, 6, 7, 3, 10, 4, 9, 1, 13, 0, 11, 2, 12] (by omega) <;> decide +kernel
theorem ex14_1_0 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,12) (0,11) := by
 apply fromCertificate 2 15 9 0 [[20, 4, 25, 5, 24, 6, 23, 1, 26, 3, 27, 0, 28, 2], [21, 8, 22, 7, 17, 13, 16, 14, 15, 10, 19, 11, 18, 12]] [8, 5, 7, 6, 10, 3, 9, 4, 12, 0, 13, 2, 11, 1] (by omega) <;> decide +kernel
theorem ex14_1_1 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,11) (0,12) := by
 apply fromCertificate 2 15 6 0 [[23, 7, 22, 4, 25, 5, 24, 2, 26, 3, 28, 0, 27, 1], [20, 9, 21, 8, 18, 11, 19, 10, 16, 14, 15, 12, 17, 13]] [5, 8, 6, 7, 3, 10, 4, 9, 1, 13, 0, 11, 2, 12] (by omega) <;> decide +kernel
theorem ex14_2_0 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,11) (0,10) := by
 apply fromCertificate 2 15 8 0 [[21, 9, 20, 2, 27, 5, 24, 4, 25, 1, 28, 0, 26, 3], [22, 7, 23, 6, 16, 13, 15, 14, 18, 10, 19, 12, 17, 11]] [7, 6, 8, 5, 9, 4, 10, 3, 11, 2, 12, 1, 13, 0] (by omega) <;> decide +kernel
theorem ex14_2_1 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,10) (0,11) := by
 apply fromCertificate 2 15 7 0 [[22, 8, 21, 3, 26, 4, 25, 5, 24, 0, 28, 1, 27, 2], [23, 6, 18, 11, 19, 10, 20, 9, 15, 14, 16, 13, 17, 12]] [6, 7, 5, 8, 4, 9, 3, 10, 2, 11, 1, 12, 0, 13] (by omega) <;> decide +kernel
theorem ex14_3_0 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,10) (0,9) := by
 apply fromCertificate 2 15 9 0 [[20, 4, 25, 5, 24, 6, 23, 1, 27, 0, 28, 3, 26, 2], [21, 8, 22, 7, 17, 13, 16, 14, 15, 10, 19, 11, 18, 12]] [8, 5, 7, 6, 10, 3, 9, 4, 12, 0, 13, 2, 11, 1] (by omega) <;> decide +kernel
theorem ex14_3_1 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,9) (0,10) := by
 apply fromCertificate 2 15 6 0 [[23, 7, 22, 4, 25, 5, 24, 2, 28, 0, 27, 3, 26, 1], [20, 9, 21, 8, 18, 11, 19, 10, 16, 14, 15, 12, 17, 13]] [5, 8, 6, 7, 3, 10, 4, 9, 1, 13, 0, 11, 2, 12] (by omega) <;> decide +kernel
theorem ex14_4_0 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,9) (0,8) := by
 apply fromCertificate 2 15 9 0 [[20, 4, 25, 5, 24, 6, 23, 1, 28, 0, 26, 3, 27, 2], [21, 8, 22, 7, 17, 13, 16, 14, 15, 10, 19, 11, 18, 12]] [8, 5, 7, 6, 10, 3, 9, 4, 12, 0, 13, 2, 11, 1] (by omega) <;> decide +kernel
theorem ex14_4_1 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,8) (0,9) := by
 apply fromCertificate 2 15 4 0 [[25, 5, 24, 6, 23, 7, 22, 0, 28, 1, 27, 2, 26, 3], [18, 12, 17, 13, 16, 14, 15, 8, 21, 9, 20, 10, 19, 11]] [3, 9, 4, 8, 5, 7, 6, 13, 0, 12, 1, 11, 2, 10] (by omega) <;> decide +kernel
theorem ex14_5_0 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,8) (0,7) := by
 apply fromCertificate 2 15 12 0 [[18, 11, 19, 1, 26, 3, 27, 0, 28, 2, 24, 5, 25, 4], [17, 13, 16, 14, 15, 6, 23, 7, 22, 8, 21, 9, 20, 10]] [11, 2, 12, 1, 13, 0, 8, 5, 7, 6, 10, 3, 9, 4] (by omega) <;> decide +kernel
theorem ex14_5_1 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,7) (0,8) := by
 apply fromCertificate 2 15 8 0 [[21, 5, 23, 6, 25, 2, 28, 0, 27, 3, 24, 4, 26, 1], [22, 7, 19, 10, 20, 9, 17, 12, 18, 11, 15, 14, 16, 13]] [7, 6, 8, 5, 9, 4, 10, 3, 11, 2, 12, 1, 13, 0] (by omega) <;> decide +kernel
theorem ex14_6_0 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,7) (0,6) := by
 apply fromCertificate 2 15 6 0 [[23, 7, 22, 8, 21, 1, 28, 0, 26, 4, 25, 2, 27, 3], [24, 5, 17, 12, 16, 13, 15, 14, 20, 9, 19, 10, 18, 11]] [5, 8, 6, 7, 3, 10, 4, 9, 1, 13, 0, 11, 2, 12] (by omega) <;> decide +kernel
theorem ex14_6_1 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,6) (0,7) := by
 apply fromCertificate 2 15 7 0 [[22, 8, 21, 9, 20, 0, 28, 1, 27, 2, 26, 3, 25, 4], [23, 6, 24, 5, 15, 14, 16, 13, 17, 12, 18, 11, 19, 10]] [6, 7, 5, 8, 4, 9, 3, 10, 2, 11, 1, 12, 0, 13] (by omega) <;> decide +kernel
theorem ex14_7_0 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,6) (0,5) := by
 apply fromCertificate 2 15 12 0 [[17, 1, 26, 3, 27, 0, 28, 2, 24, 6, 23, 4, 25, 5], [16, 13, 15, 14, 20, 8, 21, 7, 22, 11, 18, 10, 19, 9]] [11, 2, 12, 1, 13, 0, 8, 5, 7, 6, 10, 3, 9, 4] (by omega) <;> decide +kernel
theorem ex14_7_1 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,5) (0,6) := by
 apply fromCertificate 2 15 11 0 [[18, 2, 26, 3, 28, 0, 27, 1, 23, 6, 24, 5, 25, 4], [17, 12, 16, 13, 15, 14, 22, 7, 21, 8, 20, 9, 19, 10]] [10, 4, 9, 5, 8, 6, 7, 0, 13, 1, 12, 2, 11, 3] (by omega) <;> decide +kernel
theorem ex14_8_0 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,5) (0,4) := by
 apply fromCertificate 2 15 12 0 [[18, 11, 19, 1, 28, 0, 26, 3, 27, 2, 24, 5, 25, 4], [17, 13, 16, 14, 15, 6, 23, 7, 22, 8, 21, 9, 20, 10]] [11, 2, 12, 1, 13, 0, 8, 5, 7, 6, 10, 3, 9, 4] (by omega) <;> decide +kernel
theorem ex14_8_1 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,4) (0,5) := by
 apply fromCertificate 2 15 12 0 [[17, 11, 18, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5], [16, 13, 15, 14, 22, 7, 23, 6, 20, 10, 19, 8, 21, 9]] [11, 2, 12, 1, 13, 0, 8, 5, 7, 6, 10, 3, 9, 4] (by omega) <;> decide +kernel
theorem ex14_9_0 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,4) (0,3) := by
 apply fromCertificate 2 15 1 0 [[26, 3, 27, 0, 28, 2, 24, 5, 25, 4, 22, 7, 23, 6], [15, 14, 16, 13, 17, 12, 18, 11, 19, 10, 20, 9, 21, 8]] [0, 13, 1, 12, 2, 11, 3, 10, 4, 9, 5, 8, 6, 7] (by omega) <;> decide +kernel
theorem ex14_9_1 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,3) (0,4) := by
 apply fromCertificate 2 15 2 0 [[26, 3, 28, 0, 27, 1, 23, 6, 22, 7, 25, 4, 24, 5], [16, 13, 15, 14, 18, 11, 17, 12, 20, 8, 21, 10, 19, 9]] [1, 12, 0, 13, 3, 10, 2, 11, 5, 7, 6, 9, 4, 8] (by omega) <;> decide +kernel
theorem ex14_10_0 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,3) (0,2) := by
 apply fromCertificate 2 15 12 0 [[17, 1, 28, 0, 26, 3, 27, 2, 24, 6, 23, 4, 25, 5], [16, 13, 15, 14, 20, 8, 21, 7, 22, 11, 18, 10, 19, 9]] [11, 2, 12, 1, 13, 0, 8, 5, 7, 6, 10, 3, 9, 4] (by omega) <;> decide +kernel
theorem ex14_10_1 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,2) (0,3) := by
 apply fromCertificate 2 15 13 0 [[16, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 23, 6], [15, 14, 18, 11, 17, 12, 20, 9, 19, 10, 22, 7, 21, 8]] [12, 1, 13, 0, 10, 3, 11, 2, 8, 6, 7, 4, 9, 5] (by omega) <;> decide +kernel
theorem ex14_11_0 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,2) (0,1) := by
 apply fromCertificate 2 15 1 0 [[27, 0, 28, 3, 26, 2, 24, 5, 25, 4, 22, 7, 23, 6], [15, 14, 16, 13, 17, 12, 18, 11, 19, 10, 20, 9, 21, 8]] [0, 13, 1, 12, 2, 11, 3, 10, 4, 9, 5, 8, 6, 7] (by omega) <;> decide +kernel
theorem ex14_11_1 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,1) (0,2) := by
 apply fromCertificate 2 15 2 0 [[28, 0, 27, 3, 26, 1, 23, 6, 22, 7, 25, 4, 24, 5], [16, 13, 15, 14, 18, 11, 17, 12, 20, 8, 21, 10, 19, 9]] [1, 12, 0, 13, 3, 10, 2, 11, 5, 7, 6, 9, 4, 8] (by omega) <;> decide +kernel
theorem ex14_12_0 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,1) (0,0) := by
 apply fromCertificate 2 15 1 0 [[28, 0, 26, 3, 27, 2, 24, 5, 25, 4, 22, 7, 23, 6], [15, 14, 16, 13, 17, 12, 18, 11, 19, 10, 20, 9, 21, 8]] [0, 13, 1, 12, 2, 11, 3, 10, 4, 9, 5, 8, 6, 7] (by omega) <;> decide +kernel
theorem ex14_12_1 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,0) (0,1) := by
 apply fromCertificate 1 8 0 0 [[14, 1, 13, 2, 12, 3, 11, 4, 10, 5, 9, 6, 8, 7]] [6, 7, 5, 8, 4, 9, 3, 10, 2, 11, 1, 12, 0, 13] (by omega) <;> decide +kernel
theorem ex14_13_0 (k : Nat) (hk : 3≤k) : Realizes k 14 (0,0) (1,0) := by
 apply fromCertificate 3 21 0 1 [[42, 28, 12, 29, 14, 27, 19, 22, 20, 21, 17, 24, 18, 23], [41, 15, 26, 16, 25, 13, 31, 10, 30, 11, 33, 8, 32, 9], [40, 1, 39, 2, 38, 3, 37, 4, 36, 5, 35, 6, 34, 7]] [7, 6, 8, 5, 9, 4, 10, 3, 11, 2, 12, 1, 13, 0] (by omega) <;> decide +kernel
theorem length_14 (k : Nat) (hk : 3≤k) : Goal k 14 := by
 apply reduce hk
 refine ⟨ex14_13_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex14_12_1 k hk,ex14_12_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex14_11_1 k hk,ex14_11_0 k hk⟩
 by_cases h : j=2
 · subst j; exact ⟨ex14_10_1 k hk,ex14_10_0 k hk⟩
 by_cases h : j=3
 · subst j; exact ⟨ex14_9_1 k hk,ex14_9_0 k hk⟩
 by_cases h : j=4
 · subst j; exact ⟨ex14_8_1 k hk,ex14_8_0 k hk⟩
 by_cases h : j=5
 · subst j; exact ⟨ex14_7_1 k hk,ex14_7_0 k hk⟩
 by_cases h : j=6
 · subst j; exact ⟨ex14_6_1 k hk,ex14_6_0 k hk⟩
 by_cases h : j=7
 · subst j; exact ⟨ex14_5_1 k hk,ex14_5_0 k hk⟩
 by_cases h : j=8
 · subst j; exact ⟨ex14_4_1 k hk,ex14_4_0 k hk⟩
 by_cases h : j=9
 · subst j; exact ⟨ex14_3_1 k hk,ex14_3_0 k hk⟩
 by_cases h : j=10
 · subst j; exact ⟨ex14_2_1 k hk,ex14_2_0 k hk⟩
 by_cases h : j=11
 · subst j; exact ⟨ex14_1_1 k hk,ex14_1_0 k hk⟩
 by_cases h : j=12
 · subst j; exact ⟨ex14_0_1 k hk,ex14_0_0 k hk⟩
 omega
#print axioms length_14
end Spider

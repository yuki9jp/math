import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex12_0_0 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,11) (0,10) := by
 apply fromCertificate 2 13 6 0 [[19, 5, 20, 4, 21, 3, 22, 2, 23, 1, 24, 0], [18, 7, 17, 8, 16, 9, 15, 10, 14, 11, 13, 12]] [5, 6, 4, 7, 3, 8, 2, 9, 1, 10, 0, 11] (by omega) <;> decide +kernel
theorem ex12_0_1 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,10) (0,11) := by
 apply fromCertificate 2 13 7 0 [[18, 4, 21, 5, 20, 2, 23, 3, 22, 0, 24, 1], [19, 6, 16, 9, 17, 8, 14, 12, 13, 10, 15, 11]] [6, 5, 7, 4, 8, 3, 9, 2, 10, 1, 11, 0] (by omega) <;> decide +kernel
theorem ex12_1_0 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,10) (0,9) := by
 apply fromCertificate 2 13 4 0 [[21, 5, 20, 6, 19, 1, 22, 3, 23, 0, 24, 2], [16, 9, 17, 8, 18, 7, 13, 12, 14, 11, 15, 10]] [3, 8, 4, 7, 5, 6, 0, 11, 1, 10, 2, 9] (by omega) <;> decide +kernel
theorem ex12_1_1 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,9) (0,10) := by
 apply fromCertificate 2 13 7 0 [[18, 4, 21, 5, 20, 2, 22, 3, 24, 0, 23, 1], [19, 6, 16, 9, 17, 8, 14, 12, 13, 10, 15, 11]] [6, 5, 7, 4, 8, 3, 9, 2, 10, 1, 11, 0] (by omega) <;> decide +kernel
theorem ex12_2_0 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,9) (0,8) := by
 apply fromCertificate 2 13 10 0 [[16, 2, 23, 5, 20, 4, 21, 1, 24, 0, 22, 3], [15, 11, 14, 12, 13, 6, 19, 7, 18, 8, 17, 9]] [9, 2, 10, 1, 11, 0, 6, 5, 7, 4, 8, 3] (by omega) <;> decide +kernel
theorem ex12_2_1 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,8) (0,9) := by
 apply fromCertificate 2 13 8 0 [[17, 3, 22, 4, 21, 5, 20, 0, 24, 1, 23, 2], [18, 7, 19, 6, 14, 11, 13, 12, 16, 9, 15, 10]] [7, 4, 6, 5, 9, 2, 8, 3, 11, 0, 10, 1] (by omega) <;> decide +kernel
theorem ex12_3_0 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,8) (0,7) := by
 apply fromCertificate 2 13 4 0 [[21, 5, 20, 6, 19, 1, 23, 0, 24, 3, 22, 2], [16, 9, 17, 8, 18, 7, 13, 12, 14, 11, 15, 10]] [3, 8, 4, 7, 5, 6, 0, 11, 1, 10, 2, 9] (by omega) <;> decide +kernel
theorem ex12_3_1 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,7) (0,8) := by
 apply fromCertificate 2 13 7 0 [[18, 4, 21, 5, 20, 2, 24, 0, 23, 3, 22, 1], [19, 6, 16, 9, 17, 8, 14, 12, 13, 10, 15, 11]] [6, 5, 7, 4, 8, 3, 9, 2, 10, 1, 11, 0] (by omega) <;> decide +kernel
theorem ex12_4_0 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,7) (0,6) := by
 apply fromCertificate 2 13 4 0 [[21, 5, 20, 6, 19, 1, 24, 0, 22, 3, 23, 2], [16, 9, 17, 8, 18, 7, 13, 12, 14, 11, 15, 10]] [3, 8, 4, 7, 5, 6, 0, 11, 1, 10, 2, 9] (by omega) <;> decide +kernel
theorem ex12_4_1 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,6) (0,7) := by
 apply fromCertificate 2 13 5 0 [[20, 6, 19, 7, 18, 0, 24, 1, 23, 2, 22, 3], [21, 4, 14, 11, 13, 12, 16, 8, 17, 10, 15, 9]] [4, 7, 5, 6, 2, 9, 3, 8, 0, 11, 1, 10] (by omega) <;> decide +kernel
theorem ex12_5_0 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,6) (0,5) := by
 apply fromCertificate 2 13 10 0 [[15, 1, 22, 3, 23, 0, 24, 2, 20, 5, 21, 4], [14, 11, 13, 12, 18, 7, 19, 6, 16, 9, 17, 8]] [9, 2, 10, 1, 11, 0, 6, 5, 7, 4, 8, 3] (by omega) <;> decide +kernel
theorem ex12_5_1 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,5) (0,6) := by
 apply fromCertificate 2 13 5 0 [[19, 6, 21, 2, 24, 0, 23, 3, 20, 4, 22, 1], [17, 8, 18, 7, 15, 10, 16, 9, 13, 12, 14, 11]] [4, 7, 5, 6, 2, 9, 3, 8, 0, 11, 1, 10] (by omega) <;> decide +kernel
theorem ex12_6_0 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,5) (0,4) := by
 apply fromCertificate 2 13 7 0 [[18, 8, 17, 1, 24, 0, 22, 4, 21, 2, 23, 3], [19, 6, 20, 5, 13, 12, 14, 11, 15, 10, 16, 9]] [6, 5, 7, 4, 8, 3, 9, 2, 10, 1, 11, 0] (by omega) <;> decide +kernel
theorem ex12_6_1 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,4) (0,5) := by
 apply fromCertificate 2 13 10 0 [[15, 9, 16, 0, 24, 1, 23, 2, 22, 3, 21, 4], [14, 11, 13, 12, 20, 5, 19, 6, 18, 7, 17, 8]] [9, 2, 10, 1, 11, 0, 6, 5, 7, 4, 8, 3] (by omega) <;> decide +kernel
theorem ex12_7_0 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,4) (0,3) := by
 apply fromCertificate 2 13 1 0 [[22, 3, 23, 0, 24, 2, 20, 6, 19, 4, 21, 5], [13, 12, 14, 11, 15, 10, 16, 9, 17, 8, 18, 7]] [0, 11, 1, 10, 2, 9, 3, 8, 4, 7, 5, 6] (by omega) <;> decide +kernel
theorem ex12_7_1 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,3) (0,4) := by
 apply fromCertificate 2 13 2 0 [[22, 3, 24, 0, 23, 1, 19, 6, 20, 5, 21, 4], [14, 11, 13, 12, 16, 9, 15, 10, 18, 7, 17, 8]] [1, 10, 0, 11, 3, 8, 2, 9, 5, 6, 4, 7] (by omega) <;> decide +kernel
theorem ex12_8_0 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,3) (0,2) := by
 apply fromCertificate 2 13 10 0 [[15, 1, 24, 0, 22, 3, 23, 2, 20, 5, 21, 4], [14, 11, 13, 12, 18, 7, 19, 6, 16, 9, 17, 8]] [9, 2, 10, 1, 11, 0, 6, 5, 7, 4, 8, 3] (by omega) <;> decide +kernel
theorem ex12_8_1 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,2) (0,3) := by
 apply fromCertificate 2 13 11 0 [[14, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5], [13, 12, 16, 9, 15, 10, 18, 6, 19, 8, 17, 7]] [10, 1, 11, 0, 8, 3, 9, 2, 6, 5, 7, 4] (by omega) <;> decide +kernel
theorem ex12_9_0 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,2) (0,1) := by
 apply fromCertificate 2 13 1 0 [[23, 0, 24, 3, 22, 2, 20, 6, 19, 4, 21, 5], [13, 12, 14, 11, 15, 10, 16, 9, 17, 8, 18, 7]] [0, 11, 1, 10, 2, 9, 3, 8, 4, 7, 5, 6] (by omega) <;> decide +kernel
theorem ex12_9_1 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,1) (0,2) := by
 apply fromCertificate 2 13 2 0 [[24, 0, 23, 3, 22, 1, 19, 6, 20, 5, 21, 4], [14, 11, 13, 12, 16, 9, 15, 10, 18, 7, 17, 8]] [1, 10, 0, 11, 3, 8, 2, 9, 5, 6, 4, 7] (by omega) <;> decide +kernel
theorem ex12_10_0 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,1) (0,0) := by
 apply fromCertificate 2 13 1 0 [[24, 0, 22, 3, 23, 2, 20, 6, 19, 4, 21, 5], [13, 12, 14, 11, 15, 10, 16, 9, 17, 8, 18, 7]] [0, 11, 1, 10, 2, 9, 3, 8, 4, 7, 5, 6] (by omega) <;> decide +kernel
theorem ex12_10_1 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,0) (0,1) := by
 apply fromCertificate 1 7 0 0 [[12, 1, 11, 2, 10, 3, 9, 4, 8, 5, 7, 6]] [5, 6, 4, 7, 3, 8, 2, 9, 1, 10, 0, 11] (by omega) <;> decide +kernel
theorem ex12_11_0 (k : Nat) (hk : 3≤k) : Realizes k 12 (0,0) (1,0) := by
 apply fromCertificate 3 18 0 1 [[36, 24, 10, 25, 12, 23, 17, 18, 16, 19, 15, 20], [35, 13, 22, 14, 21, 11, 27, 9, 26, 7, 28, 8], [34, 1, 33, 2, 32, 3, 31, 4, 30, 5, 29, 6]] [6, 5, 7, 4, 8, 3, 9, 2, 10, 1, 11, 0] (by omega) <;> decide +kernel
theorem length_12 (k : Nat) (hk : 3≤k) : Goal k 12 := by
 apply reduce hk
 refine ⟨ex12_11_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex12_10_1 k hk,ex12_10_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex12_9_1 k hk,ex12_9_0 k hk⟩
 by_cases h : j=2
 · subst j; exact ⟨ex12_8_1 k hk,ex12_8_0 k hk⟩
 by_cases h : j=3
 · subst j; exact ⟨ex12_7_1 k hk,ex12_7_0 k hk⟩
 by_cases h : j=4
 · subst j; exact ⟨ex12_6_1 k hk,ex12_6_0 k hk⟩
 by_cases h : j=5
 · subst j; exact ⟨ex12_5_1 k hk,ex12_5_0 k hk⟩
 by_cases h : j=6
 · subst j; exact ⟨ex12_4_1 k hk,ex12_4_0 k hk⟩
 by_cases h : j=7
 · subst j; exact ⟨ex12_3_1 k hk,ex12_3_0 k hk⟩
 by_cases h : j=8
 · subst j; exact ⟨ex12_2_1 k hk,ex12_2_0 k hk⟩
 by_cases h : j=9
 · subst j; exact ⟨ex12_1_1 k hk,ex12_1_0 k hk⟩
 by_cases h : j=10
 · subst j; exact ⟨ex12_0_1 k hk,ex12_0_0 k hk⟩
 omega
#print axioms length_12
end Spider

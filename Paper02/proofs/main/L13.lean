import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex13_0_0 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,12) (0,11) := by
 apply fromCertificate 2 13 6 0 [[20, 5, 21, 4, 22, 3, 23, 2, 24, 1, 25, 0, 26], [19, 7, 18, 8, 17, 9, 16, 10, 15, 11, 14, 12, 13]] [6, 7, 5, 8, 4, 9, 3, 10, 2, 11, 1, 12, 0] (by omega) <;> decide +kernel
theorem ex13_0_1 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,11) (0,12) := by
 apply fromCertificate 2 13 5 0 [[19, 6, 22, 3, 21, 4, 24, 1, 23, 2, 26, 0, 25], [20, 8, 17, 7, 18, 10, 15, 9, 16, 12, 13, 11, 14]] [5, 7, 6, 9, 2, 10, 4, 8, 3, 12, 0, 11, 1] (by omega) <;> decide +kernel
theorem ex13_1_0 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,11) (0,10) := by
 apply fromCertificate 2 13 8 0 [[22, 3, 21, 4, 20, 5, 25, 2, 23, 1, 26, 0, 24], [17, 7, 18, 6, 19, 11, 14, 12, 13, 9, 16, 10, 15]] [8, 4, 7, 5, 6, 1, 11, 0, 12, 3, 9, 2, 10] (by omega) <;> decide +kernel
theorem ex13_1_1 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,10) (0,11) := by
 apply fromCertificate 2 13 5 0 [[19, 6, 22, 3, 21, 4, 24, 2, 23, 0, 26, 1, 25], [20, 8, 17, 7, 18, 10, 15, 9, 16, 12, 13, 11, 14]] [5, 7, 6, 9, 2, 10, 4, 8, 3, 12, 0, 11, 1] (by omega) <;> decide +kernel
theorem ex13_2_0 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,10) (0,9) := by
 apply fromCertificate 2 13 7 0 [[17, 8, 24, 1, 21, 4, 22, 3, 25, 0, 26, 2, 23], [18, 6, 19, 5, 20, 12, 13, 11, 14, 10, 15, 9, 16]] [7, 5, 6, 3, 10, 2, 8, 4, 9, 0, 12, 1, 11] (by omega) <;> decide +kernel
theorem ex13_2_1 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,9) (0,10) := by
 apply fromCertificate 2 13 6 0 [[18, 7, 23, 2, 22, 3, 21, 4, 26, 0, 25, 1, 24], [19, 5, 20, 10, 14, 11, 13, 12, 17, 8, 16, 9, 15]] [6, 7, 5, 8, 4, 9, 3, 10, 2, 11, 1, 12, 0] (by omega) <;> decide +kernel
theorem ex13_3_0 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,9) (0,8) := by
 apply fromCertificate 2 13 8 0 [[22, 3, 21, 4, 20, 5, 25, 1, 26, 0, 23, 2, 24], [17, 7, 18, 6, 19, 11, 14, 12, 13, 9, 16, 10, 15]] [8, 4, 7, 5, 6, 1, 11, 0, 12, 3, 9, 2, 10] (by omega) <;> decide +kernel
theorem ex13_3_1 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,8) (0,9) := by
 apply fromCertificate 2 13 5 0 [[19, 6, 22, 3, 21, 4, 24, 0, 26, 1, 23, 2, 25], [20, 8, 17, 7, 18, 10, 15, 9, 16, 12, 13, 11, 14]] [5, 7, 6, 9, 2, 10, 4, 8, 3, 12, 0, 11, 1] (by omega) <;> decide +kernel
theorem ex13_4_0 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,8) (0,7) := by
 apply fromCertificate 2 13 8 0 [[22, 3, 21, 4, 20, 5, 25, 0, 26, 2, 23, 1, 24], [17, 7, 18, 6, 19, 11, 14, 12, 13, 9, 16, 10, 15]] [8, 4, 7, 5, 6, 1, 11, 0, 12, 3, 9, 2, 10] (by omega) <;> decide +kernel
theorem ex13_4_1 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,7) (0,8) := by
 apply fromCertificate 2 13 3 0 [[21, 4, 20, 5, 19, 6, 26, 0, 25, 1, 24, 2, 23], [22, 10, 15, 11, 14, 12, 13, 7, 18, 8, 17, 9, 16]] [3, 9, 2, 10, 1, 11, 0, 12, 7, 6, 4, 8, 5] (by omega) <;> decide +kernel
theorem ex13_5_0 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,7) (0,6) := by
 apply fromCertificate 2 13 10 0 [[16, 9, 25, 2, 23, 1, 26, 0, 24, 4, 21, 3, 22], [15, 11, 14, 12, 13, 5, 20, 6, 19, 7, 18, 8, 17]] [10, 2, 9, 3, 12, 0, 11, 1, 6, 5, 7, 4, 8] (by omega) <;> decide +kernel
theorem ex13_5_1 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,6) (0,7) := by
 apply fromCertificate 2 13 7 0 [[21, 5, 20, 3, 24, 0, 26, 1, 23, 4, 22, 2, 25], [18, 6, 19, 9, 16, 8, 17, 11, 13, 12, 15, 10, 14]] [7, 5, 6, 3, 10, 2, 8, 4, 9, 0, 12, 1, 11] (by omega) <;> decide +kernel
theorem ex13_6_0 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,6) (0,5) := by
 apply fromCertificate 2 13 5 0 [[19, 6, 18, 7, 25, 0, 26, 2, 22, 3, 24, 1, 23], [20, 4, 21, 11, 14, 12, 13, 9, 17, 8, 15, 10, 16]] [5, 7, 6, 9, 2, 10, 4, 8, 3, 12, 0, 11, 1] (by omega) <;> decide +kernel
theorem ex13_6_1 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,5) (0,6) := by
 apply fromCertificate 2 13 10 0 [[15, 9, 16, 8, 26, 0, 25, 1, 24, 2, 23, 3, 22], [14, 11, 13, 12, 21, 4, 20, 5, 19, 6, 18, 7, 17]] [10, 2, 9, 3, 12, 0, 11, 1, 6, 5, 7, 4, 8] (by omega) <;> decide +kernel
theorem ex13_7_0 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,5) (0,4) := by
 apply fromCertificate 2 13 11 0 [[25, 2, 23, 1, 26, 0, 24, 4, 20, 5, 22, 3, 21], [14, 12, 13, 9, 16, 10, 15, 7, 19, 6, 17, 8, 18]] [11, 1, 12, 0, 9, 4, 8, 2, 10, 3, 6, 5, 7] (by omega) <;> decide +kernel
theorem ex13_7_1 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,4) (0,5) := by
 apply fromCertificate 2 13 10 0 [[24, 2, 23, 0, 26, 1, 25, 5, 20, 4, 21, 3, 22], [15, 11, 14, 12, 13, 7, 18, 6, 19, 9, 16, 8, 17]] [10, 2, 9, 3, 12, 0, 11, 1, 6, 5, 7, 4, 8] (by omega) <;> decide +kernel
theorem ex13_8_0 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,4) (0,3) := by
 apply fromCertificate 2 13 10 0 [[16, 9, 25, 0, 26, 2, 23, 1, 24, 4, 21, 3, 22], [15, 11, 14, 12, 13, 5, 20, 6, 19, 7, 18, 8, 17]] [10, 2, 9, 3, 12, 0, 11, 1, 6, 5, 7, 4, 8] (by omega) <;> decide +kernel
theorem ex13_8_1 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,3) (0,4) := by
 apply fromCertificate 2 13 11 0 [[15, 10, 26, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21], [14, 12, 13, 7, 19, 6, 20, 5, 16, 9, 17, 8, 18]] [11, 1, 12, 0, 9, 4, 8, 2, 10, 3, 6, 5, 7] (by omega) <;> decide +kernel
theorem ex13_9_0 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,3) (0,2) := by
 apply fromCertificate 2 13 11 0 [[25, 1, 26, 0, 23, 2, 24, 4, 20, 5, 22, 3, 21], [14, 12, 13, 9, 16, 10, 15, 7, 19, 6, 17, 8, 18]] [11, 1, 12, 0, 9, 4, 8, 2, 10, 3, 6, 5, 7] (by omega) <;> decide +kernel
theorem ex13_9_1 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,2) (0,3) := by
 apply fromCertificate 2 13 2 0 [[23, 0, 26, 1, 25, 5, 20, 6, 19, 3, 22, 4, 21], [24, 12, 13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18]] [2, 10, 3, 9, 0, 12, 1, 11, 6, 7, 5, 8, 4] (by omega) <;> decide +kernel
theorem ex13_10_0 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,2) (0,1) := by
 apply fromCertificate 2 13 11 0 [[25, 0, 26, 2, 23, 1, 24, 4, 20, 5, 22, 3, 21], [14, 12, 13, 9, 16, 10, 15, 7, 19, 6, 17, 8, 18]] [11, 1, 12, 0, 9, 4, 8, 2, 10, 3, 6, 5, 7] (by omega) <;> decide +kernel
theorem ex13_10_1 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,1) (0,2) := by
 apply fromCertificate 2 13 12 0 [[26, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 20], [13, 11, 14, 10, 15, 9, 16, 8, 17, 7, 18, 6, 19]] [12, 0, 11, 1, 10, 2, 9, 3, 8, 4, 7, 5, 6] (by omega) <;> decide +kernel
theorem ex13_11_0 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,1) (0,0) := by
 apply fromCertificate 2 13 1 0 [[26, 0, 24, 3, 21, 4, 20, 5, 19, 6, 25, 2, 22], [23, 11, 14, 12, 13, 9, 16, 10, 15, 7, 18, 8, 17]] [1, 11, 0, 12, 3, 8, 4, 10, 2, 9, 6, 7, 5] (by omega) <;> decide +kernel
theorem ex13_11_1 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,0) (0,1) := by
 apply fromCertificate 1 7 0 0 [[13, 1, 12, 2, 11, 3, 10, 4, 9, 5, 8, 6, 7]] [6, 7, 5, 8, 4, 9, 3, 10, 2, 11, 1, 12, 0] (by omega) <;> decide +kernel
theorem ex13_12_0 (k : Nat) (hk : 3≤k) : Realizes k 13 (0,0) (1,0) := by
 apply fromCertificate 2 13 0 0 [[26, 2, 21, 11, 14, 12, 13, 9, 17, 8, 15, 10, 16], [25, 3, 20, 4, 24, 1, 22, 7, 18, 6, 19, 5, 23]] [0, 12, 1, 11, 2, 10, 3, 9, 4, 8, 5, 7, 6] (by omega) <;> decide +kernel
theorem length_13 (k : Nat) (hk : 3≤k) : Goal k 13 := by
 apply reduce hk
 refine ⟨ex13_12_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex13_11_1 k hk,ex13_11_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex13_10_1 k hk,ex13_10_0 k hk⟩
 by_cases h : j=2
 · subst j; exact ⟨ex13_9_1 k hk,ex13_9_0 k hk⟩
 by_cases h : j=3
 · subst j; exact ⟨ex13_8_1 k hk,ex13_8_0 k hk⟩
 by_cases h : j=4
 · subst j; exact ⟨ex13_7_1 k hk,ex13_7_0 k hk⟩
 by_cases h : j=5
 · subst j; exact ⟨ex13_6_1 k hk,ex13_6_0 k hk⟩
 by_cases h : j=6
 · subst j; exact ⟨ex13_5_1 k hk,ex13_5_0 k hk⟩
 by_cases h : j=7
 · subst j; exact ⟨ex13_4_1 k hk,ex13_4_0 k hk⟩
 by_cases h : j=8
 · subst j; exact ⟨ex13_3_1 k hk,ex13_3_0 k hk⟩
 by_cases h : j=9
 · subst j; exact ⟨ex13_2_1 k hk,ex13_2_0 k hk⟩
 by_cases h : j=10
 · subst j; exact ⟨ex13_1_1 k hk,ex13_1_0 k hk⟩
 by_cases h : j=11
 · subst j; exact ⟨ex13_0_1 k hk,ex13_0_0 k hk⟩
 omega
#print axioms length_13
end Spider

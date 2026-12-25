import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex11_0_0 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,10) (0,9) := by
 apply fromCertificate 2 11 5 0 [[17, 4, 18, 3, 19, 2, 20, 1, 21, 0, 22], [16, 6, 15, 7, 14, 8, 13, 9, 12, 10, 11]] [5, 6, 4, 7, 3, 8, 2, 9, 1, 10, 0] (by omega) <;> decide +kernel
theorem ex11_0_1 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,9) (0,10) := by
 apply fromCertificate 2 11 6 0 [[18, 3, 17, 4, 20, 1, 19, 2, 22, 0, 21], [15, 5, 16, 8, 13, 7, 14, 10, 11, 9, 12]] [6, 4, 5, 2, 8, 3, 7, 0, 10, 1, 9] (by omega) <;> decide +kernel
theorem ex11_1_0 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,9) (0,8) := by
 apply fromCertificate 2 11 3 0 [[17, 4, 16, 5, 21, 2, 19, 1, 22, 0, 20], [18, 8, 12, 9, 11, 10, 15, 6, 14, 7, 13]] [3, 7, 4, 6, 5, 10, 0, 9, 1, 8, 2] (by omega) <;> decide +kernel
theorem ex11_1_1 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,8) (0,9) := by
 apply fromCertificate 2 11 6 0 [[18, 3, 17, 4, 20, 2, 19, 0, 22, 1, 21], [15, 5, 16, 8, 13, 7, 14, 10, 11, 9, 12]] [6, 4, 5, 2, 8, 3, 7, 0, 10, 1, 9] (by omega) <;> decide +kernel
theorem ex11_2_0 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,8) (0,7) := by
 apply fromCertificate 2 11 8 0 [[20, 1, 17, 4, 18, 3, 21, 0, 22, 2, 19], [13, 9, 12, 10, 11, 5, 16, 6, 15, 7, 14]] [8, 2, 9, 1, 10, 0, 5, 4, 6, 3, 7] (by omega) <;> decide +kernel
theorem ex11_2_1 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,7) (0,8) := by
 apply fromCertificate 2 11 7 0 [[19, 2, 18, 3, 17, 4, 22, 0, 21, 1, 20], [14, 6, 15, 5, 16, 10, 11, 9, 12, 8, 13]] [7, 3, 6, 4, 5, 0, 10, 1, 9, 2, 8] (by omega) <;> decide +kernel
theorem ex11_3_0 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,7) (0,6) := by
 apply fromCertificate 2 11 3 0 [[17, 4, 16, 5, 21, 1, 22, 0, 19, 2, 20], [18, 8, 12, 9, 11, 10, 15, 6, 14, 7, 13]] [3, 7, 4, 6, 5, 10, 0, 9, 1, 8, 2] (by omega) <;> decide +kernel
theorem ex11_3_1 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,6) (0,7) := by
 apply fromCertificate 2 11 6 0 [[18, 3, 17, 4, 20, 0, 22, 1, 19, 2, 21], [15, 5, 16, 8, 13, 7, 14, 10, 11, 9, 12]] [6, 4, 5, 2, 8, 3, 7, 0, 10, 1, 9] (by omega) <;> decide +kernel
theorem ex11_4_0 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,6) (0,5) := by
 apply fromCertificate 2 11 3 0 [[17, 4, 16, 5, 21, 0, 22, 2, 19, 1, 20], [18, 8, 12, 9, 11, 10, 15, 6, 14, 7, 13]] [3, 7, 4, 6, 5, 10, 0, 9, 1, 8, 2] (by omega) <;> decide +kernel
theorem ex11_4_1 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,5) (0,6) := by
 apply fromCertificate 2 11 4 0 [[16, 5, 15, 6, 22, 0, 21, 1, 20, 2, 19], [17, 3, 18, 10, 11, 9, 12, 8, 13, 7, 14]] [4, 6, 5, 8, 2, 7, 3, 10, 0, 9, 1] (by omega) <;> decide +kernel
theorem ex11_5_0 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,5) (0,4) := by
 apply fromCertificate 2 11 9 0 [[21, 2, 19, 1, 22, 0, 20, 4, 17, 3, 18], [12, 10, 11, 7, 14, 8, 13, 5, 16, 6, 15]] [9, 1, 10, 0, 7, 3, 8, 2, 5, 4, 6] (by omega) <;> decide +kernel
theorem ex11_5_1 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,4) (0,5) := by
 apply fromCertificate 2 11 5 0 [[16, 3, 20, 0, 22, 1, 19, 4, 18, 2, 21], [17, 7, 14, 6, 15, 9, 11, 10, 13, 8, 12]] [5, 6, 4, 7, 3, 8, 2, 9, 1, 10, 0] (by omega) <;> decide +kernel
theorem ex11_6_0 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,4) (0,3) := by
 apply fromCertificate 2 11 8 0 [[13, 7, 21, 0, 22, 2, 18, 3, 20, 1, 19], [12, 9, 11, 10, 17, 4, 16, 5, 15, 6, 14]] [8, 2, 9, 1, 10, 0, 5, 4, 6, 3, 7] (by omega) <;> decide +kernel
theorem ex11_6_1 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,3) (0,4) := by
 apply fromCertificate 2 11 9 0 [[13, 8, 22, 0, 21, 1, 20, 2, 19, 3, 18], [12, 10, 11, 5, 16, 4, 17, 7, 14, 6, 15]] [9, 1, 10, 0, 7, 3, 8, 2, 5, 4, 6] (by omega) <;> decide +kernel
theorem ex11_7_0 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,3) (0,2) := by
 apply fromCertificate 2 11 9 0 [[21, 1, 22, 0, 19, 2, 20, 4, 17, 3, 18], [12, 10, 11, 7, 14, 8, 13, 5, 16, 6, 15]] [9, 1, 10, 0, 7, 3, 8, 2, 5, 4, 6] (by omega) <;> decide +kernel
theorem ex11_7_1 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,2) (0,3) := by
 apply fromCertificate 2 11 2 0 [[19, 0, 22, 1, 21, 5, 16, 4, 17, 3, 18], [20, 10, 11, 9, 12, 8, 13, 7, 14, 6, 15]] [2, 8, 1, 9, 0, 10, 5, 6, 4, 7, 3] (by omega) <;> decide +kernel
theorem ex11_8_0 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,2) (0,1) := by
 apply fromCertificate 2 11 9 0 [[21, 0, 22, 2, 19, 1, 20, 4, 17, 3, 18], [12, 10, 11, 7, 14, 8, 13, 5, 16, 6, 15]] [9, 1, 10, 0, 7, 3, 8, 2, 5, 4, 6] (by omega) <;> decide +kernel
theorem ex11_8_1 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,1) (0,2) := by
 apply fromCertificate 2 11 10 0 [[22, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17], [11, 9, 12, 8, 13, 7, 14, 6, 15, 5, 16]] [10, 0, 9, 1, 8, 2, 7, 3, 6, 4, 5] (by omega) <;> decide +kernel
theorem ex11_9_0 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,1) (0,0) := by
 apply fromCertificate 2 11 1 0 [[22, 0, 20, 3, 17, 6, 15, 5, 18, 2, 21], [19, 4, 16, 8, 13, 7, 14, 10, 11, 9, 12]] [1, 9, 0, 10, 3, 7, 2, 8, 5, 6, 4] (by omega) <;> decide +kernel
theorem ex11_9_1 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,0) (0,1) := by
 apply fromCertificate 1 6 0 0 [[11, 1, 10, 2, 9, 3, 8, 4, 7, 5, 6]] [5, 6, 4, 7, 3, 8, 2, 9, 1, 10, 0] (by omega) <;> decide +kernel
theorem ex11_10_0 (k : Nat) (hk : 3≤k) : Realizes k 11 (0,0) (1,0) := by
 apply fromCertificate 2 11 0 0 [[22, 2, 18, 10, 11, 9, 12, 8, 13, 7, 14], [21, 3, 20, 1, 16, 4, 17, 6, 15, 5, 19]] [0, 10, 1, 9, 2, 8, 3, 7, 4, 6, 5] (by omega) <;> decide +kernel
theorem length_11 (k : Nat) (hk : 3≤k) : Goal k 11 := by
 apply reduce hk
 refine ⟨ex11_10_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex11_9_1 k hk,ex11_9_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex11_8_1 k hk,ex11_8_0 k hk⟩
 by_cases h : j=2
 · subst j; exact ⟨ex11_7_1 k hk,ex11_7_0 k hk⟩
 by_cases h : j=3
 · subst j; exact ⟨ex11_6_1 k hk,ex11_6_0 k hk⟩
 by_cases h : j=4
 · subst j; exact ⟨ex11_5_1 k hk,ex11_5_0 k hk⟩
 by_cases h : j=5
 · subst j; exact ⟨ex11_4_1 k hk,ex11_4_0 k hk⟩
 by_cases h : j=6
 · subst j; exact ⟨ex11_3_1 k hk,ex11_3_0 k hk⟩
 by_cases h : j=7
 · subst j; exact ⟨ex11_2_1 k hk,ex11_2_0 k hk⟩
 by_cases h : j=8
 · subst j; exact ⟨ex11_1_1 k hk,ex11_1_0 k hk⟩
 by_cases h : j=9
 · subst j; exact ⟨ex11_0_1 k hk,ex11_0_0 k hk⟩
 omega
#print axioms length_11
end Spider

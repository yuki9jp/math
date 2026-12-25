import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex4_0_0 (k : Nat) (hk : 3≤k) : Realizes k 4 (0,3) (0,2) := by
 apply fromCertificate 2 5 2 0 [[7, 1, 8, 0], [6, 3, 5, 4]] [1, 2, 0, 3] (by omega) <;> decide +kernel
theorem ex4_0_1 (k : Nat) (hk : 3≤k) : Realizes k 4 (0,2) (0,3) := by
 apply fromCertificate 2 5 4 0 [[6, 0, 8, 1], [5, 2, 7, 3]] [3, 0, 2, 1] (by omega) <;> decide +kernel
theorem ex4_1_0 (k : Nat) (hk : 3≤k) : Realizes k 4 (0,2) (0,1) := by
 apply fromCertificate 3 7 4 0 [[11, 0, 12, 2], [10, 1, 9, 5], [7, 6, 8, 3]] [1, 2, 0, 3] (by omega) <;> decide +kernel
theorem ex4_1_1 (k : Nat) (hk : 3≤k) : Realizes k 4 (0,1) (0,2) := by
 apply fromCertificate 2 5 2 0 [[8, 0, 7, 3], [5, 4, 6, 1]] [1, 2, 0, 3] (by omega) <;> decide +kernel
theorem ex4_2_0 (k : Nat) (hk : 3≤k) : Realizes k 4 (0,1) (0,0) := by
 apply fromCertificate 3 6 1 1 [[12, 0, 9, 3], [11, 7, 2, 10], [8, 5, 6, 4]] [3, 0, 2, 1] (by omega) <;> decide +kernel
theorem ex4_2_1 (k : Nat) (hk : 3≤k) : Realizes k 4 (0,0) (0,1) := by
 apply fromCertificate 1 3 0 0 [[4, 1, 3, 2]] [1, 2, 0, 3] (by omega) <;> decide +kernel
theorem ex4_3_0 (k : Nat) (hk : 3≤k) : Realizes k 4 (0,0) (1,0) := by
 apply fromCertificate 3 6 0 1 [[12, 8, 3, 9], [11, 1, 10, 2], [7, 4, 6, 5]] [2, 1, 3, 0] (by omega) <;> decide +kernel
theorem length_4 (k : Nat) (hk : 3≤k) : Goal k 4 := by
 apply reduce hk
 refine ⟨ex4_3_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex4_2_1 k hk,ex4_2_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex4_1_1 k hk,ex4_1_0 k hk⟩
 by_cases h : j=2
 · subst j; exact ⟨ex4_0_1 k hk,ex4_0_0 k hk⟩
 omega
#print axioms length_4
end Spider

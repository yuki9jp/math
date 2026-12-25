import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex3_0_0 (k : Nat) (hk : 3≤k) : Realizes k 3 (0,2) (0,1) := by
 apply fromCertificate 2 3 1 0 [[5, 0, 6], [4, 2, 3]] [1, 2, 0] (by omega) <;> decide +kernel
theorem ex3_0_1 (k : Nat) (hk : 3≤k) : Realizes k 3 (0,1) (0,2) := by
 apply fromCertificate 2 3 2 0 [[6, 0, 5], [3, 1, 4]] [2, 0, 1] (by omega) <;> decide +kernel
theorem ex3_1_0 (k : Nat) (hk : 3≤k) : Realizes k 3 (0,1) (0,0) := by
 apply fromCertificate 2 3 1 0 [[6, 0, 4], [3, 2, 5]] [1, 2, 0] (by omega) <;> decide +kernel
theorem ex3_1_1 (k : Nat) (hk : 3≤k) : Realizes k 3 (0,0) (0,1) := by
 apply fromCertificate 1 2 0 0 [[3, 1, 2]] [1, 2, 0] (by omega) <;> decide +kernel
theorem ex3_2_0 (k : Nat) (hk : 3≤k) : Realizes k 3 (0,0) (1,0) := by
 apply fromCertificate 3 4 0 1 [[9, 6, 2], [8, 1, 7], [5, 3, 4]] [2, 0, 1] (by omega) <;> decide +kernel
theorem length_3 (k : Nat) (hk : 3≤k) : Goal k 3 := by
 apply reduce hk
 refine ⟨ex3_2_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex3_1_1 k hk,ex3_1_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex3_0_1 k hk,ex3_0_0 k hk⟩
 omega
#print axioms length_3
end Spider

import Check
namespace Spider
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
theorem ex5_0_0 (k : Nat) (hk : 3≤k) : Realizes k 5 (0,4) (0,3) := by
 apply fromCertificate 2 5 2 0 [[8, 1, 9, 0, 10], [7, 3, 6, 4, 5]] [2, 3, 1, 4, 0] (by omega) <;> decide +kernel
theorem ex5_0_1 (k : Nat) (hk : 3≤k) : Realizes k 5 (0,3) (0,4) := by
 apply fromCertificate 2 5 1 0 [[7, 2, 10, 0, 9], [8, 4, 5, 3, 6]] [1, 2, 4, 0, 3] (by omega) <;> decide +kernel
theorem ex5_1_0 (k : Nat) (hk : 3≤k) : Realizes k 5 (0,3) (0,2) := by
 apply fromCertificate 2 5 4 0 [[9, 1, 10, 0, 7], [5, 3, 6, 2, 8]] [4, 0, 3, 1, 2] (by omega) <;> decide +kernel
theorem ex5_1_1 (k : Nat) (hk : 3≤k) : Realizes k 5 (0,2) (0,3) := by
 apply fromCertificate 2 5 2 0 [[7, 0, 10, 1, 9], [8, 4, 5, 3, 6]] [2, 3, 1, 4, 0] (by omega) <;> decide +kernel
theorem ex5_2_0 (k : Nat) (hk : 3≤k) : Realizes k 5 (0,2) (0,1) := by
 apply fromCertificate 2 5 3 0 [[9, 0, 10, 2, 7], [6, 4, 5, 1, 8]] [3, 2, 0, 4, 1] (by omega) <;> decide +kernel
theorem ex5_2_1 (k : Nat) (hk : 3≤k) : Realizes k 5 (0,1) (0,2) := by
 apply fromCertificate 2 5 4 0 [[10, 0, 9, 1, 8], [5, 3, 6, 2, 7]] [4, 0, 3, 1, 2] (by omega) <;> decide +kernel
theorem ex5_3_0 (k : Nat) (hk : 3≤k) : Realizes k 5 (0,1) (0,0) := by
 apply fromCertificate 1 3 1 0 [[5, 0, 3, 2, 4]] [3, 2, 0, 4, 1] (by omega) <;> decide +kernel
theorem ex5_3_1 (k : Nat) (hk : 3≤k) : Realizes k 5 (0,0) (0,1) := by
 apply fromCertificate 1 3 0 0 [[5, 1, 4, 2, 3]] [2, 3, 1, 4, 0] (by omega) <;> decide +kernel
theorem ex5_4_0 (k : Nat) (hk : 3≤k) : Realizes k 5 (0,0) (1,0) := by
 apply fromCertificate 2 5 0 0 [[10, 2, 6, 1, 8], [9, 3, 5, 4, 7]] [0, 4, 1, 3, 2] (by omega) <;> decide +kernel
theorem length_5 (k : Nat) (hk : 3≤k) : Goal k 5 := by
 apply reduce hk
 refine ⟨ex5_4_0 k hk, ?_⟩
 intro j hj
 by_cases h : j=0
 · subst j; exact ⟨ex5_3_1 k hk,ex5_3_0 k hk⟩
 by_cases h : j=1
 · subst j; exact ⟨ex5_2_1 k hk,ex5_2_0 k hk⟩
 by_cases h : j=2
 · subst j; exact ⟨ex5_1_1 k hk,ex5_1_0 k hk⟩
 by_cases h : j=3
 · subst j; exact ⟨ex5_0_1 k hk,ex5_0_0 k hk⟩
 omega
#print axioms length_5
end Spider

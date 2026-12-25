import DeficitGrowth
import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.MetricSpace.Defs
import Mathlib.Topology.MetricSpace.Pseudo.Defs
import Mathlib.Topology.MetricSpace.Pseudo.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Algebra.Order.Archimedean
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
namespace Displacement
set_option maxHeartbeats 30000000
set_option maxRecDepth 12000
open scoped Classical
open Filter Topology

-- The discrete smallness hypothesis is d(m) = o(m^2), with n = 2*m.
theorem ratioLimit (d : ℕ → ℕ) (pos : ∀ m, 1≤d m)
    (small : ∀ C : ℕ, ∃ N : ℕ, ∀ m ≥ N, C*d m ≤ m*m) :
    Tendsto (fun m : ℕ => (M m (d m) : ℝ) / (2*(m:ℝ))) atTop (𝓝 1) := by
  refine Metric.tendsto_atTop.2 ?_
  intro ε hε
  obtain ⟨E,hE⟩ := exists_nat_gt (1/ε)
  have he : (0:ℝ)<E := lt_trans (by positivity) hE
  have eps : 1 < (E:ℝ)*ε := (div_lt_iff₀ hε).mp hE
  obtain ⟨N,H⟩ := subquadratic d pos small E
  refine ⟨max N 1,?_⟩
  intro m hm
  have pm : 0<m := by omega
  have a := M_le m (d m)
  have b := H m (by omega)
  have c : E*(2*m) ≤ 2*m+E*M m (d m) := by
    rw [Nat.mul_sub] at b
    omega
  have C : (E:ℝ)*(2*(m:ℝ)) ≤ 2*(m:ℝ)+(E:ℝ)*(M m (d m):ℝ) := by exact_mod_cast c
  have A : (M m (d m):ℝ) ≤ 2*(m:ℝ) := by exact_mod_cast a
  have pm' : (0:ℝ)<2*(m:ℝ) := by positivity
  have hi : (M m (d m):ℝ)/(2*(m:ℝ)) ≤ 1 := (div_le_iff₀ pm').mpr (by simpa using A)
  rw [Real.dist_eq,abs_of_nonpos (sub_nonpos.mpr hi)]
  have lo : 1-ε < (M m (d m):ℝ)/(2*(m:ℝ)) := by
    apply (lt_div_iff₀ pm').mpr
    by_contra! bad
    linarith [mul_le_mul_of_nonneg_left bad he.le, mul_lt_mul_of_pos_right eps pm']
  linarith

#check ratioLimit
#print axioms ratioLimit
end Displacement

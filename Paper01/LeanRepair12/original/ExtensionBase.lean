import Mathlib

namespace PathFive
open Finset
set_option maxHeartbeats 16000000

-- Labels 0,...,a-1 are already occupied. The parent map is oriented
-- toward this connected old tree. No assumption about its original shape.
def gap (u v : ℕ) := u-v+(v-u)
def wt (p : ℕ → ℕ) (u : ℕ) := gap u (p u)

structure Extension (a M : ℕ) (p : ℕ → ℕ) : Prop where
  pos : 2 ≤ a
  parent : ∀ u ∈ Icc a M, p u ≤ M
  bij : Set.BijOn (wt p) (Set.Icc a M) (Set.Icc a M)

variable {a M x b c d e : ℕ} {p : ℕ → ℕ}

theorem big (H : Extension a M p) (u : ℕ) (h : u ∈ Icc a M)
    (hu : M < u+a) : p u=0 := by
  suffices ∀ n v, M-v=n → v ∈ Icc a M → M<v+a → p v=0 from
    this (M-u) u rfl h hu
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro v nv hv vg
    obtain ⟨z,hz,w⟩ := H.bij.2.2 (show v ∈ Set.Icc a M from mem_Icc.mp hv)
    have hz' : z ∈ Icc a M := mem_Icc.mpr hz
    have hp := H.parent z hz'
    have za := hz.1
    have zm := hz.2
    have va := (mem_Icc.mp hv).1
    have vm := (mem_Icc.mp hv).2
    have := H.pos
    unfold wt gap at w
    by_cases l : v<z
    · have h0 := ih (M-z) (by omega) z rfl hz' (by omega)
      omega
    · have eq : z=v := by omega
      subst z; omega

-- A high demand v has a preimage z either above v, equal to v
-- with old parent 0, or small with parent z+v.
theorem source (H : Extension a M p) (v : ℕ) (h : a≤v) (g : v≤M) :
    ∃ z, a≤z ∧ z≤M ∧ p z≤M ∧ (p z+v=z ∨ z+v=p z) ∧
      (M<z+a → p z=0) := by
  obtain ⟨z,hz,w⟩ := H.bij.2.2 (show v ∈ Set.Icc a M from ⟨h,g⟩)
  have Z : z ∈ Icc a M := mem_Icc.mpr hz
  refine ⟨z,hz.1,hz.2,H.parent _ Z,?_,big H z Z⟩
  unfold wt gap at w
  omega

def Reach (a : ℕ) (p : ℕ → ℕ) : Prop :=
  ∀ u, a ≤ u → ∃ i : ℕ, (p^[i]) u < a


#check big
#print axioms big
#check source
#print axioms source
end PathFive

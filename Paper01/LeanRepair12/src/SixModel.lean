import Std
namespace SixStd
def gap (u v : Nat) := u-v+(v-u)
def wt (p : Nat → Nat) (u : Nat) := gap u (p u)

structure Extension (a M : Nat) (p : Nat → Nat) : Prop where
  pos : 2 ≤ a
  parent : ∀ u, (a ≤ u ∧ u ≤ M) → p u ≤ M
  maps : ∀ u, (a ≤ u ∧ u ≤ M) → a ≤ wt p u ∧ wt p u ≤ M
  inj : ∀ u v, (a ≤ u ∧ u ≤ M) → (a ≤ v ∧ v ≤ M) → wt p u = wt p v → u = v
  surj : ∀ y, (a ≤ y ∧ y ≤ M) → ∃ z, (a ≤ z ∧ z ≤ M) ∧ wt p z = y

def walk (p : Nat → Nat) (u : Nat) : Nat → Nat
  | 0 => u
  | i+1 => walk p (p u) i

def Reach (a : Nat) (p : Nat → Nat) : Prop :=
  ∀ u, a ≤ u → ∃ i : Nat, walk p u i < a

structure Chain (a M l : Nat) (p v : Nat → Nat) : Prop where
  mem : ∀ i, i ≤ l+1 → a ≤ v i ∧ v i ≤ M
  inj : ∀ i j, i ≤ l+1 → j ≤ l+1 → v i = v j → i = j
  root : p (v 0) = 0
  step : ∀ i, i ≤ l → p (v (i+1)) = v i

def CanGrow (m r k : Nat) : Prop :=
  ∃ p v, Extension (m+1) (m+r) p ∧ Reach (m+1) p ∧
    2 ≤ k ∧ Chain (m+1) (m+r) (k-2) p v


end SixStd

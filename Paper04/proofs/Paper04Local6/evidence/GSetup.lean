import GImports
namespace Displacement
set_option maxHeartbeats 30000000
set_option maxRecDepth 12000
abbrev Ed := Int × Int
abbrev Region := Int → Prop
def dropAt (R : Region) (a b : Int) : Region := fun x => R x ∧ x≠a ∧ x≠b

-- Each pair of consecutive entries realizes +d and -d. The second edge is
-- parametrised by its smaller endpoint y, so it is (y+d,y).
def pair (d x y : Int) (es : List Ed) := (x,x+d)::(y+d,y)::es
def admissible (R C : Region) (d x y : Int) : Prop :=
  R x ∧ C (x+d) ∧ R (y+d) ∧ C y ∧ x≠y+d ∧ x+d≠y

def real (R C : Region) : List Int → List Ed → Prop
  | [], es => es=[] ∧ (∀ u, ¬R u) ∧ (∀ u, ¬C u)
  | d::ds, es => ∃ x y tail, admissible R C d x y ∧
    es=pair d x y tail ∧
    real (dropAt R x (y+d)) (dropAt C (x+d) y) ds tail

def missing (f : List Ed) : List Ed → Nat
  | [] => 0
  | z::e => (if z ∈ f then 0 else 1) + missing f e

theorem missBound (f e : List Ed) : missing f e ≤ e.length := by
  induction e with
  | nil => exact Nat.le_refl 0
  | cons z e ih =>
    rw [missing,List.length_cons]
    split <;> omega


-- The size of the core is 2*h; coordinates can be translated by k.
structure Data where
  h : ℤ
  large : 2 ≤ h
  A : List ℤ
  size : (A.length : ℤ) = h
  cap : ∀ d ∈ A, 0 < d ∧ d < 2*h


end Displacement

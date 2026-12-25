import Std
namespace DeficitTwoFull
set_option maxRecDepth 16000
set_option maxHeartbeats 60000000
abbrev Ed := Int × Int
abbrev Region := Int → Prop
def dropAt (R : Region) (a b : Int) : Region := fun x => R x ∧ x≠a ∧ x≠b

-- Each pair of consecutive entries realizes +d and -d. The second edge is
-- parametrised by its smaller endpoint y, so it is (y+d,y).
def pair (d x y : Int) (es : List Ed) := (x,x+d)::(y+d,y)::es
def admissible (R C : Region) (d x y : Int) : Prop :=
  R x ∧ C (x+d) ∧ R (y+d) ∧ C y ∧ x≠y+d ∧ x+d≠y

def real (R C : Region) : List Int → List Ed → Prop
  | [], es => es=[]
  | d::ds, es => ∃ x y tail, admissible R C d x y ∧
    es=pair d x y tail ∧
    real (dropAt R x (y+d)) (dropAt C (x+d) y) ds tail

def box (k : Nat) : Region := fun x => -(k:Int)≤x ∧ x≤7+(k:Int)
def reg (k : Nat) (i j : Bool) : Region := fun x =>
  (2-(k:Int)≤x ∧ x≤5+(k:Int)) ∨ x=(if i then 0 else 1)-(k:Int) ∨
  x=(if j then 7 else 6)+(k:Int)
def remD : Nat → List Int
  | 0 => [4,2,2]
  | k+1 => (2*(k:Int)+7)::remD k
def weights (k : Nat) := (2*(k:Int)+6)::remD k
def vertex (k : Nat) (es : List Ed) := real (box k) (box k) (weights k) es
def rest (k : Nat) (i j : Bool) (es : List Ed) :=
  real (reg k i j) (reg k (!j) (!i)) (remD k) es

def first (k : Nat) (i : Bool) : Int := (if i then 1 else 0)-(k:Int)
def later (k : Nat) (i : Bool) : Int := (if i then 0 else 2)-((k:Int)+1)

theorem start (k : Nat) (es : List Ed) :
    vertex k es ↔ ∃ i j tail, es=pair (2*(k:Int)+6) (first k i) (first k (!j)) tail ∧
    rest k i j tail := by
  let d := 2*(k:Int)+6
  have trim (i j : Bool) :
      dropAt (box k) (first k i) (first k (!j)+d) = reg k i j ∧
      dropAt (box k) (first k i+d) (first k (!j)) = reg k (!j) (!i) := by
    cases i <;> cases j <;> constructor <;> funext z <;> apply propext <;>
      simp [dropAt,box,reg,first,d] <;> omega
  unfold vertex weights
  rw [real]
  constructor
  · rintro ⟨x,y,t,A,E,H⟩
    unfold admissible box at A
    obtain ⟨i,hi⟩ : ∃ i, x=first k i := by
      by_cases a : x= -(k:Int)
      · exact ⟨false,by simp [first] <;> omega⟩
      · exact ⟨true,by simp [first] <;> omega⟩
    obtain ⟨j,hj⟩ : ∃ j, y=first k (!j) := by
      by_cases a : y= -(k:Int)
      · exact ⟨true,by simp [first] <;> omega⟩
      · exact ⟨false,by simp [first] <;> omega⟩
    subst x; subst y
    refine ⟨i,j,t,E,?_⟩
    rw [(trim i j).1,(trim i j).2] at H
    exact H
  · rintro ⟨i,j,t,E,H⟩
    refine ⟨first k i,first k (!j),t,?_,E,?_⟩
    · cases i <;> cases j <;> simp [admissible,box,first] <;> omega
    · rw [(trim i j).1,(trim i j).2]; exact H


end DeficitTwoFull

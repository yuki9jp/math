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

theorem peel (k : Nat) (i j : Bool) (es : List Ed) :
    rest (k+1) i j es ↔ ∃ t, es=pair (2*(k:Int)+7) (later k i) (later k (!j)) t ∧
    rest k (!i) (!j) t := by
  let d := 2*(k:Int)+7
  have trim :
      dropAt (reg (k+1) i j) (later k i) (later k (!j)+d) = reg k (!i) (!j) ∧
      dropAt (reg (k+1) (!j) (!i)) (later k i+d) (later k (!j)) = reg k (!(!j)) (!(!i)) := by
    cases i <;> cases j <;> constructor <;> funext z <;> apply propext <;>
      simp [dropAt,reg,later,d] <;> omega
  unfold rest
  rw [remD,real]
  constructor
  · rintro ⟨x,y,t,A,E,H⟩
    have hx : x=later k i ∧ y=later k (!j) := by
      cases i <;> cases j <;> simp [admissible,reg,later] at A ⊢ <;> omega
    obtain ⟨rfl,rfl⟩ := hx
    rw [trim.1,trim.2] at H
    exact ⟨t,E,H⟩
  · rintro ⟨t,E,H⟩
    refine ⟨later k i,later k (!j),t,?_,E,?_⟩
    · cases i <;> cases j <;> simp [admissible,reg,later] <;> omega
    · rw [trim.1,trim.2]; exact H

-- The small central assignment has three positive and three negative edges.
def core (i j : Bool) (a b c d e f : Int) :=
  let R := reg 0 i j
  let C := reg 0 (!j) (!i)
  let S := dropAt R a (b+4)
  let T := dropAt C (a+4) b
  admissible R C 4 a b ∧ admissible S T 2 c d ∧
    admissible (dropAt S c (d+2)) (dropAt T (c+2) d) 2 e f

theorem endCase (i j : Bool) (es : List Ed) :
    rest 0 i j es ↔ ∃ a b c d e f, core i j a b c d e f ∧
      es=pair 4 a b (pair 2 c d (pair 2 e f [])) := by
  unfold rest
  simp only [remD,real]
  constructor
  · rintro ⟨a,b,t,A,rfl,c,d,u,B,rfl,e,f,v,H,rfl,rfl⟩
    exact ⟨a,b,c,d,e,f,⟨A,B,H⟩,rfl⟩
  · rintro ⟨a,b,c,d,e,f,⟨A,B,H⟩,rfl⟩
    exact ⟨a,b,_,A,rfl,c,d,_,B,rfl,e,f,[],H,rfl,rfl⟩

theorem choices00 (es : List Ed) (H : rest 0 false false es) :
    False := by
  obtain ⟨a,b,c,d,e,f,K,rfl⟩ := (endCase _ _ _).mp H
  have ha : a = 1 ∨ a = 3 := by
    have p0 := K.1.1
    have p1 := K.1.2.1
    clear K
    simp [reg, dropAt] at p0 p1 <;> omega
  rcases ha with rfl | rfl
  · have hb : b = 0 ∨ b = 2 := by
      have p0 := K.1.2.2.1
      have p1 := K.1.2.2.2.1
      have p2 := K.1.2.2.2.2.1
      have p3 := K.1.2.2.2.2.2
      clear K
      simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
    rcases hb with rfl | rfl
    · have hc : c = 2 ∨ c = 5 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 3 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
      · have hd : d = 4 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
    · have hc : c = 2 ∨ c = 5 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 3 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
      · have hd : d = 0 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
  · have hb : b = 0 ∨ b = 2 := by
      have p0 := K.1.2.2.1
      have p1 := K.1.2.2.2.1
      have p2 := K.1.2.2.2.2.1
      have p3 := K.1.2.2.2.2.2
      clear K
      simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
    rcases hb with rfl | rfl
    · have hc : c = 1 ∨ c = 2 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 4 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
      · have hd : d = 3 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
    · have hc : c = 1 ∨ c = 2 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 0 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
      · have hd : d = 3 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim

theorem choices01 (es : List Ed) (H : rest 0 false true es) :
    es=pair 4 1 3 (pair 2 2 1 (pair 2 5 2 [])) ∨
    es=pair 4 1 3 (pair 2 2 2 (pair 2 5 1 [])) ∨
    es=pair 4 1 3 (pair 2 5 1 (pair 2 2 2 [])) ∨
    es=pair 4 1 3 (pair 2 5 2 (pair 2 2 1 [])) ∨
    es=pair 4 3 1 (pair 2 1 2 (pair 2 2 5 [])) ∨
    es=pair 4 3 1 (pair 2 1 5 (pair 2 2 2 [])) ∨
    es=pair 4 3 1 (pair 2 2 2 (pair 2 1 5 [])) ∨
    es=pair 4 3 1 (pair 2 2 5 (pair 2 1 2 [])) := by
  obtain ⟨a,b,c,d,e,f,K,rfl⟩ := (endCase _ _ _).mp H
  have ha : a = 1 ∨ a = 3 := by
    have p0 := K.1.1
    have p1 := K.1.2.1
    clear K
    simp [reg, dropAt] at p0 p1 <;> omega
  rcases ha with rfl | rfl
  · have hb : b = 1 ∨ b = 3 := by
      have p0 := K.1.2.2.1
      have p1 := K.1.2.2.2.1
      have p2 := K.1.2.2.2.2.1
      have p3 := K.1.2.2.2.2.2
      clear K
      simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
    rcases hb with rfl | rfl
    · have hc : c = 2 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl
      · have hd : d = 2 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
    · have hc : c = 2 ∨ c = 5 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 1 ∨ d = 2 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 5 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 2 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inl rfl
        · have he : e = 5 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 1 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inl rfl)
      · have hd : d = 1 ∨ d = 2 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 2 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 2 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inl rfl))
        · have he : e = 2 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 1 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
  · have hb : b = 1 ∨ b = 3 := by
      have p0 := K.1.2.2.1
      have p1 := K.1.2.2.2.1
      have p2 := K.1.2.2.2.2.1
      have p3 := K.1.2.2.2.2.2
      clear K
      simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
    rcases hb with rfl | rfl
    · have hc : c = 1 ∨ c = 2 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 2 ∨ d = 5 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 2 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 5 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
        · have he : e = 2 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 2 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))
      · have hd : d = 2 ∨ d = 5 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 1 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 5 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))
        · have he : e = 1 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 2 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (rfl)))))))
    · have hc : c = 2 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl
      · have hd : d = 2 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim

theorem choices10 (es : List Ed) (H : rest 0 true false es) :
    es=pair 4 0 2 (pair 2 3 0 (pair 2 4 3 [])) ∨
    es=pair 4 0 2 (pair 2 3 3 (pair 2 4 0 [])) ∨
    es=pair 4 0 2 (pair 2 4 0 (pair 2 3 3 [])) ∨
    es=pair 4 0 2 (pair 2 4 3 (pair 2 3 0 [])) ∨
    es=pair 4 2 0 (pair 2 0 3 (pair 2 3 4 [])) ∨
    es=pair 4 2 0 (pair 2 0 4 (pair 2 3 3 [])) ∨
    es=pair 4 2 0 (pair 2 3 3 (pair 2 0 4 [])) ∨
    es=pair 4 2 0 (pair 2 3 4 (pair 2 0 3 [])) := by
  obtain ⟨a,b,c,d,e,f,K,rfl⟩ := (endCase _ _ _).mp H
  have ha : a = 0 ∨ a = 2 := by
    have p0 := K.1.1
    have p1 := K.1.2.1
    clear K
    simp [reg, dropAt] at p0 p1 <;> omega
  rcases ha with rfl | rfl
  · have hb : b = 0 ∨ b = 2 := by
      have p0 := K.1.2.2.1
      have p1 := K.1.2.2.2.1
      have p2 := K.1.2.2.2.2.1
      have p3 := K.1.2.2.2.2.2
      clear K
      simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
    rcases hb with rfl | rfl
    · have hc : c = 3 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl
      · have hd : d = 3 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
    · have hc : c = 3 ∨ c = 4 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 0 ∨ d = 3 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 4 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 3 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inl rfl
        · have he : e = 4 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 0 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inl rfl)
      · have hd : d = 0 ∨ d = 3 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 3 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 3 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inl rfl))
        · have he : e = 3 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 0 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
  · have hb : b = 0 ∨ b = 2 := by
      have p0 := K.1.2.2.1
      have p1 := K.1.2.2.2.1
      have p2 := K.1.2.2.2.2.1
      have p3 := K.1.2.2.2.2.2
      clear K
      simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
    rcases hb with rfl | rfl
    · have hc : c = 0 ∨ c = 3 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 3 ∨ d = 4 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 3 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 4 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
        · have he : e = 3 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 3 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))
      · have hd : d = 3 ∨ d = 4 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 0 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 4 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))
        · have he : e = 0 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 3 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (rfl)))))))
    · have hc : c = 3 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl
      · have hd : d = 3 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim

theorem choices11 (es : List Ed) (H : rest 0 true true es) :
    False := by
  obtain ⟨a,b,c,d,e,f,K,rfl⟩ := (endCase _ _ _).mp H
  have ha : a = 0 ∨ a = 2 := by
    have p0 := K.1.1
    have p1 := K.1.2.1
    clear K
    simp [reg, dropAt] at p0 p1 <;> omega
  rcases ha with rfl | rfl
  · have hb : b = 1 ∨ b = 3 := by
      have p0 := K.1.2.2.1
      have p1 := K.1.2.2.2.1
      have p2 := K.1.2.2.2.2.1
      have p3 := K.1.2.2.2.2.2
      clear K
      simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
    rcases hb with rfl | rfl
    · have hc : c = 3 ∨ c = 4 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 2 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
      · have hd : d = 5 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
    · have hc : c = 3 ∨ c = 4 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 2 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
      · have hd : d = 1 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
  · have hb : b = 1 ∨ b = 3 := by
      have p0 := K.1.2.2.1
      have p1 := K.1.2.2.2.1
      have p2 := K.1.2.2.2.2.1
      have p3 := K.1.2.2.2.2.2
      clear K
      simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
    rcases hb with rfl | rfl
    · have hc : c = 0 ∨ c = 3 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 5 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
      · have hd : d = 2 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
    · have hc : c = 0 ∨ c = 3 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 1 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
      · have hd : d = 2 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim

theorem baseDifferent (i j : Bool) {es : List Ed} (H : rest 0 i j es) : j=(!i) := by
  cases i <;> cases j
  · exact False.elim (choices00 _ H)
  · rfl
  · rfl
  · exact False.elim (choices11 _ H)

theorem baseSeparate (e f : List Ed) (A : rest 0 false true e) (B : rest 0 true false f)
    (z : Ed) (hz : z ∈ e) (hw : z ∈ f) : False := by
  let good : Ed → Bool := fun z => decide (z ∈ ([(1,3),(2,4),(3,7),(4,2),(5,1),(7,5),
    (1,5),(3,1),(5,7),(7,3)] : List Ed))
  have X : ∀ x ∈ e, good x=true := by
    rcases choices01 _ A with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp [pair,good]
  have Y : ∀ x ∈ f, good x=false := by
    rcases choices10 _ B with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp [pair,good]
  exact Bool.noConfusion ((X z hz).symm.trans (Y z hw))

theorem baseExists (i : Bool) : ∃ es, rest 0 i (!i) es := by
  cases i
  · refine ⟨pair 4 1 3 (pair 2 2 1 (pair 2 5 2 [])), (endCase _ _ _).mpr ⟨1,3,2,1,5,2,?_,rfl⟩⟩
    simp [core,admissible,reg,dropAt]
  · refine ⟨pair 4 0 2 (pair 2 3 0 (pair 2 4 3 [])), (endCase _ _ _).mpr ⟨0,2,3,0,4,3,?_,rfl⟩⟩
    simp [core,admissible,reg,dropAt]

theorem opposite (k : Nat) (i j : Bool) {es : List Ed} (H : rest k i j es) : j=(!i) := by
  induction k generalizing i j es with
  | zero => exact baseDifferent i j H
  | succ k ih =>
    obtain ⟨t,_,T⟩ := (peel _ _ _ _).mp H
    have h := ih _ _ T
    cases i <;> cases j
    · exact Bool.noConfusion h
    · rfl
    · rfl
    · exact Bool.noConfusion h

theorem existsRest (k : Nat) (i : Bool) : ∃ es, rest k i (!i) es := by
  induction k generalizing i with
  | zero => exact baseExists i
  | succ k ih =>
    obtain ⟨t,T⟩ := ih (!i)
    exact ⟨_,(peel _ _ _ _).mpr ⟨t,rfl,T⟩⟩

theorem bound (k : Nat) (i j : Bool) (es : List Ed) (H : rest k i j es)
    (z : Ed) (hz : z ∈ es) : -(2*(k:Int)+5) ≤ z.2-z.1 ∧ z.2-z.1 ≤ 2*(k:Int)+5 := by
  induction k generalizing i j es with
  | zero =>
    obtain ⟨a,b,c,d,e,f,_,rfl⟩ := (endCase _ _ _).mp H
    simp only [pair,List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl|rfl|rfl|rfl|rfl|rfl <;> simp <;> omega
  | succ k ih =>
    obtain ⟨t,rfl,T⟩ := (peel _ _ _ _).mp H
    simp only [pair,List.mem_cons] at hz
    rcases hz with rfl|rfl|h
    · simp <;> omega
    · simp <;> omega
    · have := ih _ _ _ T h; omega

theorem separateStep (d a b : Int) (hd : 0<d) (ne : a≠b)
    (e f : List Ed) (z : Ed)
    (A : z ∈ e → -d<z.2-z.1 ∧ z.2-z.1<d)
    (B : z ∈ f → -d<z.2-z.1 ∧ z.2-z.1<d)
    (H : z ∈ e → z ∈ f → False)
    (he : z ∈ pair d a a e) (hf : z ∈ pair d b b f) : False := by
  simp only [pair,List.mem_cons] at he hf
  rcases he with rfl|rfl|u
  · rcases hf with h|h|h
    · exact ne (congrArg Prod.fst h)
    · have hx := congrArg Prod.fst h
      have hy := congrArg Prod.snd h
      change a = b+d at hx
      change a+d = b at hy
      omega
    · have := B h; simp at this <;> omega
  · rcases hf with h|h|h
    · have hx := congrArg Prod.fst h
      have hy := congrArg Prod.snd h
      change a+d = b at hx
      change a = b+d at hy
      omega
    · exact ne (congrArg Prod.snd h)
    · have := B h; simp at this <;> omega
  · have h := A u
    rcases hf with rfl|rfl|v
    · simp at h <;> omega
    · simp at h <;> omega
    · exact H u v

theorem separated (k : Nat) (e f : List Ed) (A : rest k false true e)
    (B : rest k true false f) (z : Ed) (he : z ∈ e) (hf : z ∈ f) : False := by
  induction k generalizing e f with
  | zero => exact baseSeparate e f A B z he hf
  | succ k ih =>
    obtain ⟨t,rfl,T⟩ := (peel _ _ _ _).mp A
    obtain ⟨u,rfl,U⟩ := (peel _ _ _ _).mp B
    refine separateStep (2*(k:Int)+7) (later k false) (later k true) (by omega)
      (by simp [later] <;> omega) t u z ?_ ?_ ?_ he hf
    · intro h; have := bound _ _ _ _ T z h; omega
    · intro h; have := bound _ _ _ _ U z h; omega
    · exact fun ht hu => ih u t U T hu ht

def side (k : Nat) (i : Bool) (e : List Ed) :=
  ∃ t, e=pair (2*(k:Int)+6) (first k i) (first k i) t ∧ rest k i (!i) t

theorem partition (k : Nat) (e : List Ed) :
    vertex k e ↔ side k false e ∨ side k true e := by
  rw [start]
  constructor
  · rintro ⟨i,j,t,E,T⟩
    have hj := opposite _ _ _ T
    subst j
    cases i
    · exact Or.inl ⟨t,E,T⟩
    · exact Or.inr ⟨t,E,T⟩
  · rintro (⟨t,E,T⟩|⟨t,E,T⟩)
    · exact ⟨false,true,t,E,T⟩
    · exact ⟨true,false,t,E,T⟩

theorem both (k : Nat) (i : Bool) : ∃ e, side k i e := by
  obtain ⟨t,T⟩ := existsRest k i
  exact ⟨_,t,rfl,T⟩

theorem noOverlap (k : Nat) (e f : List Ed) (A : side k false e) (B : side k true f)
    (z : Ed) (he : z ∈ e) (hf : z ∈ f) : False := by
  obtain ⟨t,rfl,T⟩ := A
  obtain ⟨u,rfl,U⟩ := B
  refine separateStep (2*(k:Int)+6) (first k false) (first k true) (by omega)
    (by simp [first] <;> omega) t u z ?_ ?_ (separated k t u T U z) he hf
  · intro h; have := bound _ _ _ _ T z h; omega
  · intro h; have := bound _ _ _ _ U z h; omega

-- A sub-full Hamming move must preserve some ordered pair.
inductive Walk (k : Nat) (e : List Ed) : List Ed → Prop
  | refl : Walk k e e
  | step {f g : List Ed} : Walk k e f → vertex k g →
      (∃ z, z ∈ f ∧ z ∈ g) → Walk k e g

theorem disconnected (k : Nat) :
    ∃ e f, vertex k e ∧ vertex k f ∧ ¬Walk k e f := by
  obtain ⟨e,E⟩ := both k false
  obtain ⟨f,F⟩ := both k true
  refine ⟨e,f,(partition k e).mpr (.inl E),(partition k f).mpr (.inr F),?_⟩
  have stay (g : List Ed) (w : Walk k e g) : side k false g := by
    induction w with
    | refl => exact E
    | step _ V Z ih =>
      rcases (partition k _).mp V with h|h
      · exact h
      · obtain ⟨z,hz,uz⟩ := Z
        exact False.elim (noOverlap k _ _ ih h z hz uz)
  intro w
  have h := stay f w
  have mem : ∃ z, z ∈ f := by
    obtain ⟨t,eq,T⟩ := F
    rw [eq]; unfold pair
    exact ⟨_,List.mem_cons_self ..⟩
  obtain ⟨z,hz⟩ := mem
  exact noOverlap k f f h F z hz hz

theorem deficit (k : Nat) :
    (weights k).length=k+4 ∧ (weights k).sum+2=((k:Int)+4)*((k:Int)+4) := by
  have aux : (remD k).length=k+3 ∧ (remD k).sum+1=((k:Int)+3)*((k:Int)+3) := by
    induction k with
    | zero => decide
    | succ k ih =>
      simp only [remD,List.length_cons,List.sum_cons,show ((k+1 : Nat):Int)=(k:Int)+1 by omega]
      rw [show ((k:Int)+1+3)=((k:Int)+3)+1 by omega,Int.add_mul,Int.mul_add]
      simp only [Int.one_mul,Int.mul_one]
      omega
  simp only [weights,List.length_cons,List.sum_cons]
  rw [show ((k:Int)+4)=((k:Int)+3)+1 by omega,Int.add_mul,Int.mul_add]
  simp only [Int.one_mul,Int.mul_one]
  omega


-- The edge list may be ordered in several ways when displacements repeat.
-- Missing directed pairs count exactly the positions with different images.
def missing (f : List Ed) : List Ed → Nat
  | [] => 0
  | z::e => (if z ∈ f then 0 else 1) + missing f e

theorem missBound (f e : List Ed) : missing f e ≤ e.length := by
  induction e with
  | nil => exact Nat.le_refl 0
  | cons z e ih =>
    rw [missing,List.length_cons]
    split <;> omega

theorem missCommon (f e : List Ed) (h : missing f e < e.length) :
    ∃ z, z ∈ e ∧ z ∈ f := by
  induction e with
  | nil => simp at h
  | cons z e ih =>
    by_cases hz : z ∈ f
    · exact ⟨z,List.mem_cons_self ..,hz⟩
    · rw [missing,if_neg hz,List.length_cons] at h
      obtain ⟨w,hw,hf⟩ := ih (by omega)
      exact ⟨w,List.mem_cons_of_mem _ hw,hf⟩

theorem width (ds : List Int) (R C : Region) (e : List Ed) (h : real R C ds e) :
    e.length=2*ds.length := by
  induction ds generalizing R C e with
  | nil => rw [real] at h; subst e; rfl
  | cons d ds ih =>
    rw [real] at h
    obtain ⟨x,y,t,_,rfl,H⟩ := h
    have ht := ih _ _ _ H
    simp only [pair,List.length_cons]
    omega

inductive Route (k : Nat) (ds : List Int) (r : Nat) (e : List Ed) : List Ed → Prop
  | refl : Route k ds r e e
  | step {f g : List Ed} : Route k ds r e f →
      real (box k) (box k) ds g → missing g f ≤ r → Route k ds r e g

def connectsAll (k r : Nat) : Prop :=
  ∀ ds : List Int, ds.length=k+4 → ds.sum+2=((k:Int)+4)*((k:Int)+4) →
    (∀ d ∈ ds, 0<d) → ∀ e f, real (box k) (box k) ds e →
      real (box k) (box k) ds f → Route k ds r e f

theorem positive (k : Nat) : ∀ d ∈ weights k, 0<d := by
  have H : ∀ d ∈ remD k, 0<d := by
    induction k with
    | zero => simp [remD]
    | succ k ih =>
      intro d hd
      rw [remD] at hd
      rcases List.mem_cons.mp hd with rfl|h
      · omega
      · exact ih d h
  intro d hd
  unfold weights at hd
  rcases List.mem_cons.mp hd with rfl|h
  · omega
  · exact H d h

theorem routeWalk (k r : Nat) (hr : r<2*k+8) (e f : List Ed)
    (he : vertex k e) (H : Route k (weights k) r e f) :
    vertex k f ∧ Walk k e f := by
  induction H with
  | refl => exact ⟨he,.refl⟩
  | @step f g _ hg hm ih =>
    have hf := width (weights k) (box k) (box k) f ih.1
    have sz := (deficit k).1
    exact ⟨hg,.step ih.2 hg (missCommon g f (by omega))⟩

-- Sharp universal Hamming threshold over every symmetric displacement
-- multiset of deficit two, expressed using signed edge pairs.
theorem threshold (k r : Nat) : connectsAll k r ↔ 2*k+8≤r := by
  constructor
  · intro H
    by_cases h : r<2*k+8
    · obtain ⟨e,f,E,F,X⟩ := disconnected k
      have R := H (weights k) (deficit k).1 (deficit k).2 (positive k) e f E F
      exact False.elim (X (routeWalk k r h e f E R).2)
    · omega
  · intro h ds len _ _ e f E F
    have sz := width ds _ _ e E
    have b := missBound f e
    exact .step .refl F (by omega)

#check width
#print axioms width
#check threshold
#print axioms threshold

#check deficit
#print axioms deficit
#check partition
#print axioms partition
#check noOverlap
#print axioms noOverlap
#check disconnected
#print axioms disconnected
end DeficitTwoFull

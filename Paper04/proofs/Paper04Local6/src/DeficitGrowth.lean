import Mathlib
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

namespace Data
variable (P : Data)
def box (k : Nat) : Region := fun x => -(k:Int)≤x ∧ x≤2*P.h+1+(k:Int)
def reg (k : Nat) (i j : Bool) : Region := fun x =>
  (2-(k:Int)≤x ∧ x≤2*P.h-1+(k:Int)) ∨ x=(if i then 0 else 1)-(k:Int) ∨
  x=(if j then 2*P.h+1 else 2*P.h)+(k:Int)
def remD (P : Data) : Nat → List Int
  | 0 => P.A
  | k+1 => (2*(k:Int)+2*P.h+1)::remD P k
def weights (k : Nat) := (2*(k:Int)+2*P.h)::remD P k
def vertex (k : Nat) (es : List Ed) := real (P.box k) (P.box k) (P.weights k) es
def rest (k : Nat) (i j : Bool) (es : List Ed) :=
  real (P.reg k i j) (P.reg k (!j) (!i)) (P.remD k) es

def first (k : Nat) (i : Bool) : Int := (if i then 1 else 0)-(k:Int)
def later (k : Nat) (i : Bool) : Int := (if i then 0 else 2)-((k:Int)+1)

theorem start (k : Nat) (es : List Ed) :
    P.vertex k es ↔ ∃ i j tail, es=pair (2*(k:Int)+2*P.h) (first k i) (first k (!j)) tail ∧
    P.rest k i j tail := by
  have hh := P.large
  let d : ℤ := 2*(k:Int)+2*P.h
  have trim (i j : Bool) :
      dropAt (P.box k) (first k i) (first k (!j)+d) = P.reg k i j ∧
      dropAt (P.box k) (first k i+d) (first k (!j)) = P.reg k (!j) (!i) := by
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
    P.rest (k+1) i j es ↔ ∃ t, es=pair (2*(k:Int)+2*P.h+1) (later k i) (later k (!j)) t ∧
    P.rest k (!i) (!j) t := by
  have hh := P.large
  let d : ℤ := 2*(k:Int)+2*P.h+1
  have trim :
      dropAt (P.reg (k+1) i j) (later k i) (later k (!j)+d) = P.reg k (!i) (!j) ∧
      dropAt (P.reg (k+1) (!j) (!i)) (later k i+d) (later k (!j)) = P.reg k (!(!j)) (!(!i)) := by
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



-- If straight is true j=i; otherwise j is the other bit.
def other (straight i : Bool) := if straight then i else !i
def Seed (straight : Bool) : Prop :=
  ∀ i j, (∃ e, P.rest 0 i j e) ↔ j = other straight i

theorem extendSeed {s : Bool} (H : P.Seed s) (k : ℕ) (i j : Bool) :
    (∃ e, P.rest k i j e) ↔ j = other s i := by
  induction k generalizing i j with
  | zero => exact H _ _
  | succ k ih =>
    have eq : (∃ e, P.rest (k+1) i j e) ↔ ∃ t, P.rest k (!i) (!j) t := by
      constructor
      · rintro ⟨e,h⟩
        obtain ⟨t,_,ht⟩ := (P.peel k i j e).mp h
        exact ⟨t,ht⟩
      · rintro ⟨t,ht⟩
        exact ⟨_,(P.peel k i j _).mpr ⟨t,rfl,ht⟩⟩
    rw [eq,ih]
    cases s <;> cases i <;> cases j <;> decide

theorem remCap (k : ℕ) : ∀ d ∈ P.remD k, 0<d ∧ d < 2*(k:ℤ)+2*P.h := by
  have h := P.large
  induction k with
  | zero => simpa [remD] using P.cap
  | succ k ih =>
    intro d hd
    rw [remD,List.mem_cons] at hd
    rcases hd with rfl|hd
    · omega
    · have := ih d hd; omega

theorem bounded {D : List ℤ} {e : List Ed} {R C : Region} {m : ℤ}
    (B : ∀ d ∈ D, 0<d ∧ d<m) (H : real R C D e) (z : Ed) (hz : z ∈ e) :
    -m<z.2-z.1 ∧ z.2-z.1<m := by
  induction D generalizing R C e with
  | nil => rw [real] at H; simp [H.1] at hz
  | cons d ds ih =>
    rw [real] at H
    obtain ⟨x,y,t,_,rfl,T⟩ := H
    have bd := B d (by simp)
    simp only [pair,List.mem_cons] at hz
    rcases hz with rfl|rfl|h
    · dsimp <;> omega
    · dsimp <;> omega
    · exact ih (fun u hu => B u (List.mem_cons_of_mem d hu)) T h

theorem skip (d a b : ℤ) (e f : List Ed)
    (A : ∀ z ∈ e, -d<z.2-z.1 ∧ z.2-z.1<d) :
    missing (pair d a b f) e = missing f e := by
  induction e with
  | nil => rfl
  | cons z e ih =>
    have hz := A z (by simp)
    have h1 : z ≠ (a,a+d) := by rintro rfl; simp at hz <;> omega
    have h2 : z ≠ (b+d,b) := by rintro rfl; simp at hz <;> omega
    rw [missing,missing,ih (fun u hu => A u (List.mem_cons_of_mem z hu))]
    simp [pair,h1,h2]

theorem two (d a b c l : ℤ) (e f : List Ed) (hd : 0<d) (ac : a≠c) (bl : b≠l)
    (A : ∀ z ∈ e, -d<z.2-z.1 ∧ z.2-z.1<d)
    (B : ∀ z ∈ f, -d<z.2-z.1 ∧ z.2-z.1<d) :
    missing (pair d c l f) (pair d a b e) = 2+missing f e := by
  have one : (a,a+d) ∉ pair d c l f := by
    simp only [pair,List.mem_cons,Prod.mk.injEq]
    rintro (p|p|p)
    · omega
    · omega
    · have := B _ p; dsimp at this; omega
  have neg : (b+d,b) ∉ pair d c l f := by
    simp only [pair,List.mem_cons,Prod.mk.injEq]
    rintro (p|p|p)
    · omega
    · omega
    · have := B _ p; dsimp at this; omega
  change missing _ ((a,a+d)::(b+d,b)::e) = _
  rw [missing,if_neg one,missing,if_neg neg,skip d c l e f A]
  omega

lemma coverage {R C : Region} {D : List ℤ} {e : List Ed} (H : real R C D e) :
    (∀ x, R x ↔ ∃ z ∈ e, z.1=x) ∧ (∀ x, C x ↔ ∃ z ∈ e, z.2=x) := by
  induction D generalizing R C e with
  | nil =>
    rw [real] at H
    simp [H.1,H.2.1,H.2.2]
  | cons d ds ih =>
    rw [real] at H
    obtain ⟨a,b,t,⟨ra,ca,rb,cb,_,_⟩,rfl,T⟩ := H
    obtain ⟨u,v⟩ := ih T
    constructor
    · intro x
      constructor
      · intro h
        by_cases f : x=a
        · exact ⟨(a,a+d),by simp [pair],f.symm⟩
        by_cases g : x=b+d
        · exact ⟨(b+d,b),by simp [pair],g.symm⟩
        obtain ⟨z,hz,e⟩ := (u x).mp ⟨h,f,g⟩
        exact ⟨z,by simp [pair,hz],e⟩
      · rintro ⟨z,hz,rfl⟩
        simp only [pair,List.mem_cons] at hz
        rcases hz with rfl|rfl|m
        · exact ra
        · exact rb
        · exact ((u _).mpr ⟨z,m,rfl⟩).1
    · intro x
      constructor
      · intro h
        by_cases f : x=a+d
        · exact ⟨(a,a+d),by simp [pair],f.symm⟩
        by_cases g : x=b
        · exact ⟨(b+d,b),by simp [pair],g.symm⟩
        obtain ⟨z,hz,e⟩ := (v x).mp ⟨h,f,g⟩
        exact ⟨z,by simp [pair,hz],e⟩
      · rintro ⟨z,hz,rfl⟩
        simp only [pair,List.mem_cons] at hz
        rcases hz with rfl|rfl|m
        · exact ca
        · exact cb
        · exact ((v _).mpr ⟨z,m,rfl⟩).1

lemma countMissing (e f : List Ed) :
    (e.toFinset \ f.toFinset).card ≤ missing f e := by
  induction e with
  | nil => simp [missing]
  | cons z e ih =>
    rw [List.toFinset_cons,missing]
    by_cases h : z ∈ f
    · have eq : (insert z e.toFinset \ f.toFinset) = e.toFinset \ f.toFinset := by
        ext y
        by_cases a : y=z
        · subst y; simp [h]
        · simp [a]
      rw [eq,if_pos h]; omega
    · have sub : (insert z e.toFinset \ f.toFinset) ⊆
          insert z (e.toFinset \ f.toFinset) := by
        intro y hy
        simp only [Finset.mem_sdiff,Finset.mem_insert] at hy ⊢
        tauto
      have b := Finset.card_le_card sub
      have c := Finset.card_insert_le z (e.toFinset \ f.toFinset)
      rw [if_neg h]; omega

def gain (i j : Bool) : ℕ := if i=j then 2 else 4

lemma central (i j v w : Bool) (e f : List Ed)
    (I : i≠v) (J : j≠w) (E : P.rest 0 i j e) (F : P.rest 0 v w f) :
    gain i j ≤ missing f e := by
  have hp := P.large
  let a : ℤ := if i then 0 else 1
  let b : ℤ := if j then 2*P.h+1 else 2*P.h
  have ra : P.reg 0 i j a ∧ ¬P.reg 0 v w a := by
    cases i <;> cases v <;> (try contradiction) <;> simp [reg,a] <;> (try split_ifs) <;> omega
  have rb : P.reg 0 i j b ∧ ¬P.reg 0 v w b := by
    cases j <;> cases w <;> (try contradiction) <;> simp [reg,b] <;> (try split_ifs) <;> omega
  have ab : a≠b := by unfold a b; split_ifs <;> omega
  obtain ⟨r,c⟩ := coverage E
  obtain ⟨u,t⟩ := coverage F
  obtain ⟨x,hx,X⟩ := (r a).mp ra.1
  obtain ⟨y,hy,Y⟩ := (r b).mp rb.1
  let S := e.toFinset \ f.toFinset
  have mx : x ∈ S := Finset.mem_sdiff.mpr ⟨List.mem_toFinset.mpr hx,
    fun h => ra.2 ((u a).mpr ⟨x,List.mem_toFinset.mp h,X⟩)⟩
  have my : y ∈ S := Finset.mem_sdiff.mpr ⟨List.mem_toFinset.mpr hy,
    fun h => rb.2 ((u b).mpr ⟨y,List.mem_toFinset.mp h,Y⟩)⟩
  have xy : x≠y := by intro eq; rw [eq] at X; omega
  apply le_trans _ (countMissing e f)
  change gain i j ≤ S.card
  by_cases eq : i=j
  · have sub : ({x,y} : Finset Ed) ⊆ S := by intro u hu; simp only [Finset.mem_insert, Finset.mem_singleton] at hu; rcases hu with rfl | rfl <;> assumption
    have h := Finset.card_le_card sub
    simpa [gain,eq,xy] using h
  have ij : (!j)=i ∧ (!i)=j := by revert eq; cases i <;> cases j <;> decide
  have vw : (!w)=v ∧ (!v)=w := by
    revert I J eq
    cases i <;> cases j <;> cases v <;> cases w <;> decide
  rw [ij.1,ij.2] at c
  rw [vw.1,vw.2] at t
  obtain ⟨z,hz,Z⟩ := (c a).mp ra.1
  obtain ⟨q,hq,Q⟩ := (c b).mp rb.1
  have mz : z ∈ S := Finset.mem_sdiff.mpr ⟨List.mem_toFinset.mpr hz,
    fun h => ra.2 ((t a).mpr ⟨z,List.mem_toFinset.mp h,Z⟩)⟩
  have mq : q ∈ S := Finset.mem_sdiff.mpr ⟨List.mem_toFinset.mpr hq,
    fun h => rb.2 ((t b).mpr ⟨q,List.mem_toFinset.mp h,Q⟩)⟩
  have sep : b-a=2*P.h := by
    unfold a b; split_ifs <;> simp_all <;> omega
  have B (z : Ed) (hz : z ∈ e) :
      z.2≠z.1 ∧ z.2-z.1<2*P.h ∧ z.1-z.2<2*P.h := by
    have h := bounded (P.remCap 0) E z hz
    have neq : ∀ (D : List ℤ) (R C : Region) (es : List Ed),
        (∀ d ∈ D, 0<d) → real R C D es → z ∈ es → z.2≠z.1 := by
      intro D
      induction D with
      | nil => intro R C es _ g m; rw [real] at g; simp [g.1] at m
      | cons d ds ih =>
        intro R C es pos g m
        rw [real] at g
        obtain ⟨l,r',tail,_,rfl,G⟩ := g
        have pd := pos d (by simp)
        simp only [pair,List.mem_cons] at m
        rcases m with h1|h2|h3
        · rw [h1]; dsimp; omega
        · rw [h2]; dsimp; omega
        · exact ih _ _ _ (fun d' hd => pos d' (by simp [hd])) G h3
    exact ⟨neq (P.remD 0) (P.reg 0 i j) (P.reg 0 (!j) (!i)) e (fun d hd => (P.remCap 0 d hd).1) E hz,by omega,by omega⟩
  have bx := B x hx
  have by' := B y hy
  have xz : x≠z := by intro h; rw [← h] at Z; omega
  have xq : x≠q := by intro h; rw [← h] at Q; omega
  have yz : y≠z := by intro h; rw [← h] at Z; omega
  have yq : y≠q := by intro h; rw [← h] at Q; omega
  have zq : z≠q := by intro h; rw [← h] at Q; omega
  have sub : ({x,y,z,q} : Finset Ed) ⊆ S := by intro u hu; simp only [Finset.mem_insert, Finset.mem_singleton] at hu; rcases hu with rfl | rfl | rfl | rfl <;> assumption
  have h := Finset.card_le_card sub
  simpa [gain,eq,xy,xz,xq,yz,yq,zq] using h

theorem far (k : ℕ) (i j v w : Bool) (e f : List Ed)
    (I : i≠v) (J : j≠w) (E : P.rest k i j e) (F : P.rest k v w f) :
    2*k + gain i j ≤ missing f e := by
  have hp := P.large
  induction k generalizing i j v w e f with
  | zero => simpa using P.central i j v w e f I J E F
  | succ k ih =>
    have same : gain (!i) (!j) = gain i j := by cases i <;> cases j <;> decide
    obtain ⟨a,rfl,A⟩ := (P.peel _ _ _ _).mp E
    obtain ⟨b,rfl,B⟩ := (P.peel _ _ _ _).mp F
    have h := ih (!i) (!j) (!v) (!w) a b (by simpa using I) (by simpa using J) A B
    rw [two (2*(k:ℤ)+2*P.h+1) (later k i) (later k (!j)) (later k v) (later k (!w)) a b (by omega)
      (by cases i <;> cases v <;> simp_all [later] <;> omega)
      (by cases j <;> cases w <;> simp_all [later] <;> omega)]
    · omega
    · intro z hz
      have := bounded (P.remCap k) A z hz
      omega
    · intro z hz
      have := bounded (P.remCap k) B z hz
      omega

def side (k : ℕ) (i : Bool) (e : List Ed) :=
  ∃ j t, e=pair (2*(k:ℤ)+2*P.h) (first k i) (first k (!j)) t ∧ P.rest k i j t

theorem distant {s : Bool} (H : P.Seed s) (k : ℕ) (e f : List Ed)
    (A : P.side k false e) (B : P.side k true f) : 2*k+2+(if s then 2 else 4) ≤ missing f e := by
  obtain ⟨i,a,rfl,E⟩ := A
  obtain ⟨j,b,rfl,F⟩ := B
  have hi := (P.extendSeed H k false i).mp ⟨a,E⟩
  have hj := (P.extendSeed H k true j).mp ⟨b,F⟩
  have ne : i≠j := by rw [hi,hj]; cases s <;> decide
  have bonus : gain false i = (if s then 2 else 4) := by rw [hi]; cases s <;> decide
  have h := P.far k false i true j a b (by decide) ne E F
  have hp := P.large
  rw [two (2*(k:ℤ)+2*P.h) (first k false) (first k (!i)) (first k true) (first k (!j)) a b (by omega) (by simp [first] <;> omega)
    (by cases i <;> cases j <;> simp_all [first] <;> omega)
    (bounded (P.remCap k) E) (bounded (P.remCap k) F)]
  omega

end Data

inductive Walk (R : Region) (A : List ℤ) (r : ℕ) (e : List Ed) : List Ed → Prop
  | refl : Walk R A r e e
  | step {f g} : Walk R A r e f → real R R A g → missing g f ≤ r → Walk R A r e g

namespace Data
variable (P : Data)
abbrev Path (k r : ℕ) (e f : List Ed) := Walk (P.box k) (P.weights k) r e f

theorem barrier {s : Bool} (H : P.Seed s) (k r : ℕ) (hr : r < 2*k+2+(if s then 2 else 4)) :
    ∃ e f, P.vertex k e ∧ P.vertex k f ∧ ¬P.Path k r e f := by
  have both (i : Bool) : ∃ e, P.vertex k e ∧ P.side k i e := by
    obtain ⟨a,A⟩ := (P.extendSeed H k i (other s i)).mpr rfl
    exact ⟨_,(P.start k _).mpr ⟨i,_,a,rfl,A⟩,_,a,rfl,A⟩
  obtain ⟨e,E,L⟩ := both false
  obtain ⟨f,F,R⟩ := both true
  refine ⟨e,f,E,F,?_⟩
  intro walk
  have stay (g : List Ed) (w : P.Path k r e g) : P.side k false g := by
    induction w with
    | refl => exact L
    | @step u v _ hv dist ih =>
      obtain ⟨i,j,t,eq,T⟩ := (P.start _ _).mp hv
      cases i
      · exact ⟨j,t,eq,T⟩
      · have := P.distant H k u v ih ⟨j,t,eq,T⟩
        omega
  have z := P.distant H k f f (stay f walk) R
  have self (a b : List Ed) (ab : ∀ z ∈ a, z ∈ b) : missing b a=0 := by
    induction a with
    | nil => rfl
    | cons t ts ih =>
      rw [missing, if_pos (ab t (by simp)),ih (fun z hz => ab z (by simp [hz]))]
  have := self f f (by simp)
  omega
end Data


def Has (R C : Region) (A : List ℤ) := ∃ e, real R C A e

lemma push {R C : Region} {d : ℤ} {A : List ℤ} (x y : ℤ)
    (a : admissible R C d x y)
    (h : Has (dropAt R x (y+d)) (dropAt C (x+d) y) A) : Has R C (d::A) := by
  obtain ⟨e,H⟩ := h
  exact ⟨_, by rw [real]; exact ⟨x,y,e,a,rfl,H⟩⟩

lemma reflectHas (b : ℤ) {R C : Region} {A : List ℤ} (h : Has R C A) :
    Has (fun x => R (b-x)) (fun x => C (b-x)) A := by
  induction A generalizing R C with
  | nil =>
    obtain ⟨e,H⟩ := h
    rw [real] at H
    exact ⟨[],by rw [real]; exact ⟨rfl,fun x => H.2.1 _,fun x => H.2.2 _⟩⟩
  | cons d ds ih =>
    obtain ⟨e,H⟩ := h
    rw [real] at H
    obtain ⟨x,y,t,a,_,ht⟩ := H
    obtain ⟨u,v,w,z,l,r⟩ := a
    apply push (b-(y+d)) (b-(x+d))
    · unfold admissible
      dsimp
      rw [show b-(b-(y+d))=y+d by ring,show b-(b-(y+d)+d)=y by ring,
          show b-(b-(x+d)+d)=x by ring,show b-(b-(x+d))=x+d by ring]
      exact ⟨w,z,u,v,by omega,by omega⟩
    · have hh := ih (R:=dropAt R x (y+d)) (C:=dropAt C (x+d) y) ⟨t,ht⟩
      convert hh using 1 <;> funext i <;> apply propext <;> simp only [dropAt] <;>
        constructor <;> rintro ⟨h1,h2,h3⟩ <;> exact ⟨h1,by omega,by omega⟩

def X (h : ℤ) : Region := fun x => (1≤x ∧ x≤2*h-1) ∨ x=2*h+1
def Y (h : ℤ) : Region := fun x => 1≤x ∧ x≤2*h
def Z (h : ℤ) : Region := fun x => (2≤x ∧ x≤2*h-1) ∨ x=0 ∨ x=2*h+1

lemma seedX (P : Data) (yes : Has (X P.h) (X P.h) P.A)
    (no : ¬ Has (Y P.h) (Z P.h) P.A) (no' : ¬ Has (Z P.h) (Y P.h) P.A) :
    P.Seed false := by
  have h := P.large
  have R0 : P.reg 0 false false = Y P.h := by
    funext z; apply propext; simp [Data.reg,Y] <;> omega
  have R1 : P.reg 0 true true = Z P.h := by
    funext z; apply propext; simp [Data.reg,Z] <;> omega
  have R2 : P.reg 0 false true = X P.h := by
    funext z; apply propext; simp [Data.reg,X] <;> omega
  have R3 : P.reg 0 true false = fun x => X P.h (2*P.h+1-x) := by
    funext z; apply propext; simp [Data.reg,X] <;> omega
  have flip := reflectHas (2*P.h+1) yes
  intro i j
  change Has (P.reg 0 i j) (P.reg 0 (!j) (!i)) P.A ↔ _
  cases i <;> cases j <;> simp [R0,R1,R2,R3,Data.other,yes,no,no',flip]

-- Count the five possible labels in one congruence class.
open Finset
noncomputable section
open scoped Classical
def tally (S : Finset ℤ) (R : Region) := (S.filter R).card
def bit (S : Finset ℤ) (x : ℤ) : ℕ := if x ∈ S then 1 else 0
lemma takeOne (S : Finset ℤ) (R : Region) (x : ℤ) (hx : R x) :
    tally S (fun z => R z ∧ z≠x) + bit S x = tally S R := by
  have eq : tally S (fun z => R z ∧ z≠x) = ((S.filter R).erase x).card := by
    unfold tally; apply congrArg (fun T : Finset ℤ => T.card)
    ext u; simp [and_left_comm,and_assoc,and_comm]
  rw [eq]; unfold bit tally
  by_cases h : x ∈ S
  · rw [if_pos h,card_erase_of_mem (show x ∈ S.filter R from mem_filter.mpr ⟨h,hx⟩)]
    have := card_pos.mpr (show (S.filter R).Nonempty from ⟨x,mem_filter.mpr ⟨h,hx⟩⟩)
    omega
  · rw [if_neg h,erase_eq_of_notMem (show x ∉ S.filter R by simp [h]),add_zero]

lemma takeTwo (S : Finset ℤ) (R : Region) (x y : ℤ) (hx : R x) (hy : R y) (ne : x≠y) :
    tally S (dropAt R x y)+bit S x+bit S y=tally S R := by
  have a := takeOne S R x hx
  have b := takeOne S (fun z => R z ∧ z≠x) y ⟨hy,Ne.symm ne⟩
  have e : dropAt R x y = fun z => (R z ∧ z≠x) ∧ z≠y := by
    funext z; simp [dropAt,and_assoc]
  rw [e]; omega

lemma conserved (S : Finset ℤ) (B : Region) {R C : Region} {A : List ℤ}
    (r : ∀ x, R x → B x) (c : ∀ x, C x → B x)
    (inv : ∀ d ∈ A, ∀ x, B x → B (x+d) → bit S x=bit S (x+d))
    (h : Has R C A) : tally S R=tally S C := by
  induction A generalizing R C with
  | nil =>
    obtain ⟨e,H⟩ := h
    rw [real] at H
    have z : R=C := by funext x; exact propext (iff_of_false (H.2.1 x) (H.2.2 x))
    rw [z]
  | cons d ds ih =>
    obtain ⟨e,H⟩ := h
    rw [real] at H
    obtain ⟨x,y,t,⟨u,v,w,z,l,p⟩,_,ht⟩ := H
    have a := takeTwo S R x (y+d) u w l
    have b := takeTwo S C (x+d) y v z p
    have i := inv d (by simp) x (r x u) (c _ v)
    have j := inv d (by simp) y (c _ z) (r _ w)
    have m := ih (R:=dropAt R x (y+d)) (C:=dropAt C (x+d) y)
      (fun a ha => r a ha.1) (fun a ha => c a ha.1)
      (fun q hq => inv q (List.mem_cons_of_mem d hq)) ⟨t,ht⟩
    omega
end

def Small (g : ℤ) (A : List ℤ) := ∀ d ∈ A, d=g ∨ d=2*g ∨ d=3*g

lemma impossible (g t : ℤ) (ht : 1≤t) (hg : 2*t+1≤g) (A : List ℤ)
    (ha : Small g A) :
    ¬ Has (Y (2*g+t)) (Z (2*g+t)) A ∧ ¬ Has (Z (2*g+t)) (Y (2*g+t)) A := by
  classical
  let S : Finset ℤ := {1,1+g,1+2*g,1+3*g,1+4*g}
  let B : Region := fun x => 0≤x ∧ x≤4*g+2*t+1
  have yy : ∀ x, Y (2*g+t) x → B x := by unfold Y B; intros; omega
  have zz : ∀ x, Z (2*g+t) x → B x := by unfold Z B; intros; omega
  have inv : ∀ d ∈ A, ∀ x, B x → B (x+d) → bit S x=bit S (x+d) := by
    intro d hd x u v
    unfold B at u v
    have := ha d hd
    unfold bit
    split_ifs <;> simp_all only [S,mem_insert,mem_singleton] <;> omega
  have y : S.filter (Y (2*g+t)) = S := by
    ext i; simp [S,Y] <;> omega
  have z : S.filter (Z (2*g+t)) = S.erase 1 := by
    ext i; simp [S,Z] <;> omega
  have diff : tally S (Y (2*g+t)) ≠ tally S (Z (2*g+t)) := by
    have one : (1:ℤ) ∈ S := by simp [S]
    have := card_pos.mpr (show S.Nonempty from ⟨1,one⟩)
    unfold tally
    rw [y,z,card_erase_of_mem one]
    omega
  exact ⟨fun u => diff (conserved S B yy zz inv u), fun u => diff (conserved S B zz yy inv u).symm⟩

-- A block removes its rows and columns and leaves precisely the same residual region.
def four (g a : ℤ) (x : ℤ) := x=a ∨ x=a+g ∨ x=a+2*g ∨ x=a+3*g
def five (g a : ℤ) (x : ℤ) := four g a x ∨ x=a+4*g

lemma plain (R T : Region) (A : List ℤ) (g a : ℤ) (hg : 0<g)
    
    (decomp : ∀ x, R x ↔ T x ∨ four g a x)
    (fresh : ∀ x, T x → ¬ four g a x)
    (h : Has T T A) : Has R R (2*g::2*g::A) := by
  have elem (x : ℤ) (hx : four g a x) : R x := (decomp x).mpr (Or.inr hx)
  have m0 : R (a) := elem (a) (Or.inl rfl)
  have m1 : R (a+g) := elem (a+g) (Or.inr (Or.inl rfl))
  have m2 : R (a+2*g) := elem (a+2*g) (Or.inr (Or.inr (Or.inl rfl)))
  have m3 : R (a+3*g) := elem (a+3*g) (Or.inr (Or.inr (Or.inr rfl)))
  apply push (a) (a)
  · exact ⟨m0,
      (show R (a+(2*g)) from Eq.mpr (congrArg R (show a+(2*g) = a+2*g by omega)) m2),
      (show R (a+(2*g)) from Eq.mpr (congrArg R (show a+(2*g) = a+2*g by omega)) m2),
      m0, by omega, by omega⟩
  apply push (a+g) (a+g)
  · exact ⟨⟨m1, by omega, by omega⟩,
      ⟨(show R (a+g+(2*g)) from Eq.mpr (congrArg R (show a+g+(2*g) = a+3*g by omega)) m3), by omega, by omega⟩,
      ⟨(show R (a+g+(2*g)) from Eq.mpr (congrArg R (show a+g+(2*g) = a+3*g by omega)) m3), by omega, by omega⟩,
      ⟨m1, by omega, by omega⟩, by omega, by omega⟩
  have outside (x : ℤ) (ht : T x) : ∀ y, four g a y → x ≠ y := by
    intro y hy e
    subst y
    exact fresh x ht hy
  convert h using 1 <;> funext x <;> apply propext <;> constructor
  all_goals
    first
    | (intro hx; have hr : R x := hx.1.1; rcases (decomp x).mp hr with ht | hb
       · exact ht
       · simp only [dropAt] at hx
         simp only [four] at hb
         rcases hb with h1 | h1 | h1 | h1 <;> omega)
    | (intro ht
       have hr := (decomp x).mpr (Or.inl ht)
       have no0 : x ≠ a := outside x ht (a) (Or.inl rfl)
       have no1 : x ≠ a+g := outside x ht (a+g) (Or.inr (Or.inl rfl))
       have no2 : x ≠ a+2*g := outside x ht (a+2*g) (Or.inr (Or.inr (Or.inl rfl)))
       have no3 : x ≠ a+3*g := outside x ht (a+3*g) (Or.inr (Or.inr (Or.inr rfl)))
       exact ⟨⟨hr, by omega, by omega⟩, by omega, by omega⟩)

lemma special (R T : Region) (A : List ℤ) (g a : ℤ) (hg : 0<g)
    
    (decomp : ∀ x, R x ↔ T x ∨ four g a x)
    (fresh : ∀ x, T x → ¬ four g a x)
    (h : Has T T A) : Has R R (g::2*g::A) := by
  have elem (x : ℤ) (hx : four g a x) : R x := (decomp x).mpr (Or.inr hx)
  have m0 : R (a) := elem (a) (Or.inl rfl)
  have m1 : R (a+g) := elem (a+g) (Or.inr (Or.inl rfl))
  have m2 : R (a+2*g) := elem (a+2*g) (Or.inr (Or.inr (Or.inl rfl)))
  have m3 : R (a+3*g) := elem (a+3*g) (Or.inr (Or.inr (Or.inr rfl)))
  apply push (a) (a+2*g)
  · exact ⟨m0,
      (show R (a+(g)) from Eq.mpr (congrArg R (show a+(g) = a+g by omega)) m1),
      (show R (a+2*g+(g)) from Eq.mpr (congrArg R (show a+2*g+(g) = a+3*g by omega)) m3),
      m2, by omega, by omega⟩
  apply push (a+g) (a)
  · exact ⟨⟨m1, by omega, by omega⟩,
      ⟨(show R (a+g+(2*g)) from Eq.mpr (congrArg R (show a+g+(2*g) = a+3*g by omega)) m3), by omega, by omega⟩,
      ⟨(show R (a+(2*g)) from Eq.mpr (congrArg R (show a+(2*g) = a+2*g by omega)) m2), by omega, by omega⟩,
      ⟨m0, by omega, by omega⟩, by omega, by omega⟩
  have outside (x : ℤ) (ht : T x) : ∀ y, four g a y → x ≠ y := by
    intro y hy e
    subst y
    exact fresh x ht hy
  convert h using 1 <;> funext x <;> apply propext <;> constructor
  all_goals
    first
    | (intro hx; have hr : R x := hx.1.1; rcases (decomp x).mp hr with ht | hb
       · exact ht
       · simp only [dropAt] at hx
         simp only [four] at hb
         rcases hb with h1 | h1 | h1 | h1 <;> omega)
    | (intro ht
       have hr := (decomp x).mpr (Or.inl ht)
       have no0 : x ≠ a := outside x ht (a) (Or.inl rfl)
       have no1 : x ≠ a+g := outside x ht (a+g) (Or.inr (Or.inl rfl))
       have no2 : x ≠ a+2*g := outside x ht (a+2*g) (Or.inr (Or.inr (Or.inl rfl)))
       have no3 : x ≠ a+3*g := outside x ht (a+3*g) (Or.inr (Or.inr (Or.inr rfl)))
       exact ⟨⟨hr, by omega, by omega⟩, by omega, by omega⟩)

lemma twin (R T : Region) (A : List ℤ) (g a b : ℤ) (hg : 0<g)
    (hab : a<b) (bg : b<a+g)
    (decomp : ∀ x, R x ↔ T x ∨ (five g a x ∨ five g b x))
    (fresh : ∀ x, T x → ¬ (five g a x ∨ five g b x))
    (h : Has T T A) : Has R R (2*g::2*g::2*g::3*g::3*g::A) := by
  have elem (x : ℤ) (hx : (five g a x ∨ five g b x)) : R x := (decomp x).mpr (Or.inr hx)
  have m0 : R (a) := elem (a) (Or.inl (Or.inl (Or.inl rfl)))
  have m1 : R (a+g) := elem (a+g) (Or.inl (Or.inl (Or.inr (Or.inl rfl))))
  have m2 : R (a+2*g) := elem (a+2*g) (Or.inl (Or.inl (Or.inr (Or.inr (Or.inl rfl)))))
  have m3 : R (a+3*g) := elem (a+3*g) (Or.inl (Or.inl (Or.inr (Or.inr (Or.inr rfl)))))
  have m4 : R (a+4*g) := elem (a+4*g) (Or.inl (Or.inr rfl))
  have m5 : R (b) := elem (b) (Or.inr (Or.inl (Or.inl rfl)))
  have m6 : R (b+g) := elem (b+g) (Or.inr (Or.inl (Or.inr (Or.inl rfl))))
  have m7 : R (b+2*g) := elem (b+2*g) (Or.inr (Or.inl (Or.inr (Or.inr (Or.inl rfl)))))
  have m8 : R (b+3*g) := elem (b+3*g) (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr rfl)))))
  have m9 : R (b+4*g) := elem (b+4*g) (Or.inr (Or.inr rfl))
  apply push (a) (b)
  · exact ⟨m0,
      (show R (a+(2*g)) from Eq.mpr (congrArg R (show a+(2*g) = a+2*g by omega)) m2),
      (show R (b+(2*g)) from Eq.mpr (congrArg R (show b+(2*g) = b+2*g by omega)) m7),
      m5, by omega, by omega⟩
  apply push (a+g) (b+g)
  · exact ⟨⟨m1, by omega, by omega⟩,
      ⟨(show R (a+g+(2*g)) from Eq.mpr (congrArg R (show a+g+(2*g) = a+3*g by omega)) m3), by omega, by omega⟩,
      ⟨(show R (b+g+(2*g)) from Eq.mpr (congrArg R (show b+g+(2*g) = b+3*g by omega)) m8), by omega, by omega⟩,
      ⟨m6, by omega, by omega⟩, by omega, by omega⟩
  apply push (a+2*g) (b+2*g)
  · exact ⟨⟨⟨m2, by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨(show R (a+2*g+(2*g)) from Eq.mpr (congrArg R (show a+2*g+(2*g) = a+4*g by omega)) m4), by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨(show R (b+2*g+(2*g)) from Eq.mpr (congrArg R (show b+2*g+(2*g) = b+4*g by omega)) m9), by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨m7, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩
  apply push (b) (a)
  · exact ⟨⟨⟨⟨m5, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨⟨(show R (b+(3*g)) from Eq.mpr (congrArg R (show b+(3*g) = b+3*g by omega)) m8), by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨⟨(show R (a+(3*g)) from Eq.mpr (congrArg R (show a+(3*g) = a+3*g by omega)) m3), by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨⟨m0, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩
  apply push (b+g) (a+g)
  · exact ⟨⟨⟨⟨⟨m6, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨⟨⟨(show R (b+g+(3*g)) from Eq.mpr (congrArg R (show b+g+(3*g) = b+4*g by omega)) m9), by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨⟨⟨(show R (a+g+(3*g)) from Eq.mpr (congrArg R (show a+g+(3*g) = a+4*g by omega)) m4), by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨⟨⟨m1, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩
  have outside (x : ℤ) (ht : T x) : ∀ y, (five g a y ∨ five g b y) → x ≠ y := by
    intro y hy e
    subst y
    exact fresh x ht hy
  convert h using 1 <;> funext x <;> apply propext <;> constructor
  all_goals
    first
    | (intro hx; have hr : R x := hx.1.1.1.1.1; rcases (decomp x).mp hr with ht | hb
       · exact ht
       · simp only [dropAt] at hx
         simp only [five,four] at hb
         rcases hb with ((h1 | h1 | h1 | h1) | h1) | ((h1 | h1 | h1 | h1) | h1) <;> omega)
    | (intro ht
       have hr := (decomp x).mpr (Or.inl ht)
       have no0 : x ≠ a := outside x ht (a) (Or.inl (Or.inl (Or.inl rfl)))
       have no1 : x ≠ a+g := outside x ht (a+g) (Or.inl (Or.inl (Or.inr (Or.inl rfl))))
       have no2 : x ≠ a+2*g := outside x ht (a+2*g) (Or.inl (Or.inl (Or.inr (Or.inr (Or.inl rfl)))))
       have no3 : x ≠ a+3*g := outside x ht (a+3*g) (Or.inl (Or.inl (Or.inr (Or.inr (Or.inr rfl)))))
       have no4 : x ≠ a+4*g := outside x ht (a+4*g) (Or.inl (Or.inr rfl))
       have no5 : x ≠ b := outside x ht (b) (Or.inr (Or.inl (Or.inl rfl)))
       have no6 : x ≠ b+g := outside x ht (b+g) (Or.inr (Or.inl (Or.inr (Or.inl rfl))))
       have no7 : x ≠ b+2*g := outside x ht (b+2*g) (Or.inr (Or.inl (Or.inr (Or.inr (Or.inl rfl)))))
       have no8 : x ≠ b+3*g := outside x ht (b+3*g) (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr rfl)))))
       have no9 : x ≠ b+4*g := outside x ht (b+4*g) (Or.inr (Or.inr rfl))
       exact ⟨⟨⟨⟨⟨hr, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩)

-- Whole strips of four- and five-point blocks.
def strip (g l r : ℤ) : Region := fun x =>
  (l<x ∧ x≤r) ∨ (l+g<x ∧ x≤r+g) ∨ (l+2*g<x ∧ x≤r+2*g) ∨
  (l+3*g<x ∧ x≤r+3*g)

def Built (g : ℤ) (R : Region) (n w : ℤ) :=
  ∃ A : List ℤ, Has R R A ∧ Small g A ∧ (A.length : ℤ)=n ∧ A.sum=w

lemma plainStrip (g l : ℤ) (n : ℕ) (hl : 0≤l) (hi : l+n≤g) :
    Built g (strip g l (l+n)) (2*n) (4*g*n) := by
  induction n with
  | zero =>
    refine ⟨[],⟨[],?_⟩,?_,?_,?_⟩
    · rw [real]; refine ⟨rfl,?_,?_⟩ <;> intro x <;> unfold strip <;> omega
    · simp [Small]
    · simp
    · simp
  | succ n ih =>
    obtain ⟨A,H,U,V,W⟩ := ih (by omega)
    refine ⟨2*g::2*g::A,?_,?_,?_,?_⟩
    · refine plain _ _ _ g (l+n+1) (by omega) ?_ ?_ H
      · intro x; unfold strip four; omega
      · intro x hx; unfold strip at hx; unfold four; omega
    · intro d hd
      simp only [List.mem_cons] at hd
      rcases hd with rfl|rfl|hd
      · omega
      · omega
      · exact U d hd
    · simp only [List.length_cons,Nat.cast_succ]; omega
    · simp only [List.sum_cons,W,Nat.cast_succ]; ring

-- Start with the high four-point classes. Add the exceptional class 2t,
-- then the two exceptional five-point classes 2t-1 and 2t+1.
def pre (g t : ℤ) : Region :=
  fun x => strip g (2*t+1) g x ∨ four g (2*t) x
def tailR (g t l : ℤ) : Region :=
  fun x => strip g l g x ∨ (l+4*g<x ∧ x≤4*g+2*t-1) ∨ x=4*g+2*t+1

lemma endBlocks (g t : ℤ) (ht : 1≤t) (hg : 2*t+1≤g) :
    Built g (tailR g t (2*t-2)) (2*(g-2*t-1)+7) (4*g*(g-2*t-1)+15*g) := by
  let n := (g-2*t-1).toNat
  have nn : (n:ℤ)=g-2*t-1 := by unfold n; omega
  have e := plainStrip g (2*t+1) n (by omega) (by omega)
  rw [show 2*t+1+(n:ℤ)=g by omega] at e
  obtain ⟨A,H,U,V,W⟩ := e
  have b : Has (pre g t) (pre g t) (g::2*g::A) := by
    refine special _ _ _ g (2*t) (by omega) ?_ ?_ H
    · intro x; rfl
    · intro x hx; unfold strip at hx; unfold four; omega
  refine ⟨2*g::2*g::2*g::3*g::3*g::g::2*g::A,?_,?_,?_,?_⟩
  · refine twin _ _ _ g (2*t-1) (2*t+1) (by omega) (by omega) (by omega) ?_ ?_ b
    · intro x; unfold tailR pre strip five four; omega
    · intro x hx; unfold pre strip four at hx; unfold five four; omega
  · intro d hd
    simp only [List.mem_cons] at hd
    by_cases a : d ∈ A
    · exact U d a
    · simp only [a,or_false] at hd; omega
  · simp only [List.length_cons,Nat.cast_succ]; omega
  · simp only [List.sum_cons,W,nn]; ring

lemma fiveStrip (g t : ℤ) (ht : 1≤t) (hg : 2*t+1≤g) (n : ℕ) (hn : (n:ℤ)≤t-1) :
    Built g (tailR g t (2*t-2-2*n)) (2*(g-2*t-1)+7+5*n)
      (4*g*(g-2*t-1)+15*g+12*g*n) := by
  induction n with
  | zero => simpa using endBlocks g t ht hg
  | succ n ih =>
    obtain ⟨A,H,U,V,W⟩ := ih (by omega)
    refine ⟨2*g::2*g::2*g::3*g::3*g::A,?_,?_,?_,?_⟩
    · refine twin _ _ _ g (2*t-3-2*n) (2*t-2-2*n) (by omega) (by omega) (by omega) ?_ ?_ H
      · intro x; unfold tailR strip five four; omega
      · intro x hx; unfold tailR strip at hx; unfold five four; omega
    · intro d hd
      simp only [List.mem_cons] at hd
      by_cases a : d ∈ A
      · exact U d a
      · simp only [a,or_false] at hd; omega
    · simp only [List.length_cons,Nat.cast_succ]; omega
    · simp only [List.sum_cons,W,Nat.cast_succ]; ring

def Core (d h : ℤ) (b : ℕ := 2) : Prop :=
  ∃ P : Data, P.h=h ∧ P.A.sum+d=h*h+1 ∧ ∃ s, P.Seed s ∧ b ≤ (if s then 2 else 4)

theorem generalCore (g t : ℤ) (ht : 1≤t) (hg : 2*t+1≤g) :
    Core (t*t+g+1) (2*g+t) 4 := by
  let n := (t-1).toNat
  have nn : (n:ℤ)=t-1 := by unfold n; omega
  have e := fiveStrip g t ht hg n (by omega)
  have eq : tailR g t (2*t-2-2*n) = X (2*g+t) := by
    funext i; apply propext; unfold tailR strip X; omega
  rw [eq] at e
  obtain ⟨A,H,U,V,W⟩ := e
  let P : Data := ⟨2*g+t,by omega,A,by omega,by
    intro a ha
    have := U a ha
    omega⟩
  refine ⟨P,rfl,?_,false,?_,by decide⟩
  · change A.sum+(t*t+g+1)=(2*g+t)*(2*g+t)+1
    rw [W,nn]; ring
  · have f := impossible g t ht hg A U
    exact seedX P H f.1 f.2


lemma transposeHas {R C : Region} {A : List ℤ} (h : Has R C A) : Has C R A := by
  induction A generalizing R C with
  | nil =>
    obtain ⟨e,H⟩ := h
    rw [real] at H
    exact ⟨[],by rw [real]; exact ⟨rfl,H.2.2,H.2.1⟩⟩
  | cons d ds ih =>
    obtain ⟨e,H⟩ := h
    rw [real] at H
    obtain ⟨x,y,t,⟨u,v,w,z,l,r⟩,_,ht⟩ := H
    apply push y x ⟨z,w,v,u,Ne.symm r,Ne.symm l⟩
    have a : dropAt C y (x+d)=dropAt C (x+d) y := by
      funext i; simp [dropAt,and_comm]
    have b : dropAt R (y+d) x=dropAt R x (y+d) := by
      funext i; simp [dropAt,and_comm]
    rw [a,b]
    exact ih ⟨t,ht⟩

lemma seedY (P : Data) (yes : Has (Y P.h) (Z P.h) P.A)
    (no : ¬Has (X P.h) (X P.h) P.A) : P.Seed true := by
  have h := P.large
  have R0 : P.reg 0 false false = Y P.h := by
    funext z; apply propext; simp [Data.reg,Y] <;> omega
  have R1 : P.reg 0 true true = Z P.h := by
    funext z; apply propext; simp [Data.reg,Z] <;> omega
  have R2 : P.reg 0 false true = X P.h := by
    funext z; apply propext; simp [Data.reg,X] <;> omega
  have flip : ¬Has (P.reg 0 true false) (P.reg 0 true false) P.A := by
    intro H
    have e := reflectHas (2*P.h+1) H
    have eq : (fun x => P.reg 0 true false (2*P.h+1-x)) = X P.h := by
      funext z; apply propext; simp [Data.reg,X] <;> omega
    rw [eq] at e
    exact no e
  have tr := transposeHas yes
  intro i j
  change Has (P.reg 0 i j) (P.reg 0 (!j) (!i)) P.A ↔ _
  cases i <;> cases j <;> simp [R0,R1,R2,Data.other,yes,no,flip,tr]

lemma small1 : Core 1 2 := by
  have ok : Has (Y 2) (Z 2) [3, 1] := by
    apply push 2 0
    · norm_num [admissible,dropAt,X,Y,Z]
    apply push 1 3
    · norm_num [admissible,dropAt,X,Y,Z]
    refine ⟨[],?_⟩
    rw [real]
    refine ⟨rfl,?_,?_⟩ <;> intro i <;> simp only [dropAt,X,Y,Z] <;> omega
  have no : ¬ Has (X 2) (X 2) [3, 1] := by
    rintro ⟨e0,H⟩
    rw [real] at H
    obtain ⟨x0,y0,e1,a0,_,H⟩ := H
    rw [real] at H
    obtain ⟨x1,y1,e2,a1,_,H⟩ := H
    simp only [admissible,dropAt,X,Y,Z] at a0 a1
    omega
  let P : Data := ⟨2,by decide,[3, 1],by decide,by simp <;> omega⟩
  refine ⟨P,rfl,by norm_num [P],true,?_,by decide⟩
  exact seedY P ok no

lemma small2 : Core 2 3 4 := by
  have ok : Has (X 3) (X 3) [4, 2, 2] := by
    apply push 3 1
    · norm_num [admissible,dropAt,X,Y,Z]
    apply push 1 2
    · norm_num [admissible,dropAt,X,Y,Z]
    apply push 2 5
    · norm_num [admissible,dropAt,X,Y,Z]
    refine ⟨[],?_⟩
    rw [real]
    refine ⟨rfl,?_,?_⟩ <;> intro i <;> simp only [dropAt,X,Y,Z] <;> omega
  have no : ¬ Has (Y 3) (Z 3) [4, 2, 2] := by
    rintro ⟨e0,H⟩
    rw [real] at H
    obtain ⟨x0,y0,e1,a0,_,H⟩ := H
    rw [real] at H
    obtain ⟨x1,y1,e2,a1,_,H⟩ := H
    rw [real] at H
    obtain ⟨x2,y2,e3,a2,_,H⟩ := H
    simp only [admissible,dropAt,X,Y,Z] at a0 a1 a2
    omega
  let P : Data := ⟨3,by decide,[4, 2, 2],by decide,by simp <;> omega⟩
  refine ⟨P,rfl,by norm_num [P],false,?_,by decide⟩
  exact seedX P ok no (fun u => no (transposeHas u))

lemma small3 : Core 3 2 := by
  have ok : Has (Y 2) (Z 2) [1, 1] := by
    apply push 2 0
    · norm_num [admissible,dropAt,X,Y,Z]
    apply push 4 2
    · norm_num [admissible,dropAt,X,Y,Z]
    refine ⟨[],?_⟩
    rw [real]
    refine ⟨rfl,?_,?_⟩ <;> intro i <;> simp only [dropAt,X,Y,Z] <;> omega
  have no : ¬ Has (X 2) (X 2) [1, 1] := by
    rintro ⟨e0,H⟩
    rw [real] at H
    obtain ⟨x0,y0,e1,a0,_,H⟩ := H
    rw [real] at H
    obtain ⟨x1,y1,e2,a1,_,H⟩ := H
    simp only [admissible,dropAt,X,Y,Z] at a0 a1
    omega
  let P : Data := ⟨2,by decide,[1, 1],by decide,by simp <;> omega⟩
  refine ⟨P,rfl,by norm_num [P],true,?_,by decide⟩
  exact seedY P ok no

-- At distance four, rows 1 and 9 compete for column 5.
-- Row 4 and column 4 have no neighbour at that distance.
def keepFour (R C : Region) : Prop :=
  (∀ u, R u → X 4 u) ∧ (∀ u, C u → X 4 u) ∧ R 4 ∧ C 4 ∧
  ((R 1 ∧ R 9) ∨ ((R 1 ∨ R 9) ∧ ¬ C 5))

lemma keepFourStep {R C : Region} {x y : ℤ}
    (k : keepFour R C) (a : admissible R C 4 x y) :
    keepFour (dropAt R x (y+4)) (dropAt C (x+4) y) := by
  obtain ⟨r,c,r4,c4,ends⟩ := k
  obtain ⟨rx,cx,ry,cy,_,ne⟩ := a
  have bounds (u : ℤ) (p : X 4 u) (q : X 4 (u+4)) :
      1 ≤ u ∧ u ≤ 5 ∧ u ≠ 4 := by
    unfold X at p q
    omega
  obtain ⟨xl,xh,xn⟩ := bounds x (r x rx) (c _ cx)
  obtain ⟨yl,yh,yn⟩ := bounds y (c y cy) (r _ ry)
  refine ⟨fun u hu => r u hu.1, fun u hu => c u hu.1,
    ⟨r4, xn.symm, by omega⟩, ⟨c4, by omega, yn.symm⟩, ?_⟩
  rcases ends with ⟨one,nine⟩ | ⟨survives,used⟩
  · by_cases h : x = 1
    · exact Or.inr ⟨Or.inr ⟨nine,by omega,by omega⟩, fun m => m.2.1 (by omega)⟩
    · have left : dropAt R x (y+4) 1 := ⟨one,Ne.symm h,by omega⟩
      by_cases j : y = 5
      · exact Or.inr ⟨Or.inl left,fun m => m.2.2 j.symm⟩
      · exact Or.inl ⟨left,⟨nine,by omega,by omega⟩⟩
  · have nx : x+4 ≠ 5 := fun e => used (e ▸ cx)
    have ny : y ≠ 5 := fun e => used (e ▸ cy)
    refine Or.inr ⟨?_, fun m => used m.1⟩
    rcases survives with one | nine
    · exact Or.inl ⟨one,by omega,by omega⟩
    · exact Or.inr ⟨nine,by omega,by omega⟩

lemma keepFourLast {R C : Region} (k : keepFour R C) (h : Has R C [1]) : False := by
  obtain ⟨_,_,r4,c4,ends⟩ := k
  obtain ⟨e,H⟩ := h
  rw [real] at H
  obtain ⟨x,y,t,_,_,ht⟩ := H
  rw [real] at ht
  have row (u : ℤ) (hu : R u) : u=x ∨ u=y+1 := by
    by_cases a : u=x
    · exact Or.inl a
    · exact Or.inr (by by_contra b; exact ht.2.1 u ⟨hu,a,b⟩)
  have col : 4=x+1 ∨ 4=y := by
    by_cases a : 4=x+1
    · exact Or.inl a
    · exact Or.inr (by by_contra b; exact ht.2.2 4 ⟨c4,a,b⟩)
  have mid := row 4 r4
  have edge : R 1 ∨ R 9 := ends.elim (fun p => Or.inl p.1) (fun p => p.1)
  rcases edge with l | r
  · have lo := row 1 l
    omega
  · have hi := row 9 r
    omega

lemma keepFourDrop {R C : Region} {A : List ℤ}
    (k : keepFour R C) (h : Has R C (4::A)) :
    ∃ U V : Region, keepFour U V ∧ Has U V A := by
  obtain ⟨e,H⟩ := h
  rw [real] at H
  obtain ⟨x,y,t,a,_,ht⟩ := H
  exact ⟨_,_,keepFourStep k a,⟨t,ht⟩⟩

lemma small4 : Core 4 4 := by
  have ok : Has (Y 4) (Z 4) [4, 4, 4, 1] := by
    apply push 2 2
    · norm_num [admissible,dropAt,X,Y,Z]
    apply push 3 3
    · norm_num [admissible,dropAt,X,Y,Z]
    apply push 5 4
    · norm_num [admissible,dropAt,X,Y,Z]
    apply push 4 0
    · norm_num [admissible,dropAt,X,Y,Z]
    refine ⟨[],?_⟩
    rw [real]
    refine ⟨rfl,?_,?_⟩ <;> intro i <;> simp only [dropAt,X,Y,Z] <;> omega
  have no : ¬ Has (X 4) (X 4) [4, 4, 4, 1] := by
    intro h
    have init : keepFour (X 4) (X 4) :=
      ⟨fun _ p => p,fun _ p => p,by norm_num [X],by norm_num [X],Or.inl ⟨by norm_num [X],by norm_num [X]⟩⟩
    obtain ⟨_,_,k1,h1⟩ := keepFourDrop init h
    obtain ⟨_,_,k2,h2⟩ := keepFourDrop k1 h1
    obtain ⟨_,_,k3,h3⟩ := keepFourDrop k2 h2
    exact keepFourLast k3 h3
  let P : Data := ⟨4,by decide,[4, 4, 4, 1],by decide,by simp <;> omega⟩
  refine ⟨P,rfl,by norm_num [P],true,?_,by decide⟩
  exact seedY P ok no

-- All origins are allowed, since translating a whole interval preserves the metric.
def Connects (m d r : ℕ) : Prop :=
  ∀ (a : ℤ) (D : List ℤ), D.length=m → D.sum+d=(m:ℤ)*m →
    (∀ x ∈ D, 0<x) → ∀ e f,
    real (fun x => a≤x ∧ x≤a+2*m-1) (fun x => a≤x ∧ x≤a+2*m-1) D e →
    real (fun x => a≤x ∧ x≤a+2*m-1) (fun x => a≤x ∧ x≤a+2*m-1) D f →
    Walk (fun x => a≤x ∧ x≤a+2*m-1) D r e f

lemma width {D : List ℤ} {R C : Region} {e : List Ed} (H : real R C D e) :
    e.length=2*D.length := by
  induction D generalizing R C e with
  | nil => rw [real] at H; simp [H.1]
  | cons d ds ih =>
    rw [real] at H
    obtain ⟨x,y,t,_,rfl,T⟩ := H
    have := ih T
    simp only [pair,List.length_cons]
    omega

lemma upper (m d : ℕ) : Connects m d (2*m) := by
  intro a D len _ _ e f E F
  exact Walk.step Walk.refl F (by rw [← len,← width E]; exact missBound f e)

open scoped Classical
lemma hasRadius (m d : ℕ) : ∃ r, Connects m d r := ⟨_,upper m d⟩
-- M m d in this file denotes M_d(2m) in the notes.
noncomputable def M (m d : ℕ) := Nat.find (hasRadius m d)

theorem M_le (m d : ℕ) : M m d ≤ 2*m := Nat.find_min' (hasRadius m d) (upper m d)

lemma totals (P : Data) (k : ℕ) :
    ((P.remD k).length : ℤ) = P.h+k ∧
    (P.remD k).sum = P.A.sum+2*P.h*k+(k:ℤ)*k := by
  induction k with
  | zero => simp [Data.remD,P.size]
  | succ k ih =>
    simp only [Data.remD,List.length_cons,List.sum_cons,Nat.cast_succ,ih.1,ih.2]
    constructor <;> ring

theorem coreBound (m d : ℕ) (h : ℤ) {b : ℕ} (C : Core d h b) (hm : h+1≤m) :
    2*(m:ℤ)+b ≤ (M m d : ℤ)+2*h := by
  obtain ⟨P,rfl,sum,s,H,gainBound⟩ := C
  let k := ((m:ℤ)-P.h-1).toNat
  have K : (k:ℤ)=(m:ℤ)-P.h-1 := by unfold k; omega
  have L : (P.weights k).length=m := by
    have := (totals P k).1
    rw [Data.weights,List.length_cons]
    omega
  have S : (P.weights k).sum+d=(m:ℤ)*m := by
    rw [Data.weights,List.sum_cons,(totals P k).2,K]
    linear_combination sum
  have pos : ∀ x ∈ P.weights k, 0<x := by
    intro x hx
    rw [Data.weights,List.mem_cons] at hx
    rcases hx with rfl|hx
    · have := P.large; omega
    · exact (P.remCap k x hx).1
  have B : (fun x : ℤ => -(k:ℤ)≤x ∧ x≤ -(k:ℤ)+2*m-1) = P.box k := by
    funext x; apply propext; unfold Data.box; omega
  by_contra! bad
  obtain ⟨e,f,E,F,N⟩ := P.barrier H k (M m d) (by omega)
  have ok : Connects m d (M m d) := Nat.find_spec (hasRadius m d)
  have step := ok (-(k:ℤ)) (P.weights k) L S pos e f
  rw [B] at step
  exact N (step E F)

theorem quantitative (m d u : ℕ) (lo : 5≤d)
    (a : u*u ≤ d-1) (b : d-1 < (u+1)*(u+1)) (size : 18*u ≤ 2*m+4) :
    2*m+10 ≤ M m d + 18*u := by
  have uu : 2≤u := by
    by_contra! hu
    interval_cases u <;> norm_num at a b <;> omega
  have a' : (u:ℤ)*u+1≤d := by exact_mod_cast (show u*u+1≤d by omega)
  have b' : (d:ℤ)≤((u:ℤ)+1)*(u+1) := by
    exact_mod_cast (show d≤(u+1)*(u+1) by omega)
  let t : ℤ := (u:ℤ)-1
  let g : ℤ := (d:ℤ)-1-t*t
  have t1 : 1≤t := by unfold t; omega
  have hg : 2*t+1≤g := by unfold g t; nlinarith
  have gg : g≤4*t+3 := by unfold g t; nlinarith
  have E : t*t+g+1=(d:ℤ) := by unfold g; ring
  have C := generalCore g t t1 hg
  rw [E] at C
  have tu : t=(u:ℤ)-1 := rfl
  have := coreBound m d _ C (by omega)
  omega

theorem uniform (m d : ℕ) (hd : 1≤d) (hm : 5≤m)
    (sz : 18*Nat.sqrt d ≤ 2*m) : 2*m ≤ M m d + 18*Nat.sqrt d := by
  by_cases l : d<5
  · have sq : 1≤Nat.sqrt d := by
      exact Nat.le_sqrt.mpr (by simpa using hd)
    interval_cases d
    · have := coreBound m 1 2 small1 (by omega); omega
    · have := coreBound m 2 3 small2 (by omega); omega
    · have := coreBound m 3 2 small3 (by omega); omega
    · have := coreBound m 4 4 small4 (by omega); omega
  · have le := Nat.sqrt_le_sqrt (Nat.sub_le d 1)
    have q := quantitative m d (Nat.sqrt (d-1)) (by omega)
      (Nat.sqrt_le (d-1)) (Nat.lt_succ_sqrt (d-1)) (by omega)
    omega

-- An integer epsilon formulation with arbitrary precision 1/E.
theorem subquadratic (d : ℕ → ℕ) (pos : ∀ m, 1≤d m)
    (small : ∀ C : ℕ, ∃ N : ℕ, ∀ m ≥ N, C*d m ≤ m*m) :
    ∀ E : ℕ, ∃ N : ℕ, ∀ m ≥ N, E*(2*m-M m (d m)) ≤ 2*m := by
  intro E
  let c := (E+1)*18
  obtain ⟨N,H⟩ := small (c*c)
  refine ⟨max N 5,?_⟩
  intro m hm
  have sq : (c*Nat.sqrt (d m))*(c*Nat.sqrt (d m)) ≤ m*m := by
    calc
      _ = c*c*(Nat.sqrt (d m)*Nat.sqrt (d m)) := by ring
      _ ≤ c*c*d m := Nat.mul_le_mul_left _ (Nat.sqrt_le _)
      _ ≤ _ := H m (by omega)
  have sm : c*Nat.sqrt (d m) ≤ m := by
    by_contra! h
    nlinarith
  have q : (E+1)*(18*Nat.sqrt (d m)) ≤ m := by
    rw [← Nat.mul_assoc]; exact sm
  rw [Nat.add_mul,one_mul] at q
  have low := uniform m (d m) (pos m) (by omega) (by omega)
  exact (Nat.mul_le_mul_left E (show 2*m-M m (d m) ≤ 18*Nat.sqrt (d m) by omega)).trans
    (by omega)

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

#check Data.central
#print axioms Data.central
#check coreBound
#print axioms coreBound
#check ratioLimit
#print axioms ratioLimit
#check Data.barrier
#print axioms Data.barrier
#check generalCore
#print axioms generalCore
#check M_le
#print axioms M_le
#check quantitative
#print axioms quantitative
#check subquadratic
#print axioms subquadratic
end Displacement

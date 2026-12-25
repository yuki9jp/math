import GSetup
namespace Displacement
set_option maxHeartbeats 30000000
set_option maxRecDepth 12000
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


end Data
end Displacement

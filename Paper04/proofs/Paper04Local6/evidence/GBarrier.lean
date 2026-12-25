import GFar
namespace Displacement
set_option maxHeartbeats 30000000
set_option maxRecDepth 12000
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

end Displacement

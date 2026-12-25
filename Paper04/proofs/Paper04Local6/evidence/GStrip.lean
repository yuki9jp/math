import GBlocks
namespace Displacement
set_option maxHeartbeats 30000000
set_option maxRecDepth 12000
open Finset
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


end Displacement

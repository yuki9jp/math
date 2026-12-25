import Rank
namespace Spider
set_option maxHeartbeats 8000000

def Mark (l i o : Nat) (w : SeqN) :=
 Rank (2*l+1) w ∧ i+1<2*l ∧ plus w i=o ∧ plus w (i+1)=1-o
def Has (l i o : Nat) := ∃ w, Mark l i o w

theorem extendMark {l i o a : Nat} {w : SeqN}
    (h : Mark l i o w) (ha : a=0 ∨ l<w (2*l)+a) :
    ∃ v, Mark (l+a) i o v ∧ v 0=w 0 := by
 by_cases z : a=0
 · subst a; exact ⟨w,h,rfl⟩
 obtain ⟨H,hi,h1,h2⟩ := h
 have := H.bound (2*l) (by omega)
 obtain ⟨u,U,u0,_⟩ := evAll a (l-w (2*l)) (by omega)
 have E := snocRank (by omega) (by omega) H U (by simp only [Nat.add_sub_cancel]; omega)
 rw [show 2*l+1+2*a=2*(l+a)+1 by omega] at E
 refine ⟨_,⟨E,by omega,?_,?_⟩,?_⟩
 · simp [plus,show i<2*l+1 by omega,show i+1<2*l+1 by omega] at h1 ⊢; exact h1
 · simp [plus,show i+1<2*l+1 by omega,show i+1+1<2*l+1 by omega] at h2 ⊢; exact h2
 · simp

theorem revMark {l i o} {w : SeqN} (h : Mark l i o w) (ho : o≤1) :
 Mark l (2*l-2-i) (1-o) (fun j => w (2*l-j)) := by
 obtain ⟨H,hi,h1,h2⟩ := h
 refine ⟨by simpa using revRank H,by omega,?_,?_⟩
 · simp only [plus,show 2*l-(2*l-2-i)=i+1+1 by omega,
     show 2*l-(2*l-2-i+1)=i+1 by omega]
   unfold plus at h2; omega
 · simp only [plus,show 2*l-(2*l-2-i+1)=i+1 by omega,
     show 2*l-(2*l-2-i+1+1)=i by omega]
   unfold plus at h1; omega

def seed (r i o x : Nat) (w : SeqN) := decide (
 (∀ j : Fin (2*r+1), 2*w j + j.val%2<2*r+1) ∧
 (∀ j b : Fin (2*r+1), j.val%2=b.val%2 → w j=w b → j.val=b.val) ∧
 (∀ j : Fin (2*r), plus w j<2*r) ∧
 (∀ j b : Fin (2*r), plus w j=plus w b → j.val=b.val) ∧
 i+1<2*r ∧ plus w i=o ∧ plus w (i+1)=1-o ∧ w 0=x ∧ w (2*r)=r-x ∧ x≤r)

theorem useSeed {l p o : Nat} (r i x a b : Nat) (W : List Nat)
 (hs : seed r i o x (seq W)=true)
 (ha : a=0 ∨ r<x+a) (hb : b=0 ∨ a+x<b)
 (hl : l=r+a+b) (he : p=i+2*a) (ho : o≤1) : Has l p o := by
 unfold seed at hs
 obtain ⟨A,B,C,D,hi,h1,h2,u,v,hx⟩ := of_decide_eq_true hs
 have H : Rank (2*r+1) (seq W) := by
   constructor
   · intro j hj; exact A ⟨j,hj⟩
   · intro j z hj hz; exact B ⟨j,hj⟩ ⟨z,hz⟩
   · intro j hj; exact Nat.succ_lt_succ (C ⟨j,by omega⟩)
   · intro j z hj hz; exact D ⟨j,by omega⟩ ⟨z,by omega⟩
 have E : Mark r i o (seq W) := ⟨H,hi,h1,h2⟩
 obtain ⟨w,M,e⟩ := extendMark (a:=a) (revMark E ho) (by simp; omega)
 have Q := revMark M (by omega)
 rw [show 2*(r+a)-2-(2*r-2-i)=p by omega, show 1-(1-o)=o by omega] at Q
 obtain ⟨z,R,_⟩ := extendMark (a:=b) Q (by simp at e ⊢; omega)
 subst l; exact ⟨z,R⟩
end Spider

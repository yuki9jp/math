import Families
namespace Spider
set_option maxHeartbeats 12000000
set_option maxRecDepth 8000

def oddLab (h i j : Nat) :=
 if i≤h then (if j=0 then 4*h+2-i else h+1+i)
 else if j=0 then i-h else 4*h+2-i

def oddWt (h i j : Nat) :=
 if i≤h then (if j=0 then 4*h+2-i else 3*h+1-2*i)
 else if j=0 then i-h else 5*h+2-2*i

theorem odd_ok (h : Nat) (hh : 1≤h) :
 Graceful (2*h+1) 2 (mk 0 (oddLab h)) := by
 apply build (w:=oddWt h)
 · omega
 · unfold oddLab; intros; repeat' first | split | omega
 · unfold oddLab; intros; repeat' first | split at * | omega
 · intro i j hi hj
   rcases (show j=0 ∨ j=1 by omega) with rfl|rfl <;>
    simp [weight,mk,parent,oddLab,oddWt,diff] <;> split <;> omega
 · unfold oddWt; intros; repeat' first | split at * | omega

def evenLab (h i j : Nat) :=
 if i<h then (if j=0 then 4*h-i else h+2+i)
 else if i=2*h-1 then (if j=0 then h+1 else h)
 else if i=2*h-2 then (if j=0 then 3*h else 1)
 else if j=0 then i+2-h else 4*h-1-i

def evenWt (h i j : Nat) :=
 if i<h then (if j=0 then 4*h-i else 3*h-2-2*i)
 else if i=2*h-1 then (if j=0 then h+1 else 1)
 else if i=2*h-2 then (if j=0 then 3*h else 3*h-1)
 else if j=0 then i+2-h else 5*h-3-2*i

theorem even_ok (h : Nat) (hh : 2≤h) :
 Graceful (2*h) 2 (mk 0 (evenLab h)) := by
 apply build (w:=evenWt h)
 · omega
 · unfold evenLab; intros; repeat' first | split | omega
 · unfold evenLab; intros; repeat' first | split at * | omega
 · intro i j hi hj
   rcases (show j=0 ∨ j=1 by omega) with rfl|rfl <;>
    simp [weight,mk,parent,evenLab,evenWt,diff] <;>
    repeat' first | split | omega
 · unfold evenWt; intros; repeat' first | split at * | omega

theorem length_two (k : Nat) (hk : 3 ≤ k) : Goal k 2 := by
 apply reduce hk
 constructor
 · rcases (show k=2*(k/2) ∨ k=2*(k/2)+1 by omega) with h|h
   · have e := even_ok (k/2) (by omega)
     rw [← h] at e
     refine ⟨_,e,?_,?_⟩ <;> simp [mk,weight,parent,evenLab,diff,show 0<k/2 by omega,show 1<k/2 by omega] <;> omega
   · have e := odd_ok (k/2) (by omega)
     rw [← h] at e
     refine ⟨_,e,?_,?_⟩ <;> simp [mk,weight,parent,oddLab,diff,show 1≤k/2 by omega] <;> omega
 · intro j hj
   have : j=0 := by omega
   subst j
   constructor
   · refine ⟨_,same2 k 1 hk (by omega),?_,?_⟩ <;> simp [weight,parent,mk,two,diff] <;> omega
   · refine ⟨_,same2 k 0 hk (by omega),?_,?_⟩ <;> simp [weight,parent,mk,two,diff] <;> omega
#print axioms length_two
end Spider

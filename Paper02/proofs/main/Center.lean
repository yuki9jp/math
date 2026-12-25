import Cross
import Double
namespace Spider
set_option maxHeartbeats 12000000
set_option maxRecDepth 5000

def center (h : Nat) (w : Row) (i j : Nat) : Nat :=
 if i<2 then
  if j=0 then 6*h-i
  else if (i+(j-1))%2=0 then 5*h-1-w i (j-1) else h+w i (j-1)
 else if j%2=0 then 6*h-2-j/2 else 1+j/2

variable {h : Nat} {w : Row}
theorem centerV (H : Duo h w) (hh : 10≤h) (i j : Nat) (hi : i<3) (hj : j<2*h) :
 let z := center h w i j
 (i<2 ∧ j=0 ∧ z=6*h-i) ∨
 (i<2 ∧ 0<j ∧ (i+(j-1))%2=0 ∧ z=5*h-1-w i (j-1) ∧ 3*h≤z ∧ z≤5*h-2) ∨
 (i<2 ∧ 0<j ∧ (i+(j-1))%2=1 ∧ z=h+w i (j-1) ∧ h+1≤z ∧ z≤3*h-1) ∨
 (i=2 ∧ j%2=0 ∧ z=6*h-2-j/2 ∧ 5*h-1≤z ∧ z≤6*h-2) ∨
 (i=2 ∧ j%2=1 ∧ z=1+j/2 ∧ 1≤z ∧ z≤h) := by
 dsimp only
 by_cases a : i<2
 · by_cases b : j=0
   · left; simp [center,a,b]
   have := H.bound i (j-1) a (by omega)
   by_cases e : (i+(j-1))%2=0
   · right; left; simp [center,a,b,e]; omega
   · right; right; left; simp [center,a,b,e]; omega
 · right; right; right
   by_cases q : j%2=0
   · left; simp [center,a,q]; omega
   · right; simp [center,a,q]; omega

theorem centerW (H : Duo h w) (hh : 10≤h) (i j : Nat) (hi : i<3) (hj : j<2*h) :
 let z := wt 0 (center h w) i j
 let y := if j=0 then 0 else center h w i (j-1)
 ((center h w i j<3*h ↔ y<3*h) ↔ z=2*h) ∧
 ((i<2 ∧ j=0 ∧ z=6*h-i) ∨
  (i=0 ∧ j=1 ∧ z=2*h) ∨
  (i=1 ∧ j=1 ∧ z=4*h-2) ∨
  (i<2 ∧ 2≤j ∧ z=4*h-1-plus (w i) (j-2) ∧ 1≤z ∧ z≤4*h-3 ∧ z≠2*h) ∨
  (i=2 ∧ z=6*h-2-j ∧ 4*h-1≤z ∧ z≤6*h-2)) := by
 dsimp only
 have eq : wt 0 (center h w) i j =
    diff (center h w i j) (if j=0 then 0 else center h w i (j-1)) := by
   cases j <;> simp [wt,mk,weight,parent]
 rw [eq]
 by_cases a : i<2
 · by_cases b : j=0
   · subst j; simp [center,a,diff]; omega
   by_cases e : j=1
   · subst j
     rcases (show i=0 ∨ i=1 by omega) with rfl|rfl <;>
       simp [center,diff,H.start.1,H.start.2] <;> omega
   have x := H.bound i (j-1) a (by omega)
   have y := H.bound i (j-2) a (by omega)
   have z := H.miss i (j-2) a (by omega)
   simp only [plus,show j-2+1=j-1 by omega] at z
   refine ⟨?_,Or.inr (Or.inr (Or.inr (Or.inl ?_)))⟩ <;>
    simp only [center,if_pos a,if_neg b,if_neg (show j-1≠0 by omega),
     show j-1-1=j-2 by omega,plus,show j-2+1=j-1 by omega,diff]
   all_goals by_cases g : (i+(j-1))%2=0
   all_goals first | (simp only [if_pos g,if_neg (show (i+(j-2))%2≠0 by omega)]; omega) | (simp only [if_neg g,if_pos (show (i+(j-2))%2=0 by omega)]; omega)
 · have b : i=2 := by omega
   subst i
   by_cases e : j=0
   · subst j; simp [center,diff]; omega
   refine ⟨?_,Or.inr (Or.inr (Or.inr (Or.inr ?_)))⟩ <;>
     simp [center,diff,e] <;> split <;> split <;> omega

theorem centerOK (H : Duo h w) (hh : 10≤h) :
 Core 3 (2*h) (3*h) 0 1 (center h w) := by
 refine ⟨by omega,by omega,by decide,by decide,⟨?_,?_⟩,?_,⟨?_,?_⟩,?_⟩
 · intro i j hi hj; have := centerV H hh i j hi hj; dsimp only at this; omega
 · intro i j a b hi hj ha hb eq
   have P := centerV H hh i j hi hj
   have Q := centerV H hh a b ha hb
   dsimp only at P Q
   rcases P with X|X|X|X|X <;> rcases Q with Y|Y|Y|Y|Y <;> try omega
   all_goals
     have := H.inj i (j-1) a (b-1) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
     omega
 · intro i j hi hj; have := centerV H hh i j hi hj; dsimp only at this; omega
 · intro i j hi hj; have := (centerW H hh i j hi hj).2; omega
 · intro i j a b hi hj ha hb eq
   have P := (centerW H hh i j hi hj).2
   have Q := (centerW H hh a b ha hb).2
   rcases P with X|X|X|X|X <;> rcases Q with Y|Y|Y|Y|Y <;> try omega
   have := H.ei i (j-2) a (b-2) (by omega) (by omega) (by omega) (by omega) (by omega)
   omega
 · intro i j hi hj
   have P := (centerW H hh i j hi hj).1
   cases j <;> simpa [wt,mk,parent,weight] using P

theorem hub (k h : Nat) (hk : 3≤k) (hh : 10≤h) :
 Realizes k (2*h) (0,0) (1,0) := by
 obtain ⟨w,H⟩ := duos h hh
 apply place (centerOK H hh) hk (by omega) (by omega) (by simp [Valid]; omega) (by simp [Valid]; omega)
 · simp [wt,weight,parent,mk,center,diff]; omega
 · simp [wt,weight,parent,mk,center,diff]; omega
 · omega
#print axioms hub
end Spider

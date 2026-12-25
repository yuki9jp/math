import Rank
namespace Spider
set_option maxHeartbeats 6000000
def lab (n c : Nat) (w : SeqN) (j : Nat) :=
 if j%2=c%2 then w j else n-1-w j

structure Alt (n t : Nat) (p : SeqN) : Prop extends PathOK n p where
 side : ∀ j, j+1<n → ¬(p j<t ↔ p (j+1)<t)

theorem conv {n w} (h : Rank n w) (c : Nat) :
 Alt n ((n+1-c%2)/2) (lab n c w) ∧
 (∀ i, i<n → (lab n c w i<(n+1-c%2)/2 ↔ i%2=c%2)) ∧
 (∀ i, i+1<n → diff (lab n c w i) (lab n c w (i+1)) = n-1-plus w i) := by
 have S (i : Nat) (hi : i<n) : lab n c w i<(n+1-c%2)/2 ↔ i%2=c%2 := by
   have := h.bound i hi; unfold lab; split <;> omega
 have D (i : Nat) (hi : i+1<n) :
   diff (lab n c w i) (lab n c w (i+1))=n-1-plus w i := by
   have b := h.eb i hi
   unfold plus at *
   unfold lab diff; split <;> split <;> omega
 refine ⟨⟨⟨?_,?_,?_⟩,?_⟩,S,D⟩
 · intro i hi; have := h.bound i hi; unfold lab; split <;> omega
 · intro i j hi hj e
   have a := S i hi
   have b := S j hj
   have u := h.bound i hi
   have v := h.bound j hj
   apply h.inj i j hi hj (by omega)
   unfold lab at e a b
   split at e <;> split at e <;> simp_all <;> omega
 · intro i j hi hj e
   rw [D i hi,D j hj] at e
   have a := h.eb i hi; have b := h.eb j hj
   exact h.ei i j hi hj (by omega)
 · intro i hi; rw [S i (by omega),S _ hi]; omega

def armPos (l i j : Nat) := if i=0 then l-1-j else l+1+j
def edgePos (l i j : Nat) := if i=0 then l-1-j else l+j
def arms (l : Nat) (u : SeqN) : Row := fun i j => u (armPos l i j)
theorem armEnds {l : Nat} (p : SeqN) (i j : Nat) (hj : j<l) :
 let z := edgePos l i j
 let a := arms l p i j
 let b := if j=0 then p l else arms l p i (j-1)
 (a=p z ∧ b=p (z+1)) ∨ (b=p z ∧ a=p (z+1)) := by
 simp only [arms,armPos,edgePos]
 by_cases e : i=0
 · left; simp only [if_pos e, true_and]; split <;> congr 1 <;> omega
 · right; simp only [if_neg e]; constructor
   · split <;> congr 1 <;> omega
   · congr 1; omega

theorem wtArms {l : Nat} (p : SeqN) (i j : Nat) (hj : j<l) :
 wt (p l) (arms l p) i j = diff (p (edgePos l i j)) (p (edgePos l i j+1)) := by
 have h := armEnds p i j hj
 have E : wt (p l) (arms l p) i j =
   diff (arms l p i j) (if j=0 then p l else arms l p i (j-1)) := by
   cases j <;> simp [wt,parent,mk,weight]
 rw [E]; unfold diff; dsimp only at h; omega

theorem armsOK {l t p} (h : Alt (2*l+1) t p) (hc : p l<t) (ht : t≤2*l+1) :
 Core 2 l t (p l) 0 (arms l p) := by
 have b (i j : Nat) (hj : j<l) : edgePos l i j+1<2*l+1 := by unfold edgePos; split <;> omega
 have u (i j : Nat) (hj : j<l) : armPos l i j<2*l+1 := by unfold armPos; split <;> omega
 refine ⟨hc,ht,by decide,by decide,⟨?_,?_⟩,?_,⟨?_,?_⟩,?_⟩
 · intro i j hi hj; have := h.lt _ (u i j hj); unfold arms; omega
 · intro i j a z hi hj ha hz e
   have := h.inj _ _ (u i j hj) (u a z hz) e
   unfold armPos at this; split at this <;> split at this <;> omega
 · intro i j hi hj e
   have := h.inj _ l (u i j hj) (by omega) e
   unfold armPos at this; split at this <;> omega
 · intro i j hi hj
   rw [wtArms p i j hj]
   have H := b i j hj
   have x := h.lt (edgePos l i j) (by omega)
   have y := h.lt _ H
   have ne : p (edgePos l i j) ≠ p (edgePos l i j+1) := by
     intro e; have := h.inj _ _ (by omega) H e; omega
   unfold diff; omega
 · intro i j a z hi hj ha hz e
   rw [wtArms p i j hj,wtArms p a z hz] at e
   have := h.dinj _ _ (b i j hj) (b a z hz) e
   unfold edgePos at this; split at this <;> split at this <;> omega
 · intro i j hi hj
   have H := h.side _ (b i j hj)
   have E := armEnds p i j hj
   dsimp only at E ⊢
   omega
end Spider

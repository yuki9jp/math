import First
import Long
namespace Spider
set_option maxHeartbeats 5000000
variable {r l t c d k : Nat} {g : Row} {e f : Edge}

theorem place (H : Core r l t c d g) (hk : r≤k)
 (xlo : t≤c+(d+1)*l) (xhi : c+(d+1)*l<t+l)
 (he : Valid r l e) (hf : Valid r l f)
 (a : wt c g e.1 e.2=r*l) (b : wt c g f.1 f.2=r*l-1)
 (hd : d=0 ∨ l<r*l-1) : Realizes k l e f := by
 obtain ⟨p,P,z⟩ := firstAll l (c+(d+1)*l-t) (by omega)
 have h : t+p 0=c+(d+1)*l := by omega
 have hl := he.2
 have h0 : 0<r*l := Nat.mul_pos (Nat.zero_lt_of_lt he.1) (by omega)
 let s := k-r
 have eq : k=r+s := by unfold s; omega
 rw [eq]
 refine ⟨_,lift H P (by omega) h s,?_,?_⟩
 · change wt c (join r _ _) e.1 e.2 = _
   rw [wtJoin,join,if_pos he.1,wt_up H _ _ _ he.1 he.2,a,Nat.add_mul]
   unfold shifted; split <;> omega
 · change wt c (join r _ _) f.1 f.2 = _
   rw [wtJoin,join,if_pos hf.1,wt_up H _ _ _ hf.1 hf.2,b,Nat.add_mul]
   unfold shifted; split <;> omega

theorem viaPath (hk : 3≤k) (hl : 19≤l)
 (he : Valid 2 l e) (hf : Valid 2 l f)
 (ha : edgePos l e.1 e.2 < l)
 (hb : edgePos l e.1 e.2 + 1 = edgePos l f.1 f.2 ∨
       edgePos l f.1 f.2 + 1 = edgePos l e.1 e.2)
 (guard : l%2=1 ∨ edgePos l e.1 e.2+1<l) :
 Realizes k l e f := by
 let i := edgePos l e.1 e.2
 let j := edgePos l f.1 f.2
 change i+1=j ∨ j+1=i at hb
 change i<l at ha
 have R : ∃ w, Rank (2*l+1) w ∧ plus w i=0 ∧ plus w j=1 := by
   rcases hb with b|b
   · obtain ⟨w,U,_,x,y⟩ := longMark l i 0 hl ha (by decide)
     rw [← b]; exact ⟨w,U,x,y⟩
   · obtain ⟨w,U,_,x,y⟩ := longMark l j 1 hl (by omega) (by decide)
     rw [← b]; exact ⟨w,U,y,x⟩
 obtain ⟨w,U,x,y⟩ := R
 obtain ⟨A,B,D⟩ := conv U l
 have hc := (B l (by omega)).mpr rfl
 have ht : (2*l+1+1-l%2)/2 ≤ 2*l+1 := by omega
 have lo : (2*l+1+1-l%2)/2 ≤ lab (2*l+1) l w l + l := by
   change l%2=1 ∨ i+1<l at guard
   by_cases a : l%2=1
   · omega
   have pos : w l≠0 := by
     intro z
     unfold plus at x
     by_cases b : i%2=l%2
     · have := U.inj l i (by omega) (by omega) b.symm (by omega); omega
     · have := U.inj l (i+1) (by omega) (by omega) (by omega) (by omega); omega
   simp [lab]; omega
 apply place (armsOK A hc ht) (by omega) (by simpa using lo) (by simp; omega) he hf
 · rw [wtArms _ _ _ he.2,D i (by omega),x]; omega
 · rw [wtArms _ _ _ hf.2,D j (by omega),y]; omega
 · exact .inl rfl

theorem innerFirst (hk : 3≤k) (hl : 19≤l) : Realizes k l (0,0) (0,1) := by
 let w : SeqN := fun i => i/2
 have R : Rank (l+1) w := by
   have h (i : Nat) : plus w i=i := by simp [plus,w]; omega
   constructor
   · intros; unfold w; omega
   · intro i j hi hj he e; unfold w at e; omega
   · intro i hi; rw [h]; omega
   · intro i j hi hj e; rw [h,h] at e; exact e
 let p := lab (l+1) 0 w
 let t := (l+1+1-0%2)/2
 obtain ⟨A,B,D⟩ := conv R 0
 have h0 : p 0=0 := by simp [p,lab,w]
 let G : Row := fun _ j => p (j+1)
 have E (i j : Nat) : wt 0 G i j=diff (p j) (p (j+1)) := by
   cases j <;> simp [G,wt,weight,mk,parent,diff,h0] <;> omega
 have W (i j : Nat) (hj : j<l) : wt 0 G i j=l-j := by
   rw [E]; unfold p; rw [D j (by omega)]; simp [plus,w]; omega
 have H : Core 1 l t 0 0 G := by
   have I (i j : Nat) (hi : i<l) (hj : j<l) : p (i+1)=p (j+1) → i=j := by
     intro e; have := A.inj (i+1) (j+1) (by omega) (by omega) e; omega
   refine ⟨by unfold t; omega,by unfold t; omega,by decide,by decide,⟨?_,?_⟩,?_,⟨?_,?_⟩,?_⟩
   · intro i j hi hj; have b : p (j+1)<l+1 := A.lt _ (by omega); unfold G; omega
   · intro i j a b hi hj ha hb e; exact ⟨by omega,I j b hj hb e⟩
   · intro i j hi hj e; have := A.inj (j+1) 0 (by omega) (by omega) (show p (j+1)=p 0 from e.trans h0.symm); omega
   · intro i j hi hj; rw [W i j hj]; omega
   · intro i j a b hi hj ha hb e; rw [W i j hj,W a b hb] at e; omega
   · intro i j hi hj
     have S : ¬(p j<t ↔ p (j+1)<t) := A.side j (by omega)
     cases j <;> simp [G,h0] at S ⊢ <;> omega
 apply place H (by omega) (by unfold t; omega) (by unfold t; omega) (by simp [Valid]; omega) (by simp [Valid]; omega)
 · simp [W 0 0 (by omega)]
 · simp [W 0 1 (by omega)]
 · exact .inl rfl
end Spider

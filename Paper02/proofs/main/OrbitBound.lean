import SpiderConsequences
namespace Spider
namespace OrbitBound

-- Even the weaker comparison below separates the chosen labels.
def Rel (k l : Nat) (F G : Label) : Prop :=
  ∀ e, Valid k l e → ∃ d, Valid k l d ∧ d.2 = e.2 ∧ weight G d = weight F e

def code (l : Nat) (e f : Edge) :=
  if e.2 = f.2 then 0 else if e.2 < f.2 then f.2 else e.2 + l - 1

def Mark (k l i : Nat) (F : Label) :=
  GoodLabels k l F ∧ ∃ e f, Valid k l e ∧ Valid k l f ∧
    weight F e = k*l ∧ weight F f = k*l-1 ∧ code l e f = i

theorem uniqueCode {k l i j : Nat} {F G : Label}
    (a : Mark k l i F) (b : Mark k l j G) (r : Rel k l F G) : i = j := by
  obtain ⟨_,e,f,he,hf,ae,af,ci⟩ := a
  obtain ⟨H,u,v,hu,hv,bu,bv,cj⟩ := b
  obtain ⟨s,hs,ds,ws⟩ := r e he
  obtain ⟨t,ht,dt,wt⟩ := r f hf
  have es : s=u := H.2.2.1 s u hs hu (ws.trans (ae.trans bu.symm))
  have et : t=v := H.2.2.1 t v ht hv (wt.trans (af.trans bv.symm))
  subst s
  subst t
  unfold code at ci cj
  rw [ds,dt] at cj
  exact ci.symm.trans cj

theorem realizeCode (k l : Nat) (hk : 3≤k) (hl : 2≤l)
    (i : Fin (2*l-1)) : ∃ F, Mark k l i.val F := by
  have hi := i.isLt
  have make (e f : Edge) (he : Valid k l e) (hf : Valid k l f)
      (hne : e ≠ f) (adj : ∃ v, Incident v e ∧ Incident v f)
      (hc : code l e f = i.val) : ∃ F, Mark k l i.val F := by
    obtain ⟨F,A,B,C,D⟩ := ordered_bijections k l hk hl e f he hf hne adj
    exact ⟨F,⟨A,B⟩,e,f,he,hf,C,D,hc⟩
  by_cases h : i.val = 0
  · exact make (0,0) (1,0) ⟨by omega,by omega⟩ ⟨by omega,by omega⟩
      (by decide) ⟨none,.inr rfl,.inr rfl⟩ (by simp [code,h])
  have nextPair (d : Nat) (hd : 1 ≤ d) (dl : d < l) :
      Valid k l (0,d-1) ∧ Valid k l (0,d) ∧
      ((0,d-1) : Edge) ≠ (0,d) ∧ parent (0,d) = some (0,d-1) := by
    simp [Valid,parent,show d ≠ 0 by omega] <;> omega
  by_cases small : i.val < l
  · obtain ⟨a,b,c,d⟩ := nextPair i.val (by omega) small
    exact make _ _ a b c ⟨_,.inl rfl,.inr d.symm⟩
      (by simp [code,show i.val-1 ≠ i.val by omega,show i.val-1 < i.val by omega])
  · let t := i.val-l+1
    obtain ⟨a,b,c,d⟩ := nextPair t (by unfold t; omega) (by unfold t; omega)
    exact make _ _ b a (Ne.symm c) ⟨_,.inr d.symm,.inl rfl⟩
      (by simp [code,show t ≠ t-1 by unfold t; omega,show ¬ (t < t-1) by omega]
          <;> unfold t <;> omega)

theorem many (k l : Nat) (hk : 3≤k) (hl : 2≤l) :
    ∃ A : Fin (2*l-1) → Label, (∀ i, GoodLabels k l (A i)) ∧
      ∀ i j, Rel k l (A i) (A j) → i=j := by
  let A := fun i => Classical.choose (realizeCode k l hk hl i)
  have spec (i : Fin (2*l-1)) : Mark k l i.val (A i) := Classical.choose_spec (realizeCode k l hk hl i)
  exact ⟨A,fun i => (spec i).1,fun i j h => Fin.ext (uniqueCode (spec i) (spec j) h)⟩

#check uniqueCode
#print axioms uniqueCode
#check realizeCode
#print axioms realizeCode
#check many
#print axioms many
end OrbitBound
end Spider

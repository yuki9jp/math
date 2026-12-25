-- Put this file next to Audit.lean in the previously checked SpiderLean project.
import Audit
namespace Spider
set_option maxHeartbeats 6000000

def GoodLabels (k l : Nat) (F : Label) :=
  BijectionOn (InTree k l) F (fun x => x≤k*l) ∧
  BijectionOn (Valid k l) (weight F) (fun x => 1≤x ∧ x≤k*l)

theorem mirrorGood {k l : Nat} {F : Label} (H : GoodLabels k l F) :
    GoodLabels k l (fun x => k*l-F x) := by
  have eq (e : Edge) (he : Valid k l e) : weight (fun x => k*l-F x) e=weight F e := by
    obtain ⟨a,b,_⟩ := endpoints k l e he
    have x : F (some e)≤k*l := H.1.1 _ a
    have y : F (parent e)≤k*l := H.1.1 _ b
    change diff (k*l-F (some e)) (k*l-F (parent e)) = diff (F (some e)) (F (parent e))
    unfold diff
    omega
  constructor
  · refine ⟨fun _ _ => Nat.sub_le _ _,?_,?_⟩
    · intro x y hx hy h
      have u : F x≤k*l := H.1.1 _ hx
      have v : F y≤k*l := H.1.1 _ hy
      change k*l-F x = k*l-F y at h
      exact H.1.2.1 _ _ hx hy (by omega)
    · intro y hy
      change y≤k*l at hy
      obtain ⟨x,hx,e⟩ := H.1.2.2 (k*l-y) (Nat.sub_le _ _)
      exact ⟨x,hx,by change k*l-F x = y; omega⟩
  · refine ⟨?_,?_,?_⟩
    · intro e he; rw [eq e he]; exact H.2.1 _ he
    · intro e f he hf h
      rw [eq e he,eq f hf] at h
      exact H.2.2.1 _ _ he hf h
    · intro y hy
      obtain ⟨e,he,h⟩ := H.2.2.2 _ hy
      exact ⟨e,he,(eq e he).trans h⟩

def Across (x y : Vertex) (e : Edge) :=
  (x=some e ∧ y=parent e) ∨ (x=parent e ∧ y=some e)

theorem acrossData {k l : Nat} {F : Label} {x y : Vertex} {e : Edge}
    (h : Across x y e) (he : Valid k l e) :
    InTree k l x ∧ InTree k l y ∧ Incident y e ∧ weight F e=diff (F x) (F y) := by
  obtain ⟨a,b,_⟩ := endpoints k l e he
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact ⟨a,b,.inr rfl,rfl⟩
  · exact ⟨b,a,.inl rfl,by unfold weight diff; omega⟩

theorem tripleLabels (k l : Nat) (hk : 3≤k) (hl : 2≤l)
    (x y z : Vertex) (e f : Edge) (he : Valid k l e) (hf : Valid k l f)
    (hne : e≠f) (ex : Across x y e) (fz : Across z y f) :
    ∃ F, GoodLabels k l F ∧ F x=0 ∧ F y=k*l ∧ F z=1 := by
  have hq : 2≤k*l := Nat.le_trans hl (by
    simpa using Nat.mul_le_mul_right l (show 1≤k by omega))
  have adj : ∃ v, Incident v e ∧ Incident v f :=
    ⟨y,(acrossData (F:=fun _ => 0) ex he).2.2.1,(acrossData (F:=fun _ => 0) fz hf).2.2.1⟩
  obtain ⟨F,V,W,h1,h2⟩ := ordered_bijections k l hk hl e f he hf hne adj
  obtain ⟨a,b,_,u⟩ := acrossData (F:=F) ex he
  obtain ⟨c,_,_,v⟩ := acrossData (F:=F) fz hf
  have X : F x≤k*l := V.1 _ a
  have Y : F y≤k*l := V.1 _ b
  have Z : F z≤k*l := V.1 _ c
  unfold diff at u v
  by_cases h : F x=0
  · exact ⟨F,⟨V,W⟩,h,by omega,by omega⟩
  · exact ⟨fun t => k*l-F t,mirrorGood (F:=F) ⟨V,W⟩,
      by change k*l-F x = 0; omega,
      by change k*l-F y = k*l; omega,
      by change k*l-F z = 1; omega⟩

theorem oneAt (k l : Nat) (hk : 3≤k) (hl : 2≤l) (z : Vertex) (hz : InTree k l z) :
    ∃ F, GoodLabels k l F ∧ F z=1 := by
  have aux : ∃ x y e f, Valid k l e ∧ Valid k l f ∧ e≠f ∧ Across x y e ∧ Across z y f := by
    cases z with
    | none =>
      exact ⟨some (0,1),some (0,0),(0,1),(0,0),by simp [Valid,Across,parent] <;> omega⟩
    | some z =>
      obtain ⟨i,j⟩ := z
      simp [InTree,Valid] at hz
      cases j with
      | zero =>
        let b := if i=0 then 1 else 0
        have hb : b<k ∧ b≠i := by unfold b; split <;> omega
        exact ⟨some (b,0),none,(b,0),(i,0),by simp [Valid,Across,parent] <;> omega⟩
      | succ j =>
        exact ⟨parent (i,j),some (i,j),(i,j),(i,j+1),by
          simp [Valid,Across,parent] <;> omega⟩
  obtain ⟨x,y,e,f,he,hf,ne,a,b⟩ := aux
  obtain ⟨F,H,_,_,h⟩ := tripleLabels k l hk hl x y z e f he hf ne a b
  exact ⟨F,H,h⟩

#check mirrorGood
#print axioms mirrorGood
#check tripleLabels
#print axioms tripleLabels
#check oneAt
#print axioms oneAt
end Spider

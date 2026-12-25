import OrbitBound
namespace Spider
set_option maxHeartbeats 6000000
theorem twoSteps (k l : Nat) (hk : 3≤k) (hl : 2≤l) (z : Vertex) (hz : InTree k l z) :
    ∃ x y e f, Valid k l e ∧ Valid k l f ∧ e≠f ∧ Across x y e ∧ Across z y f := by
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

theorem zeroAt (k l : Nat) (hk : 3≤k) (hl : 2≤l) (z : Vertex) (hz : InTree k l z) :
    ∃ F, GoodLabels k l F ∧ F z=0 := by
  obtain ⟨x,y,e,f,he,hf,ne,a,b⟩ := twoSteps k l hk hl z hz
  obtain ⟨F,H,h,_,_⟩ := tripleLabels k l hk hl z y x f e hf he (Ne.symm ne) b a
  exact ⟨F,H,h⟩

theorem edgeEnds (k l : Nat) (hk : 3≤k) (hl : 2≤l)
    (x y : Vertex) (e : Edge) (he : Valid k l e) (xy : Across x y e) :
    ∃ F, GoodLabels k l F ∧ F x=0 ∧ F y=k*l := by
  have aux : ∃ z f, Valid k l f ∧ e≠f ∧ Across z (parent e) f := by
    obtain ⟨i,j⟩ := e
    change i<k ∧ j<l at he
    cases j with
    | zero =>
      let b := if i=0 then 1 else 0
      have hb : b<k ∧ b≠i := by unfold b; split <;> omega
      exact ⟨some (b,0),(b,0),⟨hb.1,by omega⟩,
        fun h => hb.2 (congrArg Prod.fst h.symm), Or.inl ⟨rfl,rfl⟩⟩
    | succ j =>
      refine ⟨parent (i,j),(i,j),⟨he.1,by omega⟩,?_,Or.inr ⟨rfl,rfl⟩⟩
      intro h
      have bad : j+1=j := congrArg Prod.snd h
      omega
  obtain ⟨z,f,hf,ne,hz⟩ := aux
  obtain ⟨F,H,a,b,_⟩ := tripleLabels k l hk hl (some e) (parent e) z e f he hf ne
    (Or.inl ⟨rfl,rfl⟩) hz
  rcases xy with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact ⟨F,H,a,b⟩
  · exact ⟨fun v => k*l-F v,mirrorGood H,by simp [b],by simp [a]⟩

#check zeroAt
#print axioms zeroAt
#check edgeEnds
#print axioms edgeEnds
end Spider

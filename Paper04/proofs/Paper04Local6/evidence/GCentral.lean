import GPeel
namespace Displacement
set_option maxHeartbeats 30000000
set_option maxRecDepth 12000
namespace Data
variable (P : Data)
def gain (i j : Bool) : ℕ := if i=j then 2 else 4

lemma central (i j v w : Bool) (e f : List Ed)
    (I : i≠v) (J : j≠w) (E : P.rest 0 i j e) (F : P.rest 0 v w f) :
    gain i j ≤ missing f e := by
  have hp := P.large
  let a : ℤ := if i then 0 else 1
  let b : ℤ := if j then 2*P.h+1 else 2*P.h
  have ra : P.reg 0 i j a ∧ ¬P.reg 0 v w a := by
    cases i <;> cases v <;> (try contradiction) <;> simp [reg,a] <;> (try split_ifs) <;> omega
  have rb : P.reg 0 i j b ∧ ¬P.reg 0 v w b := by
    cases j <;> cases w <;> (try contradiction) <;> simp [reg,b] <;> (try split_ifs) <;> omega
  have ab : a≠b := by unfold a b; split_ifs <;> omega
  obtain ⟨r,c⟩ := coverage E
  obtain ⟨u,t⟩ := coverage F
  obtain ⟨x,hx,X⟩ := (r a).mp ra.1
  obtain ⟨y,hy,Y⟩ := (r b).mp rb.1
  let S := e.toFinset \ f.toFinset
  have mx : x ∈ S := Finset.mem_sdiff.mpr ⟨List.mem_toFinset.mpr hx,
    fun h => ra.2 ((u a).mpr ⟨x,List.mem_toFinset.mp h,X⟩)⟩
  have my : y ∈ S := Finset.mem_sdiff.mpr ⟨List.mem_toFinset.mpr hy,
    fun h => rb.2 ((u b).mpr ⟨y,List.mem_toFinset.mp h,Y⟩)⟩
  have xy : x≠y := by intro eq; rw [eq] at X; omega
  apply le_trans _ (countMissing e f)
  change gain i j ≤ S.card
  by_cases eq : i=j
  · have sub : ({x,y} : Finset Ed) ⊆ S := by intro u hu; simp only [Finset.mem_insert, Finset.mem_singleton] at hu; rcases hu with rfl | rfl <;> assumption
    have h := Finset.card_le_card sub
    simpa [gain,eq,xy] using h
  have ij : (!j)=i ∧ (!i)=j := by revert eq; cases i <;> cases j <;> decide
  have vw : (!w)=v ∧ (!v)=w := by
    revert I J eq
    cases i <;> cases j <;> cases v <;> cases w <;> decide
  rw [ij.1,ij.2] at c
  rw [vw.1,vw.2] at t
  obtain ⟨z,hz,Z⟩ := (c a).mp ra.1
  obtain ⟨q,hq,Q⟩ := (c b).mp rb.1
  have mz : z ∈ S := Finset.mem_sdiff.mpr ⟨List.mem_toFinset.mpr hz,
    fun h => ra.2 ((t a).mpr ⟨z,List.mem_toFinset.mp h,Z⟩)⟩
  have mq : q ∈ S := Finset.mem_sdiff.mpr ⟨List.mem_toFinset.mpr hq,
    fun h => rb.2 ((t b).mpr ⟨q,List.mem_toFinset.mp h,Q⟩)⟩
  have sep : b-a=2*P.h := by
    cases i <;> cases j <;> simp [a,b] at eq ⊢ <;> omega
  have B (z : Ed) (hz : z ∈ e) :
      z.2≠z.1 ∧ z.2-z.1<2*P.h ∧ z.1-z.2<2*P.h := by
    have h := bounded (P.remCap 0) E z hz
    have neq : ∀ (D : List ℤ) (R C : Region) (es : List Ed),
        (∀ d ∈ D, 0<d) → real R C D es → z ∈ es → z.2≠z.1 := by
      intro D
      induction D with
      | nil => intro R C es _ g m; rw [real] at g; simp [g.1] at m
      | cons d ds ih =>
        intro R C es pos g m
        rw [real] at g
        obtain ⟨l,r',tail,_,rfl,G⟩ := g
        have pd := pos d (by simp)
        simp only [pair,List.mem_cons] at m
        rcases m with h1|h2|h3
        · rw [h1]; dsimp; omega
        · rw [h2]; dsimp; omega
        · exact ih _ _ _ (fun d' hd => pos d' (by simp [hd])) G h3
    exact ⟨neq (P.remD 0) (P.reg 0 i j) (P.reg 0 (!j) (!i)) e (fun d hd => (P.remCap 0 d hd).1) E hz,by omega,by omega⟩
  have bx := B x hx
  have by' := B y hy
  have xz : x≠z := by intro h; rw [← h] at Z; omega
  have xq : x≠q := by intro h; rw [← h] at Q; omega
  have yz : y≠z := by intro h; rw [← h] at Z; omega
  have yq : y≠q := by intro h; rw [← h] at Q; omega
  have zq : z≠q := by intro h; rw [← h] at Q; omega
  have sub : ({x,y,z,q} : Finset Ed) ⊆ S := by intro u hu; simp only [Finset.mem_insert, Finset.mem_singleton] at hu; rcases hu with rfl | rfl | rfl | rfl <;> assumption
  have h := Finset.card_le_card sub
  simpa [gain,eq,xy,xz,xq,yz,yq,zq] using h


end Data
end Displacement

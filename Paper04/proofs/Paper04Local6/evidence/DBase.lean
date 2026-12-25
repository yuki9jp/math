import DCase11
namespace DeficitTwoFull
set_option maxRecDepth 16000
set_option maxHeartbeats 60000000
theorem baseDifferent (i j : Bool) {es : List Ed} (H : rest 0 i j es) : j=(!i) := by
  cases i <;> cases j
  · exact False.elim (choices00 _ H)
  · rfl
  · rfl
  · exact False.elim (choices11 _ H)

theorem baseSeparate (e f : List Ed) (A : rest 0 false true e) (B : rest 0 true false f)
    (z : Ed) (hz : z ∈ e) (hw : z ∈ f) : False := by
  let good : Ed → Bool := fun z => decide (z ∈ ([(1,3),(2,4),(3,7),(4,2),(5,1),(7,5),
    (1,5),(3,1),(5,7),(7,3)] : List Ed))
  have X : ∀ x ∈ e, good x=true := by
    rcases choices01 _ A with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp [pair,good]
  have Y : ∀ x ∈ f, good x=false := by
    rcases choices10 _ B with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp [pair,good]
  exact Bool.noConfusion ((X z hz).symm.trans (Y z hw))

theorem baseExists (i : Bool) : ∃ es, rest 0 i (!i) es := by
  cases i
  · refine ⟨pair 4 1 3 (pair 2 2 1 (pair 2 5 2 [])), (endCase _ _ _).mpr ⟨1,3,2,1,5,2,?_,rfl⟩⟩
    simp [core,admissible,reg,dropAt]
  · refine ⟨pair 4 0 2 (pair 2 3 0 (pair 2 4 3 [])), (endCase _ _ _).mpr ⟨0,2,3,0,4,3,?_,rfl⟩⟩
    simp [core,admissible,reg,dropAt]

theorem opposite (k : Nat) (i j : Bool) {es : List Ed} (H : rest k i j es) : j=(!i) := by
  induction k generalizing i j es with
  | zero => exact baseDifferent i j H
  | succ k ih =>
    obtain ⟨t,_,T⟩ := (peel _ _ _ _).mp H
    have h := ih _ _ T
    cases i <;> cases j
    · exact Bool.noConfusion h
    · rfl
    · rfl
    · exact Bool.noConfusion h

theorem existsRest (k : Nat) (i : Bool) : ∃ es, rest k i (!i) es := by
  induction k generalizing i with
  | zero => exact baseExists i
  | succ k ih =>
    obtain ⟨t,T⟩ := ih (!i)
    exact ⟨_,(peel _ _ _ _).mpr ⟨t,rfl,T⟩⟩


end DeficitTwoFull

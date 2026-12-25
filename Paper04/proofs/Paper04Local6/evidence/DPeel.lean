import DStart
namespace DeficitTwoFull
set_option maxRecDepth 16000
set_option maxHeartbeats 60000000
theorem peel (k : Nat) (i j : Bool) (es : List Ed) :
    rest (k+1) i j es ↔ ∃ t, es=pair (2*(k:Int)+7) (later k i) (later k (!j)) t ∧
    rest k (!i) (!j) t := by
  let d := 2*(k:Int)+7
  have trim :
      dropAt (reg (k+1) i j) (later k i) (later k (!j)+d) = reg k (!i) (!j) ∧
      dropAt (reg (k+1) (!j) (!i)) (later k i+d) (later k (!j)) = reg k (!(!j)) (!(!i)) := by
    cases i <;> cases j <;> constructor <;> funext z <;> apply propext <;>
      simp [dropAt,reg,later,d] <;> omega
  unfold rest
  rw [remD,real]
  constructor
  · rintro ⟨x,y,t,A,E,H⟩
    have hx : x=later k i ∧ y=later k (!j) := by
      cases i <;> cases j <;> simp [admissible,reg,later] at A ⊢ <;> omega
    obtain ⟨rfl,rfl⟩ := hx
    rw [trim.1,trim.2] at H
    exact ⟨t,E,H⟩
  · rintro ⟨t,E,H⟩
    refine ⟨later k i,later k (!j),t,?_,E,?_⟩
    · cases i <;> cases j <;> simp [admissible,reg,later] <;> omega
    · rw [trim.1,trim.2]; exact H

-- The small central assignment has three positive and three negative edges.

end DeficitTwoFull

import DMissing
namespace DeficitTwoFull
set_option maxRecDepth 16000
set_option maxHeartbeats 60000000
inductive Route (k : Nat) (ds : List Int) (r : Nat) (e : List Ed) : List Ed → Prop
  | refl : Route k ds r e e
  | step {f g : List Ed} : Route k ds r e f →
      real (box k) (box k) ds g → missing g f ≤ r → Route k ds r e g

def connectsAll (k r : Nat) : Prop :=
  ∀ ds : List Int, ds.length=k+4 → ds.sum+2=((k:Int)+4)*((k:Int)+4) →
    (∀ d ∈ ds, 0<d) → ∀ e f, real (box k) (box k) ds e →
      real (box k) (box k) ds f → Route k ds r e f

theorem positive (k : Nat) : ∀ d ∈ weights k, 0<d := by
  have H : ∀ d ∈ remD k, 0<d := by
    induction k with
    | zero => simp [remD]
    | succ k ih =>
      intro d hd
      rw [remD] at hd
      rcases List.mem_cons.mp hd with rfl|h
      · omega
      · exact ih d h
  intro d hd
  unfold weights at hd
  rcases List.mem_cons.mp hd with rfl|h
  · omega
  · exact H d h

theorem routeWalk (k r : Nat) (hr : r<2*k+8) (e f : List Ed)
    (he : vertex k e) (H : Route k (weights k) r e f) :
    vertex k f ∧ Walk k e f := by
  induction H with
  | refl => exact ⟨he,.refl⟩
  | @step f g _ hg hm ih =>
    have hf := width (weights k) (box k) (box k) f ih.1
    have sz := (deficit k).1
    exact ⟨hg,.step ih.2 hg (missCommon g f (by omega))⟩

-- Sharp universal Hamming threshold over every symmetric displacement
-- multiset of deficit two, expressed using signed edge pairs.
theorem threshold (k r : Nat) : connectsAll k r ↔ 2*k+8≤r := by
  constructor
  · intro H
    by_cases h : r<2*k+8
    · obtain ⟨e,f,E,F,X⟩ := disconnected k
      have R := H (weights k) (deficit k).1 (deficit k).2 (positive k) e f E F
      exact False.elim (X (routeWalk k r h e f E R).2)
    · omega
  · intro h ds len _ _ e f E F
    have sz := width ds _ _ e E
    have b := missBound f e
    exact .step .refl F (by omega)

#check width
#print axioms width
#check threshold
#print axioms threshold

#check deficit
#print axioms deficit
#check partition
#print axioms partition
#check noOverlap
#print axioms noOverlap
#check disconnected
#print axioms disconnected
end DeficitTwoFull

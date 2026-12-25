import GCentral
namespace Displacement
set_option maxHeartbeats 30000000
set_option maxRecDepth 12000
namespace Data
variable (P : Data)
theorem far (k : ℕ) (i j v w : Bool) (e f : List Ed)
    (I : i≠v) (J : j≠w) (E : P.rest k i j e) (F : P.rest k v w f) :
    2*k + gain i j ≤ missing f e := by
  have hp := P.large
  induction k generalizing i j v w e f with
  | zero => simpa using P.central i j v w e f I J E F
  | succ k ih =>
    have same : gain (!i) (!j) = gain i j := by cases i <;> cases j <;> decide
    obtain ⟨a,rfl,A⟩ := (P.peel _ _ _ _).mp E
    obtain ⟨b,rfl,B⟩ := (P.peel _ _ _ _).mp F
    have h := ih (!i) (!j) (!v) (!w) a b (by simpa using I) (by simpa using J) A B
    rw [two (2*(k:ℤ)+2*P.h+1) (later k i) (later k (!j)) (later k v) (later k (!w)) a b (by omega)
      (by cases i <;> cases v <;> simp [later] at I ⊢ <;> omega)
      (by cases j <;> cases w <;> simp [later] at J ⊢ <;> omega)]
    · omega
    · intro z hz
      have := bounded (P.remCap k) A z hz
      omega
    · intro z hz
      have := bounded (P.remCap k) B z hz
      omega

def side (k : ℕ) (i : Bool) (e : List Ed) :=
  ∃ j t, e=pair (2*(k:ℤ)+2*P.h) (first k i) (first k (!j)) t ∧ P.rest k i j t

theorem distant {s : Bool} (H : P.Seed s) (k : ℕ) (e f : List Ed)
    (A : P.side k false e) (B : P.side k true f) : 2*k+2+(if s then 2 else 4) ≤ missing f e := by
  obtain ⟨i,a,rfl,E⟩ := A
  obtain ⟨j,b,rfl,F⟩ := B
  have hi := (P.extendSeed H k false i).mp ⟨a,E⟩
  have hj := (P.extendSeed H k true j).mp ⟨b,F⟩
  have ne : i≠j := by rw [hi,hj]; cases s <;> decide
  have bonus : gain false i = (if s then 2 else 4) := by rw [hi]; cases s <;> decide
  have h := P.far k false i true j a b (by decide) ne E F
  have hp := P.large
  rw [two (2*(k:ℤ)+2*P.h) (first k false) (first k (!i)) (first k true) (first k (!j)) a b (by omega) (by simp [first] <;> omega)
    (by cases i <;> cases j <;> simp [first] at ne ⊢ <;> omega)
    (bounded (P.remCap k) E) (bounded (P.remCap k) F)]
  omega

end Data


end Displacement

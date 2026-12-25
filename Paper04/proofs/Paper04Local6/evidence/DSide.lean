import DBound
namespace DeficitTwoFull
set_option maxRecDepth 16000
set_option maxHeartbeats 60000000
def side (k : Nat) (i : Bool) (e : List Ed) :=
  ∃ t, e=pair (2*(k:Int)+6) (first k i) (first k i) t ∧ rest k i (!i) t

theorem partition (k : Nat) (e : List Ed) :
    vertex k e ↔ side k false e ∨ side k true e := by
  rw [start]
  constructor
  · rintro ⟨i,j,t,E,T⟩
    have hj := opposite _ _ _ T
    subst j
    cases i
    · exact Or.inl ⟨t,E,T⟩
    · exact Or.inr ⟨t,E,T⟩
  · rintro (⟨t,E,T⟩|⟨t,E,T⟩)
    · exact ⟨false,true,t,E,T⟩
    · exact ⟨true,false,t,E,T⟩

theorem both (k : Nat) (i : Bool) : ∃ e, side k i e := by
  obtain ⟨t,T⟩ := existsRest k i
  exact ⟨_,t,rfl,T⟩

theorem noOverlap (k : Nat) (e f : List Ed) (A : side k false e) (B : side k true f)
    (z : Ed) (he : z ∈ e) (hf : z ∈ f) : False := by
  obtain ⟨t,rfl,T⟩ := A
  obtain ⟨u,rfl,U⟩ := B
  refine separateStep (2*(k:Int)+6) (first k false) (first k true) (by omega)
    (by simp [first] <;> omega) t u z ?_ ?_ (separated k t u T U z) he hf
  · intro h; have := bound _ _ _ _ T z h; omega
  · intro h; have := bound _ _ _ _ U z h; omega

-- A sub-full Hamming move must preserve some ordered pair.
inductive Walk (k : Nat) (e : List Ed) : List Ed → Prop
  | refl : Walk k e e
  | step {f g : List Ed} : Walk k e f → vertex k g →
      (∃ z, z ∈ f ∧ z ∈ g) → Walk k e g

theorem disconnected (k : Nat) :
    ∃ e f, vertex k e ∧ vertex k f ∧ ¬Walk k e f := by
  obtain ⟨e,E⟩ := both k false
  obtain ⟨f,F⟩ := both k true
  refine ⟨e,f,(partition k e).mpr (.inl E),(partition k f).mpr (.inr F),?_⟩
  have stay (g : List Ed) (w : Walk k e g) : side k false g := by
    induction w with
    | refl => exact E
    | step _ V Z ih =>
      rcases (partition k _).mp V with h|h
      · exact h
      · obtain ⟨z,hz,uz⟩ := Z
        exact False.elim (noOverlap k _ _ ih h z hz uz)
  intro w
  have h := stay f w
  have mem : ∃ z, z ∈ f := by
    obtain ⟨t,eq,T⟩ := F
    rw [eq]; unfold pair
    exact ⟨_,List.mem_cons_self ..⟩
  obtain ⟨z,hz⟩ := mem
  exact noOverlap k f f h F z hz hz

theorem deficit (k : Nat) :
    (weights k).length=k+4 ∧ (weights k).sum+2=((k:Int)+4)*((k:Int)+4) := by
  have aux : (remD k).length=k+3 ∧ (remD k).sum+1=((k:Int)+3)*((k:Int)+3) := by
    induction k with
    | zero => decide
    | succ k ih =>
      simp only [remD,List.length_cons,List.sum_cons,show ((k+1 : Nat):Int)=(k:Int)+1 by omega]
      rw [show ((k:Int)+1+3)=((k:Int)+3)+1 by omega,Int.add_mul,Int.mul_add]
      simp only [Int.one_mul,Int.mul_one]
      omega
  simp only [weights,List.length_cons,List.sum_cons]
  rw [show ((k:Int)+4)=((k:Int)+3)+1 by omega,Int.add_mul,Int.mul_add]
  simp only [Int.one_mul,Int.mul_one]
  omega


-- The edge list may be ordered in several ways when displacements repeat.
-- Missing directed pairs count exactly the positions with different images.

end DeficitTwoFull

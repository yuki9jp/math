import SixModel
namespace SixStd
set_option maxHeartbeats 80000000
set_option maxRecDepth 16000
variable {a M : Nat} {p : Nat → Nat}

theorem big (H : Extension a M p) (u : Nat) (h : a ≤ u ∧ u ≤ M)
    (hu : M < u+a) : p u=0 := by
  suffices ∀ n v, M-v=n → (a ≤ v ∧ v ≤ M) → M<v+a → p v=0 from
    this (M-u) u rfl h hu
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro v nv hv vg
    obtain ⟨z,hz,w⟩ := H.surj v hv
    have hz' : a ≤ z ∧ z ≤ M := hz
    have hp := H.parent z hz'
    have za := hz.1
    have zm := hz.2
    have va := hv.1
    have vm := hv.2
    have := H.pos
    unfold wt gap at w
    by_cases l : v<z
    · have h0 := ih (M-z) (by omega) z rfl hz' (by omega)
      omega
    · have eq : z=v := by omega
      subst z; omega

-- A high demand v has a preimage z either above v, equal to v
-- with old parent 0, or small with parent z+v.
theorem source (H : Extension a M p) (v : Nat) (h : a≤v) (g : v≤M) :
    ∃ z, a≤z ∧ z≤M ∧ p z≤M ∧ (p z+v=z ∨ z+v=p z) ∧
      (M<z+a → p z=0) := by
  obtain ⟨z,hz,w⟩ := H.surj v ⟨h,g⟩
  have Z : a ≤ z ∧ z ≤ M := hz
  refine ⟨z,hz.1,hz.2,H.parent _ Z,?_,big H z Z⟩
  unfold wt gap at w
  omega

variable {l : Nat} {v : Nat → Nat}
def inner (p v : Nat → Nat) (i : Nat) := wt p (v (i+2))

theorem tailBox (H : Extension a M p) (C : Chain a M l p v)
    (i : Nat) (hi : i ≤ l) :
    a ≤ v (i+1) ∧ v (i+1)+a ≤ M ∧ a ≤ p (v (i+1)) := by
  have h := C.mem (i+1) (by omega)
  have u := h
  have z := (C.mem i (by omega)).1
  have e := C.step i hi
  have ha := H.pos
  have b := big H _ h
  refine ⟨u.1,?_,by omega⟩
  by_cases t : M < v (i+1)+a
  · have := b t
    omega
  omega

-- Expose the same index as inner, even for tactics that treat v as opaque.
theorem nextBox (H : Extension a M p) (C : Chain a M l p v)
    (i : Nat) (hi : i < l) :
    a ≤ v (i+2) ∧ v (i+2)+a ≤ M ∧ a ≤ p (v (i+2)) :=
  tailBox H C (i+1) hi

private theorem gapBound {x y : Nat}
    (lx : a ≤ x) (ux : x+a ≤ M) (ly : a ≤ y) (uy : y+a ≤ M) :
    gap x y + 2*a ≤ M := by
  unfold gap
  rcases Nat.le_total x y with h | h
  · rw [Nat.sub_eq_zero_of_le h]
    omega
  · rw [Nat.sub_eq_zero_of_le h]
    omega

theorem innerBox (H : Extension a M p) (C : Chain a M l p v)
    (i : Nat) (hi : i < l) :
    a ≤ inner p v i ∧ inner p v i + 2*a ≤ M ∧
    inner p v i = gap (v (i+2)) (v (i+1)) := by
  have u := tailBox H C i (by omega)
  have z := nextBox H C i hi
  have w := H.maps _ (C.mem (i+2) (by omega))
  have step : p (v (i+2)) = v (i+1) := C.step (i+1) hi
  have eq : inner p v i = gap (v (i+2)) (v (i+1)) := by
    unfold inner wt
    rw [step]
  refine ⟨w.1, ?_, eq⟩
  rw [eq]
  exact gapBound z.1 z.2.1 u.1 u.2.1

-- The largest three candidate weights cannot all occur among the inner edges.
theorem missingTop (H : Extension a M p) (C : Chain a M l p v)
    (i j k : Nat) (hi : i < l) (hj : j < l) (hk : k < l)
    (ei : inner p v i + 2*a = M)
    (ej : inner p v j + 2*a + 1 = M)
    (ek : inner p v k + 2*a + 2 = M) : False := by
  have ha := H.pos
  have I := innerBox H C i hi
  have J := innerBox H C j hj
  have K := innerBox H C k hk
  have i0 := tailBox H C i (by omega)
  have i1 := nextBox H C i hi
  have j0 := tailBox H C j (by omega)
  have j1 := nextBox H C j hj
  have k0 := tailBox H C k (by omega)
  have k1 := nextBox H C k hk
  unfold gap at I J K
  have top : ∀ u, u+a=M → a≤p u → p a=M := by
    intro u hu up
    obtain ⟨z,za,zm,zp,zw,zh⟩ := source H u (by omega) (by omega)
    by_cases h : z>u
    · have := zh (by omega); omega
    by_cases e : z=u
    · subst z; omega
    have e : z=a := by omega
    subst z; omega
  have pa : p a=M := by
    by_cases h : v (i+1)+a=M
    · exact top _ h i0.2.2
    · exact top _ (show v (i+2)+a=M by omega) i1.2.2
  have away (r : Nat) (hr : r<l) : v (r+2) ≠ a := by
    intro h
    have e : p (v (r+2)) = v (r+1) := C.step (r+1) hr
    rw [h,pa] at e
    have := tailBox H C r (by omega)
    omega
  have ni := away i hi
  have nj := away j hj
  have nk := away k hk
  have low : v (i+1)=a := by omega
  have mx : v (i+2)+a=M := by omega
  have ij : i≠j := by intro e; subst j; omega
  have ik : i≠k := by intro e; subst k; omega
  have jk : j≠k := by intro e; subst k; omega
  have distinct (r s : Nat) (hr : r≤l+1) (hs : s≤l+1) (h : r≠s) :
      v r≠v s := fun eq => h (C.inj r s hr hs eq)
  have a1 := distinct (i+1) (j+1) (by omega) (by omega) (by omega)
  have a2 := distinct (i+2) (j+2) (by omega) (by omega) (by omega)
  have mid : v (j+1)=v (i+2) ∧ v (j+2)=a+1 := by omega
  have b1 := distinct (i+1) (k+1) (by omega) (by omega) (by omega)
  have b2 := distinct (i+2) (k+2) (by omega) (by omega) (by omega)
  have b3 := distinct (j+1) (k+1) (by omega) (by omega) (by omega)
  have b4 := distinct (j+2) (k+2) (by omega) (by omega) (by omega)
  have high : v (k+2)+a+1=M := by omega
  obtain ⟨z,za,zm,zp,zw,zh⟩ := source H (v (k+2)) (by omega) (by omega)
  have pi : p (v (i+2)) = v (i+1) := C.step (i+1) hi
  have pj : p (v (j+2)) = v (j+1) := C.step (j+1) hj
  by_cases g : v (i+2)<z
  · have := zh (by omega); omega
  have nz : z≠v (i+2) := by intro e; rw [e] at zw; omega
  have ny : z ≠ v (k+2) := by
    intro e
    -- Keep the parent bound on the same argument as the source equation.
    have hp : a ≤ p z := by
      rw [e]
      exact k1.2.2
    have twice : M < v (k+2) + v (k+2) := by
      have lower : a ≤ inner p v k := K.1
      omega
    rcases zw with left | right
    · have zero : p z = 0 := by omega
      omega
    · rw [e] at right
      rw [right] at twice
      rw [e] at zp
      exact (Nat.not_lt_of_ge zp) twice
  have na : z≠a := by intro e; rw [e] at zw; omega
  have nb : z≠v (j+2) := by intro e; rw [e] at zw; omega
  omega

#print axioms missingTop
end SixStd

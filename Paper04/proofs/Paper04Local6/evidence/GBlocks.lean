import GTally
namespace Displacement
set_option maxHeartbeats 30000000
set_option maxRecDepth 12000
open Finset
def Small (g : ℤ) (A : List ℤ) := ∀ d ∈ A, d=g ∨ d=2*g ∨ d=3*g

lemma impossible (g t : ℤ) (ht : 1≤t) (hg : 2*t+1≤g) (A : List ℤ)
    (ha : Small g A) :
    ¬ Has (Y (2*g+t)) (Z (2*g+t)) A ∧ ¬ Has (Z (2*g+t)) (Y (2*g+t)) A := by
  classical
  let S : Finset ℤ := {1,1+g,1+2*g,1+3*g,1+4*g}
  let B : Region := fun x => 0≤x ∧ x≤4*g+2*t+1
  have yy : ∀ x, Y (2*g+t) x → B x := by unfold Y B; intros; omega
  have zz : ∀ x, Z (2*g+t) x → B x := by unfold Z B; intros; omega
  have inv : ∀ d ∈ A, ∀ x, B x → B (x+d) → bit S x=bit S (x+d) := by
    intro d hd x u v
    unfold B at u v
    have := ha d hd
    unfold bit
    split_ifs <;> simp_all only [S,mem_insert,mem_singleton] <;> omega
  have y : S.filter (Y (2*g+t)) = S := by
    ext i; simp [S,Y] <;> omega
  have z : S.filter (Z (2*g+t)) = S.erase 1 := by
    ext i; simp [S,Z] <;> omega
  have diff : tally S (Y (2*g+t)) ≠ tally S (Z (2*g+t)) := by
    have one : (1:ℤ) ∈ S := by simp [S]
    have := card_pos.mpr (show S.Nonempty from ⟨1,one⟩)
    unfold tally
    rw [y,z,card_erase_of_mem one]
    omega
  exact ⟨fun u => diff (conserved S B yy zz inv u), fun u => diff (conserved S B zz yy inv u).symm⟩

-- A block removes its rows and columns and leaves precisely the same residual region.
def four (g a : ℤ) (x : ℤ) := x=a ∨ x=a+g ∨ x=a+2*g ∨ x=a+3*g
def five (g a : ℤ) (x : ℤ) := four g a x ∨ x=a+4*g

lemma plain (R T : Region) (A : List ℤ) (g a : ℤ) (hg : 0<g)
    
    (decomp : ∀ x, R x ↔ T x ∨ four g a x)
    (fresh : ∀ x, T x → ¬ four g a x)
    (h : Has T T A) : Has R R (2*g::2*g::A) := by
  have elem (x : ℤ) (hx : four g a x) : R x := (decomp x).mpr (Or.inr hx)
  have m0 : R (a) := elem (a) (Or.inl rfl)
  have m1 : R (a+g) := elem (a+g) (Or.inr (Or.inl rfl))
  have m2 : R (a+2*g) := elem (a+2*g) (Or.inr (Or.inr (Or.inl rfl)))
  have m3 : R (a+3*g) := elem (a+3*g) (Or.inr (Or.inr (Or.inr rfl)))
  apply push (a) (a)
  · exact ⟨m0,
      (show R (a+(2*g)) from Eq.mpr (congrArg R (show a+(2*g) = a+2*g by omega)) m2),
      (show R (a+(2*g)) from Eq.mpr (congrArg R (show a+(2*g) = a+2*g by omega)) m2),
      m0, by omega, by omega⟩
  apply push (a+g) (a+g)
  · exact ⟨⟨m1, by omega, by omega⟩,
      ⟨(show R (a+g+(2*g)) from Eq.mpr (congrArg R (show a+g+(2*g) = a+3*g by omega)) m3), by omega, by omega⟩,
      ⟨(show R (a+g+(2*g)) from Eq.mpr (congrArg R (show a+g+(2*g) = a+3*g by omega)) m3), by omega, by omega⟩,
      ⟨m1, by omega, by omega⟩, by omega, by omega⟩
  have outside (x : ℤ) (ht : T x) : ∀ y, four g a y → x ≠ y := by
    intro y hy e
    subst y
    exact fresh x ht hy
  convert h using 1 <;> funext x <;> apply propext <;> constructor
  all_goals
    first
    | (intro hx; have hr : R x := hx.1.1; rcases (decomp x).mp hr with ht | hb
       · exact ht
       · simp only [dropAt] at hx
         simp only [four] at hb
         rcases hb with h1 | h1 | h1 | h1 <;> omega)
    | (intro ht
       have hr := (decomp x).mpr (Or.inl ht)
       have no0 : x ≠ a := outside x ht (a) (Or.inl rfl)
       have no1 : x ≠ a+g := outside x ht (a+g) (Or.inr (Or.inl rfl))
       have no2 : x ≠ a+2*g := outside x ht (a+2*g) (Or.inr (Or.inr (Or.inl rfl)))
       have no3 : x ≠ a+3*g := outside x ht (a+3*g) (Or.inr (Or.inr (Or.inr rfl)))
       exact ⟨⟨hr, by omega, by omega⟩, by omega, by omega⟩)

lemma special (R T : Region) (A : List ℤ) (g a : ℤ) (hg : 0<g)
    
    (decomp : ∀ x, R x ↔ T x ∨ four g a x)
    (fresh : ∀ x, T x → ¬ four g a x)
    (h : Has T T A) : Has R R (g::2*g::A) := by
  have elem (x : ℤ) (hx : four g a x) : R x := (decomp x).mpr (Or.inr hx)
  have m0 : R (a) := elem (a) (Or.inl rfl)
  have m1 : R (a+g) := elem (a+g) (Or.inr (Or.inl rfl))
  have m2 : R (a+2*g) := elem (a+2*g) (Or.inr (Or.inr (Or.inl rfl)))
  have m3 : R (a+3*g) := elem (a+3*g) (Or.inr (Or.inr (Or.inr rfl)))
  apply push (a) (a+2*g)
  · exact ⟨m0,
      (show R (a+(g)) from Eq.mpr (congrArg R (show a+(g) = a+g by omega)) m1),
      (show R (a+2*g+(g)) from Eq.mpr (congrArg R (show a+2*g+(g) = a+3*g by omega)) m3),
      m2, by omega, by omega⟩
  apply push (a+g) (a)
  · exact ⟨⟨m1, by omega, by omega⟩,
      ⟨(show R (a+g+(2*g)) from Eq.mpr (congrArg R (show a+g+(2*g) = a+3*g by omega)) m3), by omega, by omega⟩,
      ⟨(show R (a+(2*g)) from Eq.mpr (congrArg R (show a+(2*g) = a+2*g by omega)) m2), by omega, by omega⟩,
      ⟨m0, by omega, by omega⟩, by omega, by omega⟩
  have outside (x : ℤ) (ht : T x) : ∀ y, four g a y → x ≠ y := by
    intro y hy e
    subst y
    exact fresh x ht hy
  convert h using 1 <;> funext x <;> apply propext <;> constructor
  all_goals
    first
    | (intro hx; have hr : R x := hx.1.1; rcases (decomp x).mp hr with ht | hb
       · exact ht
       · simp only [dropAt] at hx
         simp only [four] at hb
         rcases hb with h1 | h1 | h1 | h1 <;> omega)
    | (intro ht
       have hr := (decomp x).mpr (Or.inl ht)
       have no0 : x ≠ a := outside x ht (a) (Or.inl rfl)
       have no1 : x ≠ a+g := outside x ht (a+g) (Or.inr (Or.inl rfl))
       have no2 : x ≠ a+2*g := outside x ht (a+2*g) (Or.inr (Or.inr (Or.inl rfl)))
       have no3 : x ≠ a+3*g := outside x ht (a+3*g) (Or.inr (Or.inr (Or.inr rfl)))
       exact ⟨⟨hr, by omega, by omega⟩, by omega, by omega⟩)

lemma twin (R T : Region) (A : List ℤ) (g a b : ℤ) (hg : 0<g)
    (hab : a<b) (bg : b<a+g)
    (decomp : ∀ x, R x ↔ T x ∨ (five g a x ∨ five g b x))
    (fresh : ∀ x, T x → ¬ (five g a x ∨ five g b x))
    (h : Has T T A) : Has R R (2*g::2*g::2*g::3*g::3*g::A) := by
  have elem (x : ℤ) (hx : (five g a x ∨ five g b x)) : R x := (decomp x).mpr (Or.inr hx)
  have m0 : R (a) := elem (a) (Or.inl (Or.inl (Or.inl rfl)))
  have m1 : R (a+g) := elem (a+g) (Or.inl (Or.inl (Or.inr (Or.inl rfl))))
  have m2 : R (a+2*g) := elem (a+2*g) (Or.inl (Or.inl (Or.inr (Or.inr (Or.inl rfl)))))
  have m3 : R (a+3*g) := elem (a+3*g) (Or.inl (Or.inl (Or.inr (Or.inr (Or.inr rfl)))))
  have m4 : R (a+4*g) := elem (a+4*g) (Or.inl (Or.inr rfl))
  have m5 : R (b) := elem (b) (Or.inr (Or.inl (Or.inl rfl)))
  have m6 : R (b+g) := elem (b+g) (Or.inr (Or.inl (Or.inr (Or.inl rfl))))
  have m7 : R (b+2*g) := elem (b+2*g) (Or.inr (Or.inl (Or.inr (Or.inr (Or.inl rfl)))))
  have m8 : R (b+3*g) := elem (b+3*g) (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr rfl)))))
  have m9 : R (b+4*g) := elem (b+4*g) (Or.inr (Or.inr rfl))
  apply push (a) (b)
  · exact ⟨m0,
      (show R (a+(2*g)) from Eq.mpr (congrArg R (show a+(2*g) = a+2*g by omega)) m2),
      (show R (b+(2*g)) from Eq.mpr (congrArg R (show b+(2*g) = b+2*g by omega)) m7),
      m5, by omega, by omega⟩
  apply push (a+g) (b+g)
  · exact ⟨⟨m1, by omega, by omega⟩,
      ⟨(show R (a+g+(2*g)) from Eq.mpr (congrArg R (show a+g+(2*g) = a+3*g by omega)) m3), by omega, by omega⟩,
      ⟨(show R (b+g+(2*g)) from Eq.mpr (congrArg R (show b+g+(2*g) = b+3*g by omega)) m8), by omega, by omega⟩,
      ⟨m6, by omega, by omega⟩, by omega, by omega⟩
  apply push (a+2*g) (b+2*g)
  · exact ⟨⟨⟨m2, by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨(show R (a+2*g+(2*g)) from Eq.mpr (congrArg R (show a+2*g+(2*g) = a+4*g by omega)) m4), by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨(show R (b+2*g+(2*g)) from Eq.mpr (congrArg R (show b+2*g+(2*g) = b+4*g by omega)) m9), by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨m7, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩
  apply push (b) (a)
  · exact ⟨⟨⟨⟨m5, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨⟨(show R (b+(3*g)) from Eq.mpr (congrArg R (show b+(3*g) = b+3*g by omega)) m8), by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨⟨(show R (a+(3*g)) from Eq.mpr (congrArg R (show a+(3*g) = a+3*g by omega)) m3), by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨⟨m0, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩
  apply push (b+g) (a+g)
  · exact ⟨⟨⟨⟨⟨m6, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨⟨⟨(show R (b+g+(3*g)) from Eq.mpr (congrArg R (show b+g+(3*g) = b+4*g by omega)) m9), by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨⟨⟨(show R (a+g+(3*g)) from Eq.mpr (congrArg R (show a+g+(3*g) = a+4*g by omega)) m4), by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩,
      ⟨⟨⟨⟨m1, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩
  have outside (x : ℤ) (ht : T x) : ∀ y, (five g a y ∨ five g b y) → x ≠ y := by
    intro y hy e
    subst y
    exact fresh x ht hy
  convert h using 1 <;> funext x <;> apply propext <;> constructor
  all_goals
    first
    | (intro hx; have hr : R x := hx.1.1.1.1.1; rcases (decomp x).mp hr with ht | hb
       · exact ht
       · simp only [dropAt] at hx
         simp only [five,four] at hb
         rcases hb with ((h1 | h1 | h1 | h1) | h1) | ((h1 | h1 | h1 | h1) | h1) <;> omega)
    | (intro ht
       have hr := (decomp x).mpr (Or.inl ht)
       have no0 : x ≠ a := outside x ht (a) (Or.inl (Or.inl (Or.inl rfl)))
       have no1 : x ≠ a+g := outside x ht (a+g) (Or.inl (Or.inl (Or.inr (Or.inl rfl))))
       have no2 : x ≠ a+2*g := outside x ht (a+2*g) (Or.inl (Or.inl (Or.inr (Or.inr (Or.inl rfl)))))
       have no3 : x ≠ a+3*g := outside x ht (a+3*g) (Or.inl (Or.inl (Or.inr (Or.inr (Or.inr rfl)))))
       have no4 : x ≠ a+4*g := outside x ht (a+4*g) (Or.inl (Or.inr rfl))
       have no5 : x ≠ b := outside x ht (b) (Or.inr (Or.inl (Or.inl rfl)))
       have no6 : x ≠ b+g := outside x ht (b+g) (Or.inr (Or.inl (Or.inr (Or.inl rfl))))
       have no7 : x ≠ b+2*g := outside x ht (b+2*g) (Or.inr (Or.inl (Or.inr (Or.inr (Or.inl rfl)))))
       have no8 : x ≠ b+3*g := outside x ht (b+3*g) (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr rfl)))))
       have no9 : x ≠ b+4*g := outside x ht (b+4*g) (Or.inr (Or.inr rfl))
       exact ⟨⟨⟨⟨⟨hr, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩, by omega, by omega⟩)

-- Whole strips of four- and five-point blocks.

end Displacement

import CoreDepth
namespace PathFive
open Finset
set_option maxHeartbeats 20000000
variable {a M l : ℕ} {p v : ℕ → ℕ}
-- The largest three candidate weights cannot all occur among the inner edges.
theorem missingTop (H : Extension a M p) (C : Chain a M l p v)
    (i j k : ℕ) (hi : i < l) (hj : j < l) (hk : k < l)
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
  have away (r : ℕ) (hr : r<l) : v (r+2) ≠ a := by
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
  have distinct (r s : ℕ) (hr : r≤l+1) (hs : s≤l+1) (h : r≠s) :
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
      exact (not_lt_of_ge zp) twice
  have na : z≠a := by intro e; rw [e] at zw; omega
  have nb : z≠v (j+2) := by intro e; rw [e] at zw; omega
  omega

theorem depthBound (H : Extension a M p) (C : Chain a M l p v)
    (hl : 3≤l) : 3*a+l ≤ M := by
  let S := (range l).image (inner p v)
  have sub : S ⊆ Icc a (M-2*a) := by
    intro z hz
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hz
    have := innerBox H C i (mem_range.mp hi)
    exact mem_Icc.mpr ⟨this.1,by omega⟩
  have inj : Set.InjOn (inner p v) (range l : Finset ℕ) := by
    intro i hi j hj e
    have u := mem_range.mp hi
    have w := mem_range.mp hj
    have b := H.bij.2.1 (mem_Icc.mp (C.mem (i+2) (by omega)))
      (mem_Icc.mp (C.mem (j+2) (by omega))) e
    have := C.inj _ _ (by omega) (by omega) b
    omega
  have size : S.card=l := by unfold S; rw [card_image_of_injOn inj,card_range]
  by_contra! small
  have bound := card_le_card sub
  rw [size,Nat.card_Icc] at bound
  have eq : S = Icc a (M-2*a) := by
    apply eq_of_subset_of_card_le sub
    rw [size,Nat.card_Icc]; omega
  have find (d : ℕ) (hd : d≤2) : ∃ i, i<l ∧ inner p v i+2*a+d=M := by
    have m : M-2*a-d ∈ S := by rw [eq,mem_Icc]; omega
    obtain ⟨i,hi,e⟩ := mem_image.mp m
    exact ⟨i,mem_range.mp hi,by omega⟩
  obtain ⟨i,hi,u⟩ := find 0 (by decide)
  obtain ⟨j,hj,w⟩ := find 1 (by decide)
  obtain ⟨k,hk,z⟩ := find 2 (by decide)
  exact missingTop H C i j k hi hj hk (by omega) w z

theorem growLower {m r k : ℕ} (h : CanGrow m r k) (hk : 5≤k) :
    2*m+k+1 ≤ r := by
  obtain ⟨p,v,H,_,_,C⟩ := h
  have := depthBound H C (by omega)
  omega
#check missingTop
#print axioms missingTop
#check growLower
#print axioms growLower
end PathFive

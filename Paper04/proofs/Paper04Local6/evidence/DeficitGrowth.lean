import GSmall4
namespace Displacement
set_option maxHeartbeats 30000000
set_option maxRecDepth 12000
open Finset
def Connects (m d r : ℕ) : Prop :=
  ∀ (a : ℤ) (D : List ℤ), D.length=m → D.sum+d=(m:ℤ)*m →
    (∀ x ∈ D, 0<x) → ∀ e f,
    real (fun x => a≤x ∧ x≤a+2*m-1) (fun x => a≤x ∧ x≤a+2*m-1) D e →
    real (fun x => a≤x ∧ x≤a+2*m-1) (fun x => a≤x ∧ x≤a+2*m-1) D f →
    Walk (fun x => a≤x ∧ x≤a+2*m-1) D r e f

lemma width {D : List ℤ} {R C : Region} {e : List Ed} (H : real R C D e) :
    e.length=2*D.length := by
  induction D generalizing R C e with
  | nil => rw [real] at H; simp [H.1]
  | cons d ds ih =>
    rw [real] at H
    obtain ⟨x,y,t,_,rfl,T⟩ := H
    have := ih T
    simp only [pair,List.length_cons]
    omega

lemma upper (m d : ℕ) : Connects m d (2*m) := by
  intro a D len _ _ e f E F
  exact Walk.step Walk.refl F (by rw [← len,← width E]; exact missBound f e)

open scoped Classical
lemma hasRadius (m d : ℕ) : ∃ r, Connects m d r := ⟨_,upper m d⟩
-- M m d in this file denotes M_d(2m) in the notes.
noncomputable def M (m d : ℕ) := Nat.find (hasRadius m d)

theorem M_le (m d : ℕ) : M m d ≤ 2*m := Nat.find_min' (hasRadius m d) (upper m d)

lemma totals (P : Data) (k : ℕ) :
    ((P.remD k).length : ℤ) = P.h+k ∧
    (P.remD k).sum = P.A.sum+2*P.h*k+(k:ℤ)*k := by
  induction k with
  | zero => simp [Data.remD,P.size]
  | succ k ih =>
    simp only [Data.remD,List.length_cons,List.sum_cons,Nat.cast_succ,ih.1,ih.2]
    constructor <;> ring

theorem coreBound (m d : ℕ) (h : ℤ) {b : ℕ} (C : Core d h b) (hm : h+1≤m) :
    2*(m:ℤ)+b ≤ (M m d : ℤ)+2*h := by
  obtain ⟨P,rfl,sum,s,H,gainBound⟩ := C
  let k := ((m:ℤ)-P.h-1).toNat
  have K : (k:ℤ)=(m:ℤ)-P.h-1 := by unfold k; omega
  have L : (P.weights k).length=m := by
    have := (totals P k).1
    rw [Data.weights,List.length_cons]
    omega
  have S : (P.weights k).sum+d=(m:ℤ)*m := by
    rw [Data.weights,List.sum_cons,(totals P k).2,K]
    linear_combination sum
  have pos : ∀ x ∈ P.weights k, 0<x := by
    intro x hx
    rw [Data.weights,List.mem_cons] at hx
    rcases hx with rfl|hx
    · have := P.large; omega
    · exact (P.remCap k x hx).1
  have B : (fun x : ℤ => -(k:ℤ)≤x ∧ x≤ -(k:ℤ)+2*m-1) = P.box k := by
    funext x; apply propext; unfold Data.box; omega
  by_contra! bad
  obtain ⟨e,f,E,F,N⟩ := P.barrier H k (M m d) (by omega)
  have ok : Connects m d (M m d) := Nat.find_spec (hasRadius m d)
  have step := ok (-(k:ℤ)) (P.weights k) L S pos e f
  rw [B] at step
  exact N (step E F)

theorem quantitative (m d u : ℕ) (lo : 5≤d)
    (a : u*u ≤ d-1) (b : d-1 < (u+1)*(u+1)) (size : 18*u ≤ 2*m+4) :
    2*m+10 ≤ M m d + 18*u := by
  have uu : 2≤u := by
    by_contra! hu
    interval_cases u <;> norm_num at a b <;> omega
  have a' : (u:ℤ)*u+1≤d := by exact_mod_cast (show u*u+1≤d by omega)
  have b' : (d:ℤ)≤((u:ℤ)+1)*(u+1) := by
    exact_mod_cast (show d≤(u+1)*(u+1) by omega)
  let t : ℤ := (u:ℤ)-1
  let g : ℤ := (d:ℤ)-1-t*t
  have t1 : 1≤t := by unfold t; omega
  have hg : 2*t+1≤g := by unfold g t; nlinarith
  have gg : g≤4*t+3 := by unfold g t; nlinarith
  have E : t*t+g+1=(d:ℤ) := by unfold g; ring
  have C := generalCore g t t1 hg
  rw [E] at C
  have tu : t=(u:ℤ)-1 := rfl
  have := coreBound m d _ C (by omega)
  omega

theorem uniform (m d : ℕ) (hd : 1≤d) (hm : 5≤m)
    (sz : 18*Nat.sqrt d ≤ 2*m) : 2*m ≤ M m d + 18*Nat.sqrt d := by
  by_cases l : d<5
  · have sq : 1≤Nat.sqrt d := by
      exact Nat.le_sqrt.mpr (by simpa using hd)
    interval_cases d
    · have := coreBound m 1 2 small1 (by omega); omega
    · have := coreBound m 2 3 small2 (by omega); omega
    · have := coreBound m 3 2 small3 (by omega); omega
    · have := coreBound m 4 4 small4 (by omega); omega
  · have le := Nat.sqrt_le_sqrt (Nat.sub_le d 1)
    have q := quantitative m d (Nat.sqrt (d-1)) (by omega)
      (Nat.sqrt_le (d-1)) (Nat.lt_succ_sqrt (d-1)) (by omega)
    omega

-- An integer epsilon formulation with arbitrary precision 1/E.
theorem subquadratic (d : ℕ → ℕ) (pos : ∀ m, 1≤d m)
    (small : ∀ C : ℕ, ∃ N : ℕ, ∀ m ≥ N, C*d m ≤ m*m) :
    ∀ E : ℕ, ∃ N : ℕ, ∀ m ≥ N, E*(2*m-M m (d m)) ≤ 2*m := by
  intro E
  let c := (E+1)*18
  obtain ⟨N,H⟩ := small (c*c)
  refine ⟨max N 5,?_⟩
  intro m hm
  have sq : (c*Nat.sqrt (d m))*(c*Nat.sqrt (d m)) ≤ m*m := by
    calc
      _ = c*c*(Nat.sqrt (d m)*Nat.sqrt (d m)) := by ring
      _ ≤ c*c*d m := Nat.mul_le_mul_left _ (Nat.sqrt_le _)
      _ ≤ _ := H m (by omega)
  have sm : c*Nat.sqrt (d m) ≤ m := by
    by_contra! h
    nlinarith
  have q : (E+1)*(18*Nat.sqrt (d m)) ≤ m := by
    rw [← Nat.mul_assoc]; exact sm
  rw [Nat.add_mul,one_mul] at q
  have low := uniform m (d m) (pos m) (by omega) (by omega)
  exact (Nat.mul_le_mul_left E (show 2*m-M m (d m) ≤ 18*Nat.sqrt (d m) by omega)).trans
    (by omega)

#check Data.central
#print axioms Data.central
#check coreBound
#print axioms coreBound
#check Data.barrier
#print axioms Data.barrier
#check generalCore
#print axioms generalCore
#check M_le
#print axioms M_le
#check quantitative
#print axioms quantitative
#check subquadratic
#print axioms subquadratic
end Displacement


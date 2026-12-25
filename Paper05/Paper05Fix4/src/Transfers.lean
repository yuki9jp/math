import Mathlib
namespace LeafAudit
open Finset
variable {ι : Type} [Fintype ι]

-- Leaf i has label x i. The two parent functions are p and q.
def Preserves (x p q : ι → ℤ) :=
  ∃ σ : Equiv.Perm ι, ∀ i, |x i-p i|=|x (σ i)-q (σ i)|

theorem cyclic (p : ι → ℤ) (σ : Equiv.Perm ι) (c : ℤ) :
    Preserves (fun i => p i+p (σ i)+c) p (fun i => p (σ i)) := by
  refine ⟨σ,fun i => ?_⟩
  congr 1
  change p i + p (σ i) + c - p i = p (σ i) + p (σ (σ i)) + c - p (σ (σ i))
  omega

theorem chain (a : ℕ → ℤ) (k : ℕ) (c : ℤ) (h : a 0+a k+2*c=0) :
    ((List.range k).map fun i => |(a i+a (i+1)+c)-a i|).Perm
    ((List.range k).map fun i => |(a i+a (i+1)+c)-a (i+1)|) := by
  have H (n : ℕ) :
      (|a 0+c| :: ((List.range n).map fun i => |a (i+1)+c|)) =
      ((List.range n).map fun i => |a i+c|) ++ [|a n+c|] := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [List.range_succ,List.map_append,List.map_append]
      simp only [List.map_cons,List.map_nil,← List.cons_append]
      rw [ih,List.append_assoc]
  have e : |a k+c|=|a 0+c| := by
    rw [show a k+c= -(a 0+c) by omega,abs_neg]
  have E := H k
  rw [e] at E
  have u (i : ℕ) : a i+a (i+1)+c-a i=a (i+1)+c := by omega
  have v (i : ℕ) : a i+a (i+1)+c-a (i+1)=a i+c := by omega
  simp only [u,v]
  have K : (|a 0+c| :: ((List.range k).map fun i => |a (i+1)+c|)).Perm
      (|a 0+c| :: ((List.range k).map fun i => |a i+c|)) := by
    rw [E]
    generalize ((List.range k).map fun i => |a i+c|) = l
    clear E
    induction l with
    | nil => exact List.Perm.refl _
    | cons b l ih =>
      exact (List.Perm.cons b ih).trans (List.Perm.swap _ _ _)
  exact List.Perm.cons_inv K

theorem balanced (a b c d x y : ℤ) (h : a+c=b+d) (e : y=x-a+d) :
    |x-a|=|y-d| ∧ |y-c|=|x-b| := by
  rw [show y-d=x-a by omega,show y-c=x-b by omega]
  exact ⟨rfl,rfl⟩

theorem secondDifference (a d x : ℤ) :
    |x-a|=|x+d-(a+d)| ∧ |x+d-(a+2*d)|=|x-(a+d)| :=
  balanced a (a+d) (a+2*d) (a+d) x (x+d) (by omega) (by omega)

theorem signedBalance (x p q : ι → ℤ) (H : Preserves x p q) :
    (∑ i, q i) - (∑ i, p i) =
    2*((∑ i, max (q i-x i) 0) - (∑ i, max (p i-x i) 0)) := by
  obtain ⟨σ,h⟩ := H
  have eq : (∑ i, |x i-p i|) = ∑ i, |x i-q i| :=
    (sum_congr rfl (fun i _ => h i)).trans (Equiv.sum_comp σ (fun i => |x i-q i|))
  have A (a b : ℤ) : |a-b|=a-b+2*max (b-a) 0 := by
    rw [abs_eq_max_neg]; omega
  simp only [A,sum_add_distrib,sum_sub_distrib,← mul_sum] at eq
  omega

theorem evenMoments (x p q : ι → ℤ) (H : Preserves x p q) (r : ℕ) :
    (∑ i, (x i-p i)^(2*r)) = ∑ i, (x i-q i)^(2*r) := by
  obtain ⟨σ,h⟩ := H
  rw [← Equiv.sum_comp σ (fun i => (x i-q i)^(2*r))]
  apply sum_congr rfl
  intro i _
  have e := congrArg (fun z : ℤ => z^(2*r)) (h i)
  simpa only [pow_mul,sq_abs] using e

-- A sorted matching uncrosses without leaving the allowed interval.
theorem uncross (a b x y u v : ℤ) (h : x<y) (g : v<u)
    (h₁ : a≤x-u) (h₂ : y-v≤b) :
    (a≤x-v ∧ x-v≤b) ∧ (a≤y-u ∧ y-u≤b) := by omega

theorem onlyThree (a x y u v : ℤ) (h : x<y) (g : v<u)
    (h₁ : a≤x-u) (h₂ : y-v≤a+2) :
    y=x+1 ∧ u=v+1 ∧ x-v=a+1 ∧ y-u=a+1 := by omega

def apart (a b p q : ℕ) :=
  ∀ i j : ℕ, 1≤i → i≤a → 1≤j → j≤b → i*p≠j*q

theorem twoScales (a b M : ℕ) (ha : b≤a) (hb : 1≤b) :
    (∃ p q, 0<p ∧ 0<q ∧ apart a b p q ∧ a*p≤M ∧ b*q≤M) ↔ b*(a+1)≤M := by
  constructor
  · rintro ⟨p,q,hp,hq,H,u,v⟩
    by_cases g : a<q
    · exact le_trans (Nat.mul_le_mul_left b g) v
    have e : b<p := by
      by_cases z : p ≤ b
      · exact False.elim (H q p hq (by omega) hp z (Nat.mul_comm _ _))
      · omega
    have bound : a*(b+1) ≤ M := Nat.le_trans (Nat.mul_le_mul_left a e) u
    rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm a b] at bound
    rw [Nat.mul_add, Nat.mul_one]
    omega
  · intro h
    have small := Nat.mul_le_mul_right (a+1) hb
    rw [Nat.one_mul] at small
    refine ⟨1,a+1,by omega,by omega,?_,by rw [Nat.mul_one]; omega,h⟩
    intro i j _ hi hj _
    have lower := Nat.mul_le_mul_right (a+1) hj
    rw [Nat.one_mul] at lower
    rw [Nat.mul_one]
    omega

theorem orderSwap (a b t : ℕ) (h : b≤a) :
    b*(a*(t+1)+1) ≤ a*(b*(t+1)+1) := by
  rw [Nat.mul_add b (a*(t+1)) 1, Nat.mul_add a (b*(t+1)) 1, Nat.mul_one, Nat.mul_one,
      ← Nat.mul_assoc b a _, ← Nat.mul_assoc a b _, Nat.mul_comm b a]
  exact Nat.add_le_add (Nat.le_refl _) h

#check cyclic
#print axioms cyclic
#check chain
#print axioms chain
#check balanced
#print axioms balanced
#check secondDifference
#print axioms secondDifference
#check signedBalance
#print axioms signedBalance
#check evenMoments
#print axioms evenMoments
#check uncross
#print axioms uncross
#check onlyThree
#print axioms onlyThree
#check twoScales
#print axioms twoScales
#check orderSwap
#print axioms orderSwap
end LeafAudit

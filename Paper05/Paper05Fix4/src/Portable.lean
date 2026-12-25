import Std
namespace LeafAudit
variable {ι : Type}
def mag (x : Int) := max x (-x)
def Preserves (L : List ι) (x p q : ι → Int) :=
  (L.map fun i => mag (x i-p i)).Perm (L.map fun i => mag (x i-q i))

theorem cyclic (L : List ι) (p : ι → Int) (σ : ι → ι) (c : Int)
    (h : (L.map σ).Perm L) :
    Preserves L (fun i => p i+p (σ i)+c) p (fun i => p (σ i)) := by
  let g := fun i => p i + p (σ i) + c
  let w := fun i => mag (g i - p (σ i))
  have eq : (fun i => mag (g i - p i)) = w ∘ σ := by
    funext i
    change mag (p i+p (σ i)+c-p i) = mag (p (σ i)+p (σ (σ i))+c-p (σ (σ i)))
    exact congrArg mag (by omega)
  change (L.map fun i => mag (g i-p i)).Perm (L.map w)
  rw [eq, ← List.map_map]
  exact h.map w

theorem chain (a : Nat → Int) (k : Nat) (c : Int) (h : a 0+a k+2*c=0) :
    ((List.range k).map fun i => mag ((a i+a (i+1)+c)-a i)).Perm
    ((List.range k).map fun i => mag ((a i+a (i+1)+c)-a (i+1))) := by
  have H (n : Nat) :
      (mag (a 0+c) :: ((List.range n).map fun i => mag (a (i+1)+c))) =
      ((List.range n).map fun i => mag (a i+c)) ++ [mag (a n+c)] := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [List.range_succ,List.map_append,List.map_append]
      simp only [List.map_cons,List.map_nil,← List.cons_append]
      rw [ih,List.append_assoc] <;> rfl
  have e : mag (a k+c)=mag (a 0+c) := by
    unfold mag; omega
  have E := H k
  rw [e] at E
  have u (i : Nat) : a i+a (i+1)+c-a i=a (i+1)+c := by omega
  have v (i : Nat) : a i+a (i+1)+c-a (i+1)=a i+c := by omega
  simp only [u,v]
  have K : (mag (a 0+c) :: ((List.range k).map fun i => mag (a (i+1)+c))).Perm
      (mag (a 0+c) :: ((List.range k).map fun i => mag (a i+c))) := by
    rw [E]
    generalize ((List.range k).map fun i => mag (a i+c)) = l
    clear E
    induction l with
    | nil => exact List.Perm.refl _
    | cons b l ih =>
      exact (List.Perm.cons b ih).trans (List.Perm.swap _ _ _)
  exact List.Perm.cons_inv K

theorem balanced (a b c d x y : Int) (h : a+c=b+d) (e : y=x-a+d) :
    mag (x-a)=mag (y-d) ∧ mag (y-c)=mag (x-b) := by
  rw [show y-d=x-a by omega,show y-c=x-b by omega]
  exact ⟨rfl,rfl⟩

theorem secondDifference (a d x : Int) :
    mag (x-a)=mag (x+d-(a+d)) ∧ mag (x+d-(a+2*d))=mag (x-(a+d)) :=
  balanced a (a+d) (a+2*d) (a+d) x (x+d) (by omega) (by omega)

def total (f : ι → Int) : List ι → Int
  | [] => 0
  | i::L => f i + total f L

theorem permTotal {L K : List ι} (h : L.Perm K) (f : ι → Int) :
    total f L = total f K := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp only [total, ih]
  | swap x y L => simp only [total]; omega
  | trans _ _ ih jh => exact ih.trans jh

theorem signedBalance (L : List ι) (x p q : ι → Int) (H : Preserves L x p q) :
    total q L - total p L =
    2*(total (fun i => max (q i-x i) 0) L - total (fun i => max (p i-x i) 0) L) := by
  have calcSum (u : ι → Int) (K : List ι) :
      total (fun z => z) (K.map fun i => mag (x i-u i)) =
        total x K - total u K + 2*total (fun i => max (u i-x i) 0) K := by
    induction K with
    | nil => simp [total]
    | cons i K ih =>
      simp only [List.map_cons, total, ih]
      unfold mag
      omega
  unfold Preserves at H
  have eq := permTotal H (fun z => z)
  rw [calcSum p L, calcSum q L] at eq
  omega

theorem evenMoments (L : List ι) (x p q : ι → Int) (H : Preserves L x p q) (r : Nat) :
    total (fun i => (x i-p i)^(2*r)) L = total (fun i => (x i-q i)^(2*r)) L := by
  have even (z : Int) (n : Nat) : (mag z)^(2*n) = z^(2*n) := by
    induction n with
    | zero => simp
    | succ n ih =>
      have sq : mag z * mag z = z*z := by
        have casesZ : mag z = z ∨ mag z = -z := by unfold mag; omega
        rcases casesZ with h | h
        · rw [h]
        · rw [h, Int.neg_mul_neg]
      rw [Nat.mul_succ, Int.pow_succ (mag z) (2*n+1), Int.pow_succ (mag z) (2*n), ih, Int.pow_succ z (2*n+1), Int.pow_succ z (2*n),
          Int.mul_assoc, sq, Int.mul_assoc]
  have calcSum (u : ι → Int) (K : List ι) :
      total (fun z : Int => z^(2*r)) (K.map fun i => mag (x i-u i)) =
        total (fun i => (x i-u i)^(2*r)) K := by
    induction K with
    | nil => rfl
    | cons i K ih => simp only [List.map_cons, total, ih, even]
  unfold Preserves at H
  have eq := permTotal H (fun z : Int => z^(2*r))
  rw [calcSum p L, calcSum q L] at eq
  exact eq

-- A sorted matching uncrosses without leaving the allowed interval.
theorem uncross (a b x y u v : Int) (h : x<y) (g : v<u)
    (h₁ : a≤x-u) (h₂ : y-v≤b) :
    (a≤x-v ∧ x-v≤b) ∧ (a≤y-u ∧ y-u≤b) := by omega

theorem onlyThree (a x y u v : Int) (h : x<y) (g : v<u)
    (h₁ : a≤x-u) (h₂ : y-v≤a+2) :
    y=x+1 ∧ u=v+1 ∧ x-v=a+1 ∧ y-u=a+1 := by omega

def apart (a b p q : Nat) :=
  ∀ i j : Nat, 1≤i → i≤a → 1≤j → j≤b → i*p≠j*q

theorem twoScales (a b M : Nat) (ha : b≤a) (hb : 1≤b) :
    (∃ p q, 0<p ∧ 0<q ∧ apart a b p q ∧ a*p≤M ∧ b*q≤M) ↔ b*(a+1)≤M := by
  constructor
  · rintro ⟨p,q,hp,hq,H,u,v⟩
    by_cases g : a<q
    · exact Nat.le_trans (Nat.mul_le_mul_left b g) v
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

theorem orderSwap (a b t : Nat) (h : b≤a) :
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

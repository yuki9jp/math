import Families
namespace Spider
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000
structure PathOK (l : Nat) (p : Nat → Nat) : Prop where
  lt : ∀ j, j<l → p j < l
  inj : ∀ j b, j<l → b<l → p j=p b → j=b
  dinj : ∀ j b, j+1<l → b+1<l →
    diff (p j) (p (j+1)) = diff (p b) (p (b+1)) → j=b

def ix (s i j : Nat) := if j%2=0 then i else s-1-i
def val (s l t : Nat) (p : Nat → Nat) (i j : Nat) :=
  t + ix s i j * l + p j

theorem block {l i a x y : Nat} (hx : x<l) (hy : y<l)
    (he : i*l+x=a*l+y) : i=a ∧ x=y := by
  have aux : ∀ u v, u<v → u*l+l≤v*l := by
    intro u v h
    rw [← Nat.succ_mul]; exact Nat.mul_le_mul_right l h
  have := aux i a
  have := aux a i
  by_cases h : i=a
  · subst a; omega
  · have := aux i a; specialize aux a i; omega

theorem ix_lt {s i : Nat} (hi : i<s) (j : Nat) : ix s i j < s := by
  unfold ix; split <;> omega
theorem ix_eq {s i a j : Nat} (hi : i<s) (ha : a<s)
    (h : ix s i j = ix s a j) : i=a := by
  unfold ix at h; split at h <;> omega
theorem ix_pair {s i : Nat} (hi : i<s) (j : Nat) : ix s i j + ix s i (j+1) = s-1 := by
  unfold ix; split <;> split <;> omega

variable {l s t : Nat} {p : Nat → Nat}
theorem val_range (hp : PathOK l p) {i j} (hi : i<s) (hj : j<l) :
    t ≤ val s l t p i j ∧ val s l t p i j < t+s*l := by
  have h := Nat.mul_le_mul_right l (ix_lt hi j)
  rw [Nat.succ_mul] at h
  have := hp.lt j hj
  unfold val; omega

theorem val_inj (hp : PathOK l p) {i j a b} (hi : i<s) (ha : a<s) (hj : j<l) (hb : b<l)
    (e : val s l t p i j=val s l t p a b) : i=a ∧ j=b := by
  unfold val at e
  rw [Nat.add_assoc,Nat.add_assoc] at e
  have h := block (hp.lt j hj) (hp.lt b hb) (Nat.add_left_cancel e)
  have := hp.inj j b hj hb h.2
  subst b
  exact ⟨ix_eq hi ha h.1,rfl⟩

def inner (s l t : Nat) (p : Nat → Nat) (i j : Nat) :=
 diff (val s l t p i j) (val s l t p i (j+1))

theorem inner_bound (hp : PathOK l p) {i j} (hi : i<s) (hj : j+1<l) :
    1 ≤ inner s l t p i j ∧ inner s l t p i j < s*l := by
  have h1 := val_range (t:=t) hp hi (show j<l by omega)
  have h2 := val_range (t:=t) hp hi hj
  have hn : val s l t p i j ≠ val s l t p i (j+1) := by
    intro e; have := (val_inj hp hi hi (by omega) hj e).2; omega
  unfold inner diff; omega

theorem inner_not_mul (hp : PathOK l p) {i j} (hj : j+1<l) (m : Nat) :
    inner s l t p i j ≠ m*l := by
  intro h
  unfold inner diff val at h
  have a := hp.lt j (by omega)
  have b := hp.lt (j+1) hj
  have hn : p j ≠ p (j+1) := by
    intro e; have := hp.inj j (j+1) (by omega) hj e; omega
  by_cases e : ix s i j*l+p j ≥ ix s i (j+1)*l+p (j+1)
  · exact hn (block (i:=ix s i j) (a:=ix s i (j+1)+m) a b (by rw [Nat.add_mul]; omega)).2
  · exact hn (block (i:=ix s i j+m) (a:=ix s i (j+1)) a b (by rw [Nat.add_mul]; omega)).2

theorem imbalance {a b c d x y z w : Nat}
    (hx : x<l) (hy : y<l) (hz : z<l) (hw : w<l) (sum : a+b=c+d)
    (e : a*l+x + (d*l+w) = c*l+z + (b*l+y)) :
    a=c ∧ x+w=z+y := by
  have aux : ∀ i j, i<j → i*l+l≤j*l := by
    intro i j h
    rw [← Nat.succ_mul]; exact Nat.mul_le_mul_right l h
  have h1 := aux a c
  have h2 := aux b d
  have h3 := aux c a
  have h4 := aux d b
  have h : a=c := by omega
  have hh : b=d := by omega
  subst a; subst b; omega

theorem inner_inj (hp : PathOK l p) {i j a b} (hi : i<s) (ha : a<s)
    (hj : j+1<l) (hb : b+1<l) (e : inner s l t p i j=inner s l t p a b) :
    i=a ∧ j=b := by
  have x := hp.lt j (by omega)
  have y := hp.lt _ hj
  have z := hp.lt b (by omega)
  have w := hp.lt _ hb
  have h := ix_pair hi j
  have g := ix_pair ha b
  unfold inner diff val at e
  by_cases pos : ix s i j*l+p j + (ix s a (b+1)*l+p (b+1)) =
                 ix s a b*l+p b + (ix s i (j+1)*l+p (j+1))
  · have hh := imbalance x y z w (h.trans g.symm) pos
    have eq := hp.dinj j b hj hb (by unfold diff; omega)
    subst b
    exact ⟨ix_eq hi ha hh.1,rfl⟩
  · have hh := imbalance x y w z (h.trans (g.symm.trans (Nat.add_comm _ _))) (by omega)
    have eq := hp.dinj j b hj hb (by unfold diff; omega)
    subst b
    have bad := hp.inj j (j+1) (by omega) hj (by omega)
    omega
end Spider

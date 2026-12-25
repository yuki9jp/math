import Fill
namespace Spider
set_option maxHeartbeats 6000000
abbrev Row := Nat → Nat → Nat
def wt (c : Nat) (g : Row) (i j : Nat) := weight (mk c g) (i,j)

structure Safe (k l : Nat) (g : Row) (lo hi : Nat) : Prop where
  rng : ∀ i j, i<k → j<l → lo ≤ g i j ∧ g i j ≤ hi
  inj : ∀ i j a b, i<k → j<l → a<k → b<l → g i j=g a b → i=a ∧ j=b
def join (r : Nat) (g f : Row) : Row := fun i j => if i<r then g i j else f (i-r) j

theorem pairSafe {r s l lo hi : Nat} {g f : Row}
 (a : Safe r l g lo hi) (b : Safe s l f lo hi)
 (dis : ∀ i j u v, i<r → j<l → u<s → v<l → g i j ≠ f u v) :
 Safe (r+s) l (join r g f) lo hi := by
 constructor
 · intro i j hi hj; unfold join; split
   · exact a.rng i j (by omega) hj
   · exact b.rng _ j (by omega) hj
 · intro i j u v hi hj hu hv e
   unfold join at e
   split at e <;> split at e
   · exact a.inj i j u v (by omega) hj (by omega) hv e
   · exact False.elim (dis _ _ _ _ (by omega) hj (by omega) hv e)
   · exact False.elim (dis _ _ _ _ (by omega) hv (by omega) hj e.symm)
   · have := b.inj _ _ _ _ (by omega) hj (by omega) hv e
     omega

theorem wtJoin (r c : Nat) (g f : Row) :
 wt c (join r g f) = join r (wt c g) (wt c f) := by
 funext i j
 cases j <;> by_cases h : i<r <;> simp [wt,weight,parent,mk,join,h]

variable {r s l t c d : Nat} {p : Nat → Nat}
def bottom (s l t c : Nat) (p : Nat → Nat) := wt c (val s l t p)
theorem b0 (h : t+p 0 = c+(d+1)*l) (i : Nat) :
 bottom s l t c p i 0 = (i+d+1)*l := by
 simp [bottom,wt,weight,mk,parent,val,ix,diff,Nat.add_mul]
 rw [Nat.add_mul] at h; omega
theorem bs (i j : Nat) :
 bottom s l t c p i (j+1) = inner s l t p i j := by
 simp [bottom,wt,weight,mk,parent,inner,diff]; omega

theorem bottomSafe (hp : PathOK l p) (hl : 0<l) (hd : d≤r) (h : t+p 0=c+(d+1)*l) :
 Safe s l (bottom s l t c p) 1 ((r+s)*l) := by
 constructor
 · intro i j hi hj
   cases j with
   | zero =>
     rw [b0 h]
     exact ⟨by have := Nat.mul_le_mul_right l (show 1≤i+d+1 by omega); omega,
       Nat.mul_le_mul_right l (by omega)⟩
   | succ j =>
     rw [bs]
     have := inner_bound (t:=t) hp hi hj
     rw [Nat.add_mul]; omega
 · intro i j a b hi hj ha hb e
   cases j <;> cases b
   · rw [b0 h,b0 h] at e
     have := Nat.eq_of_mul_eq_mul_right hl e
     omega
   · rw [b0 h,bs] at e
     exact False.elim (inner_not_mul hp hb _ e.symm)
   · rw [bs,b0 h] at e
     exact False.elim (inner_not_mul hp hj _ e)
   · rw [bs,bs] at e
     have := inner_inj hp hi ha hj hb e
     omega

def up (t n y : Nat) := if y<t then y else n+y
def raiseRow (t n : Nat) (g : Row) : Row := fun i j => up t n (g i j)
def shifted (d l n y : Nat) := if d=1 ∧ y=l then y else n+y
structure Core (r l t c d : Nat) (g : Row) : Prop where
  ct : c<t
  size : t≤r*l+1
  shift : d≤1
  room : d<r
  v : Safe r l g 0 (r*l)
  ne : ∀ i j, i<r → j<l → g i j ≠ c
  e : Safe r l (wt c g) 1 (r*l)
  cross : ∀ i j, i<r → j<l →
    let a := g i j
    let b := if j=0 then c else g i (j-1)
    (a<t ↔ b<t) ↔ d=1 ∧ diff a b=l

variable {g : Row}
theorem wt_up (H : Core r l t c d g) (n i j : Nat) (hi : i<r) (hj : j<l) :
 wt c (raiseRow t n g) i j = shifted d l n (wt c g i j) := by
 have h := H.cross i j hi hj
 have hc := H.ct
 cases j <;> simp [wt,weight,parent,mk,raiseRow,shifted,up,diff] at h ⊢ <;>
   repeat' first | split | omega

theorem separated (H : Core r l t c d g) (hp : PathOK l p) (hl : 0<l)
 (h : t+p 0=c+(d+1)*l)
 (i j a b : Nat) (hi : i<r) (hj : j<l) (ha : a<s) (hb : b<l) :
 wt c (raiseRow t (s*l) g) i j ≠ bottom s l t c p a b := by
 rw [wt_up H _ _ _ hi hj]
 have hh := H.e.rng i j hi hj
 have hd := H.shift
 cases b with
 | zero =>
   rw [b0 h]
   unfold shifted
   by_cases e : d=0
   · subst d
     have hm := Nat.mul_le_mul_right l (show a+1 ≤ s by omega)
     simp only [Nat.add_zero, Nat.zero_ne_one, false_and, if_false]; omega
   · have h1 : d=1 := by omega
     subst d
     have hm := Nat.mul_le_mul_right l ha
     rw [Nat.succ_mul] at hm
     rw [Nat.add_mul,Nat.add_mul]
     split <;> try omega
     intro bad
     have neq : a+1 ≠ s := by
       intro he
       have hh2 := congrArg (fun u => u*l) he
       simp only [Nat.add_mul,Nat.one_mul] at hh2
       omega
     have hx := Nat.mul_le_mul_right l (show a+1+1≤s by omega)
     rw [Nat.succ_mul,Nat.succ_mul] at hx
     omega
 | succ b =>
   rw [bs]
   have hv := inner_bound (t:=t) hp ha hb
   have hn := inner_not_mul (i:=a) (s:=s) (t:=t) hp hb 1
   unfold shifted; split <;> omega

def expanded (r s l t c : Nat) (g : Row) (p : Nat → Nat) :=
 mk c (join r (raiseRow t (s*l) g) (val s l t p))

theorem lift (H : Core r l t c d g) (hp : PathOK l p) (hl : 0<l)
    (h : t+p 0=c+(d+1)*l) (s : Nat) :
    Graceful (r+s) l (expanded r s l t c g p) := by
 have hc := H.ct
 have ht := H.size
 have hv : Safe r l (raiseRow t (s*l) g) 0 ((r+s)*l) := by
   constructor
   · intro i j hi hj
     have := H.v.rng i j hi hj
     unfold raiseRow up; rw [Nat.add_mul]; split <;> omega
   · intro i j a b hi hj ha hb e
     apply H.v.inj i j a b hi hj ha hb
     unfold raiseRow up at e
     split at e <;> split at e <;> omega
 have hf : Safe s l (val s l t p) 0 ((r+s)*l) := by
   constructor
   · intro i j hi hj; have := val_range (t:=t) hp hi hj
     rw [Nat.add_mul]; omega
   · intro i j a b hi hj ha hb; exact val_inj hp hi ha hj hb
 have v := pairSafe hv hf (by
   intro i j a b hi hj ha hb
   have := val_range (t:=t) hp ha hb
   unfold raiseRow up; split <;> omega)
 have he : Safe r l (wt c (raiseRow t (s*l) g)) 1 ((r+s)*l) := by
   constructor
   · intro i j hi hj
     have := H.e.rng i j hi hj
     rw [wt_up H _ _ _ hi hj,Nat.add_mul]
     unfold shifted; split <;> omega
   · intro i j a b hi hj ha hb e
     rw [wt_up H _ _ _ hi hj,wt_up H _ _ _ ha hb] at e
     apply H.e.inj i j a b hi hj ha hb
     unfold shifted at e
     split at e <;> split at e <;> try omega
     all_goals
       cases s with
       | zero => simp at e; omega
       | succ u => rw [Nat.succ_mul] at e; have := H.e.rng i j hi hj
                   have := H.e.rng a b ha hb; have hh := H.e.rng i j hi hj; omega
 have e := pairSafe he (bottomSafe hp hl (Nat.le_of_lt H.room) h) (separated H hp hl h)
 unfold expanded
 apply build (w:=join r (wt c (raiseRow t (s*l) g)) (bottom s l t c p))
 · rw [Nat.add_mul]; omega
 · intro i j hi hj
   refine ⟨(v.rng i j hi hj).2,?_⟩
   unfold join; split
   · have := H.ne i j (by omega) hj
     unfold raiseRow up; split <;> omega
   · have := val_range (t:=t) hp (show i-r<s by omega) hj; omega
 · exact v.inj
 · intro i j hi hj
   refine ⟨?_,e.rng i j hi hj⟩
   exact congrFun (congrFun (wtJoin r c (raiseRow t (s*l) g) (val s l t p)) i) j
 · exact e.inj
end Spider

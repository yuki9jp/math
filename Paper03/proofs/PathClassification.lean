import Std
namespace PathAudit
def diff (x y : Nat) := x-y+(y-x)
def seq (P : List Nat) (j : Nat) := P.getD j 0
structure PathOK (l : Nat) (p : Nat → Nat) : Prop where
  lt : ∀ j, j<l → p j < l
  inj : ∀ j b, j<l → b<l → p j=p b → j=b
  dinj : ∀ j b, j+1<l → b+1<l →
    diff (p j) (p (j+1)) = diff (p b) (p (b+1)) → j=b



set_option maxHeartbeats 6000000
set_option maxRecDepth 4000
abbrev SeqN := Nat → Nat
def plus (p : SeqN) (i : Nat) := p i + p (i+1)
structure Rank (n : Nat) (p : SeqN) : Prop where
 bound : ∀ i, i<n → 2*p i+i%2<n
 inj : ∀ i j, i<n → j<n → i%2=j%2 → p i=p j → i=j
 eb : ∀ i, i+1<n → plus p i+1<n
 ei : ∀ i j, i+1<n → j+1<n → plus p i=plus p j → i=j

theorem snocRank {n m : Nat} {u v : SeqN} (hn : n>0) (hm : m>0)
 (U : Rank n u) (V : Rank (2*m) v)
 (hh : u (n-1)+v 0+n/2=n-1) :
 Rank (n+2*m) (fun i => if i<n then u i else v (i-n)+(n+1-i%2)/2) := by
 let w := fun i => if i<n then u i else v (i-n)+(n+1-i%2)/2
 have B (i : Nat) (hi : i<n+2*m) : 2*w i + i%2<n+2*m := by
   unfold w; split
   · have := U.bound i (by omega); omega
   · have := V.bound (i-n) (by omega); omega
 have E (i : Nat) (hi : i+1<n+2*m) :
     (i+1<n ∧ plus w i=plus u i ∧ plus w i+1<n) ∨
     (i+1=n ∧ plus w i=n-1) ∨
     (n≤i ∧ plus w i=plus v (i-n)+n ∧ plus w i+1<n+2*m) := by
   by_cases a : i+1<n
   · left; have eq : plus w i=plus u i := by simp [plus,w,a,show i<n by omega]
     exact ⟨a,eq,eq.symm ▸ U.eb i a⟩
   by_cases b : i+1=n
   · right; left
     subst n
     refine ⟨rfl,?_⟩
     simp [plus,w] at hh ⊢
     omega
   · right; right
     have eq : plus w i=plus v (i-n)+n := by
       simp [plus,w,show ¬i<n by omega,a,show i+1-n=i-n+1 by omega]
       omega
     have := V.eb (i-n) (by omega)
     exact ⟨by omega,eq,by omega⟩
 refine ⟨B,?_,?_,?_⟩
 · intro i j hi hj ep e
   split at e <;> split at e
   · exact U.inj _ _ (by omega) (by omega) ep e
   · have := U.bound i (by omega); omega
   · have := U.bound j (by omega); omega
   · have := V.inj (i-n) (j-n) (by omega) (by omega) (by omega) (by omega); omega
 · intro i hi
   change plus w i+1<_
   have := E i hi; omega
 · intro i j hi hj e
   change plus w i=plus w j at e
   rcases E i hi with h|h|h <;> rcases E j hj with g|g|g <;> try omega
   · exact U.ei i j (by omega) (by omega) (by omega)
   · have := V.ei (i-n) (j-n) (by omega) (by omega) (by omega); omega

theorem revRank {n} {u : SeqN} (U : Rank n u) :
 Rank n (fun i => u (n-1-i)) := by
 have A (j : Nat) (hj : j+1<n) :
   plus (fun i => u (n-1-i)) j=plus u (n-2-j) := by
   simp only [plus]
   rw [show n-1-j = n-2-j+1 by omega,show n-1-(j+1)=n-2-j by omega,Nat.add_comm]
 constructor
 · intro i hi; have := U.bound (n-1-i) (by omega); omega
 · intro i j hi hj h e; have := U.inj _ _ (by omega) (by omega) (by omega) e; omega
 · intro i hi; rw [A i hi]; exact U.eb _ (by omega)
 · intro i j hi hj e; rw [A i hi,A j hj] at e
   have := U.ei _ _ (by omega) (by omega) e; omega

def Ev (m x : Nat) := ∃ w : SeqN, Rank (2*m) w ∧ w 0=x ∧ w (2*m-1)=m-1-x

theorem balanced (x : Nat) : Ev (2*x+1) x := by
 let p : SeqN := fun i => if i≤2*x then x+(i+1)/2 else (i-(2*x+1))/2
 have A (i : Nat) (hi : i+1<2*(2*x+1)) :
   plus p i = if i<2*x then 2*x+i+1 else if i=2*x then 2*x else i-2*x-1 := by
   simp only [plus,p]
   repeat' first | split | omega
 -- the middle edge has sum 2*x
 refine ⟨p,?_,by simp [p],?_⟩
 · constructor
   · intro i hi; unfold p; split <;> omega
   · intro i j hi hj h e; unfold p at e; split at e <;> split at e <;> omega
   · intro i hi; rw [A i hi]; repeat' first | split | omega
   · intro i j hi hj e; rw [A i hi,A j hj] at e; repeat' first | split at e | omega
 · unfold p; split <;> omega

theorem evAll (m x : Nat) (hx : x<m) : Ev m x := by
 induction m using Nat.strongRecOn generalizing x with
 | ind m ih =>
   have aux : ∀ z, 2*z<m → Ev m z := by
     intro z hz
     by_cases mid : m=2*z+1
     · subst m; exact balanced z
     let b := m-(z+1)
     have hb : z<b := by unfold b; omega
     obtain ⟨v,V,v0,v1⟩ := ih b (by unfold b; omega) z hb
     let u : SeqN := fun i => z-i/2
     have U : Rank (2*(z+1)) u := by
       have E (j : Nat) (hj : j+1<2*(z+1)) : plus u j=2*z-j := by simp only [plus,u]; omega
       constructor
       · intro i hi; unfold u; omega
       · intro i j hi hj e h; unfold u at h; omega
       · intro i hi; rw [E i hi]; omega
       · intro i j hi hj e; rw [E i hi,E j hj] at e; omega
     have eq : 2*m=2*(z+1)+2*b := by unfold b; omega
     unfold Ev; rw [eq]
     refine ⟨_,snocRank (by omega) (by omega) U V (by unfold u; omega),?_,?_⟩
     · simp [u]
     · simp only [if_neg (show ¬2*(z+1)+2*b-1<2*(z+1) by omega),
         show 2*(z+1)+2*b-1-2*(z+1)=2*b-1 by omega,v1]
       unfold b at *; omega
   by_cases h : 2*x<m
   · exact aux x h
   obtain ⟨u,U,u0,u1⟩ := aux (m-1-x) (by omega)
   refine ⟨_,revRank U,?_,?_⟩
   · simp; omega
   · simp [u0]


set_option maxHeartbeats 6000000
def lab (n c : Nat) (w : SeqN) (j : Nat) :=
 if j%2=c%2 then w j else n-1-w j

structure Alt (n t : Nat) (p : SeqN) : Prop extends PathOK n p where
 side : ∀ j, j+1<n → ¬(p j<t ↔ p (j+1)<t)

theorem conv {n w} (h : Rank n w) (c : Nat) :
 Alt n ((n+1-c%2)/2) (lab n c w) ∧
 (∀ i, i<n → (lab n c w i<(n+1-c%2)/2 ↔ i%2=c%2)) ∧
 (∀ i, i+1<n → diff (lab n c w i) (lab n c w (i+1)) = n-1-plus w i) := by
 have S (i : Nat) (hi : i<n) : lab n c w i<(n+1-c%2)/2 ↔ i%2=c%2 := by
   have := h.bound i hi; unfold lab; split <;> omega
 have D (i : Nat) (hi : i+1<n) :
   diff (lab n c w i) (lab n c w (i+1))=n-1-plus w i := by
   have b := h.eb i hi
   unfold plus at *
   unfold lab diff; split <;> split <;> omega
 refine ⟨⟨⟨?_,?_,?_⟩,?_⟩,S,D⟩
 · intro i hi; have := h.bound i hi; unfold lab; split <;> omega
 · intro i j hi hj e
   have a := S i hi
   have b := S j hj
   have u := h.bound i hi
   have v := h.bound j hj
   apply h.inj i j hi hj (by omega)
   unfold lab at e a b
   split at e <;> split at e <;> simp_all <;> omega
 · intro i j hi hj e
   rw [D i hi,D j hj] at e
   have a := h.eb i hi; have b := h.eb j hj
   exact h.ei i j hi hj (by omega)
 · intro i hi; rw [S i (by omega),S _ hi]; omega


set_option maxRecDepth 16384
set_option maxHeartbeats 80000000

def Top (n s p : Nat) (f : SeqN) : Prop :=
  ∀ j, j<s → diff (f (p+j)) (f (p+j+1)) = n-1-j

def Fits (n s p : Nat) (alpha : Bool) : Prop :=
  ∃ f, PathOK n f ∧ Top n s p f ∧ (alpha=true → ∃ t, Alt n t f)

-- Indices are measured from the initial end of the oriented path.
def AllAt (n s : Nat) (alpha : Bool) : Prop :=
  ∀ p, p+s<n → Fits n s p alpha

theorem growR {n a : Nat} {w : SeqN} (H : Rank n w) (hn : 0<n)
    (ha : a=0 ∨ (n-1)/2 < w (n-1)+a) :
    ∃ u, Rank (n+2*a) u ∧ ∀ i, i<n → u i=w i := by
  by_cases z : a=0
  · subst a; exact ⟨w,by simpa using H,fun _ _ => rfl⟩
  have := H.bound (n-1) (by omega)
  obtain ⟨v,V,v0,_⟩ := evAll a ((n-1)/2-w (n-1)) (by omega)
  have E := snocRank hn (by omega) H V (by omega)
  exact ⟨_,E,fun i hi => if_pos hi⟩

theorem growL {n a : Nat} {w : SeqN} (H : Rank n w) (hn : 0<n)
    (ha : a=0 ∨ (n-1)/2 < w 0+a) :
    ∃ u, Rank (n+2*a) u ∧ ∀ i, i<n → u (2*a+i)=w i := by
  obtain ⟨v,V,h⟩ := growR (a:=a) (revRank H) hn (by simp <;> omega)
  refine ⟨_,revRank V,?_⟩
  intro i hi
  change v (n+2*a-1-(2*a+i))=w i
  rw [show n+2*a-1-(2*a+i)=n-1-i by omega,h _ (by omega)]
  simp only [show n-1-(n-1-i)=i by omega]

def SeedOK (n s p x y : Nat) (w : SeqN) := decide (
  (∀ i : Fin n, 2*w i+i.val%2<n) ∧
  (∀ i j : Fin n, i.val%2=j.val%2 → w i=w j → i.val=j.val) ∧
  (∀ i : Fin (n-1), plus w i<n-1) ∧
  (∀ i j : Fin (n-1), plus w i=plus w j → i.val=j.val) ∧
  p+s<n ∧ (∀ j : Fin s, plus w (p+j.val)=j.val) ∧ w 0=x ∧ w (n-1)=y)

theorem useBlock {N s P : Nat} (n p x y a b : Nat) (w : SeqN)
    (hs : SeedOK n s p x y w=true)
    (size : N=n+2*a+2*b) (place : P=2*a+p)
    (ok : ((a=0 ∨ (n-1)/2<x+a) ∧ (b=0 ∨ (n-1)/2+a<y+b)) ∨
          ((b=0 ∨ (n-1)/2<y+b) ∧ (a=0 ∨ (n-1)/2+b<x+a))) :
    Fits N s P true := by
  unfold SeedOK at hs
  obtain ⟨A,B,C,D,hp,M,u,v⟩ := of_decide_eq_true hs
  have H : Rank n w := by
    constructor
    · intro i hi; exact A ⟨i,hi⟩
    · intro i j hi hj; exact B ⟨i,hi⟩ ⟨j,hj⟩
    · intro i hi; have h : plus w i<n-1 := C ⟨i,by omega⟩; omega
    · intro i j hi hj; exact D ⟨i,by omega⟩ ⟨j,by omega⟩
  have ext : ∃ f, Rank N f ∧ ∀ i, i<n → f (2*a+i)=w i := by
    rcases ok with ⟨l,r⟩|⟨r,l⟩
    · obtain ⟨g,G,e⟩ := growL (a:=a) H (by omega) (by omega)
      have eq := e (n-1) (by omega)
      rw [show 2*a+(n-1)=n+2*a-1 by omega] at eq
      obtain ⟨f,F,d⟩ := growR (a:=b) G (by omega) (by omega)
      rw [← size] at F
      exact ⟨f,F,fun i hi => (d _ (by omega : 2*a+i<n+2*a)).trans (e i hi)⟩
    · obtain ⟨g,G,e⟩ := growR (a:=b) H (by omega) (by omega)
      have eq := e 0 (by omega)
      obtain ⟨f,F,d⟩ := growL (a:=a) G (by omega) (by omega)
      rw [show n+2*b+2*a=N by omega] at F
      exact ⟨f,F,fun i hi => (d i (by omega)).trans (e i hi)⟩
  obtain ⟨f,F,e⟩ := ext
  obtain ⟨U,_,T⟩ := conv F 0
  refine ⟨_,U.toPathOK,?_,fun _ => ⟨_,U⟩⟩
  intro j hj
  rw [T _ (by omega)]
  have m : plus w (p+j)=j := M ⟨j,hj⟩
  unfold plus at m ⊢
  rw [show P+j=2*a+(p+j) by omega, Nat.add_assoc (2*a) (p+j) 1,
      e _ (by omega),e _ (by omega),m]

theorem weaken {n s p : Nat} (h : Fits n s p true) : Fits n s p false := by
  obtain ⟨f,F,T,_⟩ := h
  exact ⟨f,F,T,by simp⟩

theorem cert0 : SeedOK 4 3 0 0 1 (seq [0, 0, 1, 1])=true := by decide +kernel
theorem cert1 : SeedOK 5 3 0 0 2 (seq [0, 0, 1, 1, 2])=true := by decide +kernel
theorem cert2 : SeedOK 13 3 1 4 2 (seq [4, 0, 0, 1, 1, 2, 3, 3, 5, 4, 6, 5, 2])=true := by decide +kernel
theorem cert3 : SeedOK 15 3 1 3 4 (seq [3, 0, 0, 1, 1, 3, 2, 4, 5, 2, 6, 5, 7, 6, 4])=true := by decide +kernel
theorem cert4 : SeedOK 17 3 1 3 5 (seq [3, 0, 0, 1, 1, 3, 2, 4, 4, 5, 6, 6, 7, 7, 8, 2, 5])=true := by decide +kernel
theorem cert5 : SeedOK 11 3 1 3 2 (seq [3, 0, 0, 1, 1, 4, 5, 3, 4, 2, 2])=true := by decide +kernel
theorem cert6 : SeedOK 12 3 1 3 2 (seq [3, 0, 0, 1, 1, 3, 2, 4, 4, 5, 5, 2])=true := by decide +kernel
theorem cert7 : SeedOK 14 3 1 3 3 (seq [3, 0, 0, 1, 1, 4, 2, 2, 6, 6, 5, 5, 4, 3])=true := by decide +kernel
theorem cert8 : SeedOK 16 3 1 3 4 (seq [3, 0, 0, 1, 1, 3, 2, 5, 5, 6, 6, 7, 7, 2, 4, 4])=true := by decide +kernel
theorem cert9 : SeedOK 18 3 1 3 5 (seq [3, 0, 0, 1, 1, 3, 2, 4, 4, 6, 7, 2, 5, 7, 8, 8, 6, 5])=true := by decide +kernel
theorem cert10 : SeedOK 12 3 2 3 2 (seq [3, 3, 0, 0, 1, 1, 4, 4, 5, 5, 2, 2])=true := by decide +kernel
theorem cert11 : SeedOK 14 3 2 2 4 (seq [2, 3, 0, 0, 1, 1, 3, 5, 4, 2, 5, 6, 6, 4])=true := by decide +kernel
theorem cert12 : SeedOK 10 3 2 2 2 (seq [2, 3, 0, 0, 1, 1, 3, 4, 4, 2])=true := by decide +kernel
theorem cert13 : SeedOK 13 3 2 2 4 (seq [2, 3, 0, 0, 1, 1, 3, 4, 5, 5, 6, 2, 4])=true := by decide +kernel
theorem cert14 : SeedOK 15 3 2 2 5 (seq [2, 3, 0, 0, 1, 1, 3, 4, 4, 2, 7, 6, 6, 5, 5])=true := by decide +kernel
theorem cert15 : SeedOK 17 3 2 2 6 (seq [2, 3, 0, 0, 1, 1, 3, 4, 4, 2, 7, 5, 5, 6, 8, 7, 6])=true := by decide +kernel
theorem cert16 : SeedOK 11 3 2 3 2 (seq [3, 3, 0, 0, 1, 1, 4, 4, 5, 2, 2])=true := by decide +kernel
theorem cert17 : SeedOK 7 3 3 2 1 (seq [2, 2, 3, 0, 0, 1, 1])=true := by decide +kernel
theorem cert18 : SeedOK 12 3 3 2 3 (seq [2, 2, 3, 0, 0, 1, 1, 5, 5, 4, 4, 3])=true := by decide +kernel
theorem cert19 : SeedOK 14 3 3 2 4 (seq [2, 2, 3, 0, 0, 1, 1, 5, 4, 3, 5, 6, 6, 4])=true := by decide +kernel
theorem cert20 : SeedOK 16 3 3 5 2 (seq [5, 3, 3, 0, 0, 1, 1, 4, 6, 6, 7, 7, 4, 5, 2, 2])=true := by decide +kernel
theorem cert21 : SeedOK 12 3 4 3 2 (seq [3, 5, 5, 4, 0, 0, 1, 1, 2, 3, 4, 2])=true := by decide +kernel
theorem cert22 : SeedOK 13 3 4 2 4 (seq [2, 2, 3, 3, 0, 0, 1, 1, 6, 5, 5, 4, 4])=true := by decide +kernel
theorem cert23 : SeedOK 15 3 4 4 3 (seq [4, 2, 2, 3, 0, 0, 1, 1, 6, 4, 5, 6, 7, 5, 3])=true := by decide +kernel
theorem cert24 : SeedOK 17 3 4 6 2 (seq [6, 5, 3, 3, 0, 0, 1, 1, 4, 6, 7, 7, 8, 4, 5, 2, 2])=true := by decide +kernel
theorem cert25 : SeedOK 11 3 4 3 2 (seq [3, 4, 5, 3, 0, 0, 1, 1, 4, 2, 2])=true := by decide +kernel
theorem cert26 : SeedOK 15 3 5 5 2 (seq [5, 4, 4, 2, 3, 0, 0, 1, 1, 3, 7, 6, 6, 5, 2])=true := by decide +kernel
theorem cert27 : SeedOK 11 3 5 2 3 (seq [2, 4, 5, 3, 4, 0, 0, 1, 1, 2, 3])=true := by decide +kernel
theorem cert28 : SeedOK 14 3 5 2 4 (seq [2, 5, 4, 2, 3, 0, 0, 1, 1, 3, 5, 6, 6, 4])=true := by decide +kernel
theorem cert29 : SeedOK 10 3 5 2 2 (seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2])=true := by decide +kernel
theorem cert30 : SeedOK 16 3 6 5 2 (seq [5, 7, 7, 6, 2, 3, 0, 0, 1, 1, 3, 4, 6, 5, 4, 2])=true := by decide +kernel
theorem cert31 : SeedOK 17 3 6 3 5 (seq [3, 4, 4, 2, 2, 3, 0, 0, 1, 1, 8, 7, 7, 6, 6, 5, 5])=true := by decide +kernel
theorem cert32 : SeedOK 13 3 7 2 4 (seq [2, 4, 5, 5, 6, 2, 3, 0, 0, 1, 1, 3, 4])=true := by decide +kernel
theorem cert33 : SeedOK 12 3 7 2 3 (seq [2, 5, 5, 4, 4, 2, 3, 0, 0, 1, 1, 3])=true := by decide +kernel
theorem cert34 : SeedOK 14 3 8 2 4 (seq [2, 2, 5, 5, 6, 6, 3, 3, 0, 0, 1, 1, 4, 4])=true := by decide +kernel
theorem cert35 : SeedOK 13 3 8 2 4 (seq [2, 2, 6, 5, 5, 4, 3, 3, 0, 0, 1, 1, 4])=true := by decide +kernel
theorem cert36 : SeedOK 15 3 9 2 5 (seq [2, 2, 6, 5, 7, 6, 4, 3, 3, 0, 0, 1, 1, 4, 5])=true := by decide +kernel
theorem cert37 : SeedOK 14 3 9 2 4 (seq [2, 2, 6, 6, 5, 5, 4, 3, 3, 0, 0, 1, 1, 4])=true := by decide +kernel
theorem cert38 : SeedOK 16 3 10 2 5 (seq [2, 2, 3, 6, 6, 7, 7, 4, 4, 3, 0, 0, 1, 1, 5, 5])=true := by decide +kernel
theorem cert39 : SeedOK 15 3 10 4 3 (seq [4, 6, 7, 5, 6, 2, 5, 4, 2, 3, 0, 0, 1, 1, 3])=true := by decide +kernel
theorem cert40 : SeedOK 17 3 11 2 6 (seq [2, 5, 5, 7, 8, 6, 7, 4, 4, 2, 3, 0, 0, 1, 1, 3, 6])=true := by decide +kernel
theorem cert41 : SeedOK 16 3 11 4 3 (seq [4, 4, 2, 7, 7, 6, 6, 5, 5, 2, 3, 0, 0, 1, 1, 3])=true := by decide +kernel
theorem cert42 : SeedOK 18 3 12 3 5 (seq [3, 4, 4, 7, 8, 8, 6, 6, 7, 2, 2, 3, 0, 0, 1, 1, 5, 5])=true := by decide +kernel
theorem cert43 : SeedOK 17 3 12 3 5 (seq [3, 4, 8, 7, 7, 6, 4, 5, 6, 2, 2, 3, 0, 0, 1, 1, 5])=true := by decide +kernel
theorem cert44 : SeedOK 19 3 13 5 4 (seq [5, 3, 6, 8, 9, 7, 8, 5, 7, 4, 2, 2, 3, 0, 0, 1, 1, 6, 4])=true := by decide +kernel
theorem cert45 : SeedOK 18 3 13 5 3 (seq [5, 6, 8, 8, 7, 5, 2, 7, 6, 4, 4, 2, 3, 0, 0, 1, 1, 3])=true := by decide +kernel
theorem cert46 : SeedOK 20 3 14 3 6 (seq [3, 8, 9, 9, 7, 7, 8, 5, 5, 4, 4, 2, 2, 3, 0, 0, 1, 1, 6, 6])=true := by decide +kernel
theorem cert47 : SeedOK 19 3 14 3 6 (seq [3, 8, 9, 7, 8, 6, 7, 5, 5, 4, 4, 2, 2, 3, 0, 0, 1, 1, 6])=true := by decide +kernel
theorem cert48 : SeedOK 21 3 15 4 6 (seq [4, 7, 10, 9, 9, 5, 8, 8, 7, 3, 5, 4, 2, 2, 3, 0, 0, 1, 1, 6, 6])=true := by decide +kernel
theorem cert49 : SeedOK 22 3 16 5 5 (seq [5, 6, 6, 10, 10, 9, 9, 8, 7, 7, 3, 4, 4, 2, 2, 3, 0, 0, 1, 1, 8, 5])=true := by decide +kernel
theorem cert50 : SeedOK 21 3 16 3 7 (seq [3, 4, 10, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 2, 2, 3, 0, 0, 1, 1, 7])=true := by decide +kernel
theorem cert51 : SeedOK 11 3 5 3 2 (seq [3, 3, 4, 4, 5, 0, 0, 1, 1, 2, 2])=true := by decide +kernel
theorem cert52 : SeedOK 13 3 6 2 4 (seq [2, 5, 6, 4, 5, 3, 0, 0, 1, 1, 3, 2, 4])=true := by decide +kernel
theorem cert53 : SeedOK 12 3 5 2 3 (seq [2, 5, 5, 4, 4, 0, 0, 1, 1, 2, 3, 3])=true := by decide +kernel
theorem cert54 : SeedOK 14 3 7 2 4 (seq [2, 5, 6, 6, 4, 2, 3, 0, 0, 1, 1, 3, 5, 4])=true := by decide +kernel
theorem cert55 : SeedOK 16 3 9 4 3 (seq [4, 5, 7, 7, 6, 4, 2, 2, 3, 0, 0, 1, 1, 6, 5, 3])=true := by decide +kernel
theorem cert56 : SeedOK 18 3 11 5 3 (seq [5, 7, 8, 8, 6, 5, 4, 4, 2, 2, 3, 0, 0, 1, 1, 6, 7, 3])=true := by decide +kernel
theorem cert57 : SeedOK 14 3 6 2 4 (seq [2, 2, 3, 5, 4, 3, 0, 0, 1, 1, 5, 6, 6, 4])=true := by decide +kernel
theorem cert58 : SeedOK 13 3 5 2 4 (seq [2, 2, 5, 3, 3, 0, 0, 1, 1, 4, 6, 5, 4])=true := by decide +kernel
theorem cert59 : SeedOK 15 3 7 2 5 (seq [2, 4, 7, 6, 6, 2, 3, 0, 0, 1, 1, 3, 4, 5, 5])=true := by decide +kernel
theorem cert60 : SeedOK 17 3 9 6 2 (seq [6, 7, 8, 6, 5, 4, 4, 2, 3, 0, 0, 1, 1, 3, 7, 5, 2])=true := by decide +kernel
theorem cert61 : SeedOK 19 3 11 4 5 (seq [4, 5, 7, 8, 9, 7, 6, 4, 2, 2, 3, 0, 0, 1, 1, 6, 8, 3, 5])=true := by decide +kernel
theorem cert62 : SeedOK 15 3 7 5 2 (seq [5, 5, 6, 6, 7, 2, 3, 0, 0, 1, 1, 3, 4, 4, 2])=true := by decide +kernel
theorem cert63 : SeedOK 15 3 6 3 4 (seq [3, 4, 6, 2, 2, 3, 0, 0, 1, 1, 5, 6, 7, 5, 4])=true := by decide +kernel
theorem cert64 : SeedOK 16 3 7 4 3 (seq [4, 5, 6, 4, 2, 2, 3, 0, 0, 1, 1, 6, 7, 7, 5, 3])=true := by decide +kernel
theorem cert65 : SeedOK 18 3 9 5 3 (seq [5, 7, 6, 5, 4, 4, 2, 2, 3, 0, 0, 1, 1, 6, 8, 8, 7, 3])=true := by decide +kernel
theorem cert66 : SeedOK 13 3 2 4 2 (seq [4, 3, 0, 0, 1, 1, 3, 2, 6, 5, 5, 4, 2])=true := by decide +kernel
theorem cert67 : SeedOK 14 3 2 4 2 (seq [4, 4, 0, 0, 1, 1, 2, 3, 3, 6, 6, 5, 5, 2])=true := by decide +kernel
theorem cert68 : SeedOK 15 3 2 4 3 (seq [4, 3, 0, 0, 1, 1, 5, 4, 6, 5, 7, 6, 2, 2, 3])=true := by decide +kernel
theorem cert69 : SeedOK 16 3 2 5 2 (seq [5, 3, 0, 0, 1, 1, 4, 5, 6, 6, 7, 7, 3, 4, 2, 2])=true := by decide +kernel
theorem cert70 : SeedOK 17 3 2 5 3 (seq [5, 3, 0, 0, 1, 1, 4, 2, 2, 5, 6, 4, 8, 7, 7, 6, 3])=true := by decide +kernel
theorem cert71 : SeedOK 18 3 2 4 4 (seq [4, 3, 0, 0, 1, 1, 3, 2, 6, 6, 5, 5, 8, 8, 7, 7, 2, 4])=true := by decide +kernel
theorem cert72 : SeedOK 19 3 2 4 5 (seq [4, 3, 0, 0, 1, 1, 3, 2, 6, 4, 2, 7, 7, 5, 8, 8, 9, 6, 5])=true := by decide +kernel
theorem cert73 : SeedOK 20 3 2 4 5 (seq [4, 3, 0, 0, 1, 1, 3, 2, 6, 4, 2, 7, 5, 6, 7, 8, 8, 9, 9, 5])=true := by decide +kernel
theorem cert74 : SeedOK 21 3 2 4 6 (seq [4, 3, 0, 0, 1, 1, 3, 2, 7, 4, 2, 6, 8, 5, 5, 7, 9, 8, 10, 9, 6])=true := by decide +kernel
theorem cert75 : SeedOK 22 3 2 4 6 (seq [4, 3, 0, 0, 1, 1, 3, 2, 6, 4, 2, 7, 7, 5, 8, 8, 9, 9, 10, 10, 5, 6])=true := by decide +kernel
theorem row0_0 (l r : Nat) (h : l=0) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 4 0 0 1 ((l-0)/2) ((r-0)/2) (seq [0, 0, 1, 1]) cert0 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 5 0 0 2 ((l-0)/2) ((r-1)/2) (seq [0, 0, 1, 1, 2]) cert1 <;> omega

theorem row0_1 (l r : Nat) (h : l=1) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    by_cases eq8 : r=l+7
    · apply useBlock 13 1 4 2 ((l-1)/2) ((r-8)/2) (seq [4, 0, 0, 1, 1, 2, 3, 3, 5, 4, 6, 5, 2]) cert2 <;> omega
    by_cases eq10 : r=l+9
    · apply useBlock 15 1 3 4 ((l-1)/2) ((r-10)/2) (seq [3, 0, 0, 1, 1, 3, 2, 4, 5, 2, 6, 5, 7, 6, 4]) cert3 <;> omega
    by_cases eq12 : r=l+11
    · apply useBlock 17 1 3 5 ((l-1)/2) ((r-12)/2) (seq [3, 0, 0, 1, 1, 3, 2, 4, 4, 5, 6, 6, 7, 7, 8, 2, 5]) cert4 <;> omega
    apply useBlock 11 1 3 2 ((l-1)/2) ((r-6)/2) (seq [3, 0, 0, 1, 1, 4, 5, 3, 4, 2, 2]) cert5 <;> omega
  · have hb : r%2=1 := by omega
    by_cases eq7 : r=l+6
    · apply useBlock 12 1 3 2 ((l-1)/2) ((r-7)/2) (seq [3, 0, 0, 1, 1, 3, 2, 4, 4, 5, 5, 2]) cert6 <;> omega
    by_cases eq9 : r=l+8
    · apply useBlock 14 1 3 3 ((l-1)/2) ((r-9)/2) (seq [3, 0, 0, 1, 1, 4, 2, 2, 6, 6, 5, 5, 4, 3]) cert7 <;> omega
    by_cases eq11 : r=l+10
    · apply useBlock 16 1 3 4 ((l-1)/2) ((r-11)/2) (seq [3, 0, 0, 1, 1, 3, 2, 5, 5, 6, 6, 7, 7, 2, 4, 4]) cert8 <;> omega
    by_cases eq13 : r=l+12
    · apply useBlock 18 1 3 5 ((l-1)/2) ((r-13)/2) (seq [3, 0, 0, 1, 1, 3, 2, 4, 4, 6, 7, 2, 5, 7, 8, 8, 6, 5]) cert9 <;> omega
    apply useBlock 12 1 3 2 ((l-1)/2) ((r-7)/2) (seq [3, 0, 0, 1, 1, 3, 2, 4, 4, 5, 5, 2]) cert6 <;> omega

theorem row0_2 (l r : Nat) (h : l=2) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    by_cases eq6 : r=l+4
    · apply useBlock 12 2 3 2 ((l-2)/2) ((r-6)/2) (seq [3, 3, 0, 0, 1, 1, 4, 4, 5, 5, 2, 2]) cert10 <;> omega
    by_cases eq8 : r=l+6
    · apply useBlock 14 2 2 4 ((l-2)/2) ((r-8)/2) (seq [2, 3, 0, 0, 1, 1, 3, 5, 4, 2, 5, 6, 6, 4]) cert11 <;> omega
    apply useBlock 10 2 2 2 ((l-2)/2) ((r-4)/2) (seq [2, 3, 0, 0, 1, 1, 3, 4, 4, 2]) cert12 <;> omega
  · have hb : r%2=1 := by omega
    by_cases eq7 : r=l+5
    · apply useBlock 13 2 2 4 ((l-2)/2) ((r-7)/2) (seq [2, 3, 0, 0, 1, 1, 3, 4, 5, 5, 6, 2, 4]) cert13 <;> omega
    by_cases eq9 : r=l+7
    · apply useBlock 15 2 2 5 ((l-2)/2) ((r-9)/2) (seq [2, 3, 0, 0, 1, 1, 3, 4, 4, 2, 7, 6, 6, 5, 5]) cert14 <;> omega
    by_cases eq11 : r=l+9
    · apply useBlock 17 2 2 6 ((l-2)/2) ((r-11)/2) (seq [2, 3, 0, 0, 1, 1, 3, 4, 4, 2, 7, 5, 5, 6, 8, 7, 6]) cert15 <;> omega
    apply useBlock 11 2 3 2 ((l-2)/2) ((r-5)/2) (seq [3, 3, 0, 0, 1, 1, 4, 4, 5, 2, 2]) cert16 <;> omega

theorem row0_3 (l r : Nat) (h : l=3) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 7 3 2 1 ((l-3)/2) ((r-0)/2) (seq [2, 2, 3, 0, 0, 1, 1]) cert17 <;> omega
  · have hb : r%2=1 := by omega
    by_cases eq5 : r=l+2
    · apply useBlock 12 3 2 3 ((l-3)/2) ((r-5)/2) (seq [2, 2, 3, 0, 0, 1, 1, 5, 5, 4, 4, 3]) cert18 <;> omega
    by_cases eq7 : r=l+4
    · apply useBlock 14 3 2 4 ((l-3)/2) ((r-7)/2) (seq [2, 2, 3, 0, 0, 1, 1, 5, 4, 3, 5, 6, 6, 4]) cert19 <;> omega
    by_cases eq9 : r=l+6
    · apply useBlock 16 3 5 2 ((l-3)/2) ((r-9)/2) (seq [5, 3, 3, 0, 0, 1, 1, 4, 6, 6, 7, 7, 4, 5, 2, 2]) cert20 <;> omega
    apply useBlock 12 3 2 3 ((l-3)/2) ((r-5)/2) (seq [2, 2, 3, 0, 0, 1, 1, 5, 5, 4, 4, 3]) cert18 <;> omega

theorem row0_4 (l r : Nat) (h : l=4) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    by_cases eq4 : r=l+0
    · apply useBlock 12 4 3 2 ((l-4)/2) ((r-4)/2) (seq [3, 5, 5, 4, 0, 0, 1, 1, 2, 3, 4, 2]) cert21 <;> omega
    apply useBlock 4 0 0 1 ((l-0)/2) ((r-0)/2) (seq [0, 0, 1, 1]) cert0 <;> omega
  · have hb : r%2=1 := by omega
    by_cases eq5 : r=l+1
    · apply useBlock 13 4 2 4 ((l-4)/2) ((r-5)/2) (seq [2, 2, 3, 3, 0, 0, 1, 1, 6, 5, 5, 4, 4]) cert22 <;> omega
    by_cases eq7 : r=l+3
    · apply useBlock 15 4 4 3 ((l-4)/2) ((r-7)/2) (seq [4, 2, 2, 3, 0, 0, 1, 1, 6, 4, 5, 6, 7, 5, 3]) cert23 <;> omega
    by_cases eq9 : r=l+5
    · apply useBlock 17 4 6 2 ((l-4)/2) ((r-9)/2) (seq [6, 5, 3, 3, 0, 0, 1, 1, 4, 6, 7, 7, 8, 4, 5, 2, 2]) cert24 <;> omega
    apply useBlock 11 4 3 2 ((l-4)/2) ((r-3)/2) (seq [3, 4, 5, 3, 0, 0, 1, 1, 4, 2, 2]) cert25 <;> omega

theorem row0_5 (l r : Nat) (h : l=5) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    by_cases eq6 : r=l+1
    · apply useBlock 15 5 5 2 ((l-5)/2) ((r-6)/2) (seq [5, 4, 4, 2, 3, 0, 0, 1, 1, 3, 7, 6, 6, 5, 2]) cert26 <;> omega
    apply useBlock 11 5 2 3 ((l-5)/2) ((r-2)/2) (seq [2, 4, 5, 3, 4, 0, 0, 1, 1, 2, 3]) cert27 <;> omega
  · have hb : r%2=1 := by omega
    by_cases eq5 : r=l+0
    · apply useBlock 14 5 2 4 ((l-5)/2) ((r-5)/2) (seq [2, 5, 4, 2, 3, 0, 0, 1, 1, 3, 5, 6, 6, 4]) cert28 <;> omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-1)/2) (seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) cert29 <;> omega

theorem row0_6 (l r : Nat) (h : l=6) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    by_cases eq6 : r=l+0
    · apply useBlock 16 6 5 2 ((l-6)/2) ((r-6)/2) (seq [5, 7, 7, 6, 2, 3, 0, 0, 1, 1, 3, 4, 6, 5, 4, 2]) cert30 <;> omega
    apply useBlock 4 0 0 1 ((l-0)/2) ((r-0)/2) (seq [0, 0, 1, 1]) cert0 <;> omega
  · have hb : r%2=1 := by omega
    by_cases eq7 : r=l+1
    · apply useBlock 17 6 3 5 ((l-6)/2) ((r-7)/2) (seq [3, 4, 4, 2, 2, 3, 0, 0, 1, 1, 8, 7, 7, 6, 6, 5, 5]) cert31 <;> omega
    apply useBlock 5 0 0 2 ((l-0)/2) ((r-1)/2) (seq [0, 0, 1, 1, 2]) cert1 <;> omega

theorem row0_7 (l r : Nat) (h : l=7) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 13 7 2 4 ((l-7)/2) ((r-2)/2) (seq [2, 4, 5, 5, 6, 2, 3, 0, 0, 1, 1, 3, 4]) cert32 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 12 7 2 3 ((l-7)/2) ((r-1)/2) (seq [2, 5, 5, 4, 4, 2, 3, 0, 0, 1, 1, 3]) cert33 <;> omega

theorem row0_8 (l r : Nat) (h : l=8) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 14 8 2 4 ((l-8)/2) ((r-2)/2) (seq [2, 2, 5, 5, 6, 6, 3, 3, 0, 0, 1, 1, 4, 4]) cert34 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 13 8 2 4 ((l-8)/2) ((r-1)/2) (seq [2, 2, 6, 5, 5, 4, 3, 3, 0, 0, 1, 1, 4]) cert35 <;> omega

theorem row0_9 (l r : Nat) (h : l=9) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 15 9 2 5 ((l-9)/2) ((r-2)/2) (seq [2, 2, 6, 5, 7, 6, 4, 3, 3, 0, 0, 1, 1, 4, 5]) cert36 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 14 9 2 4 ((l-9)/2) ((r-1)/2) (seq [2, 2, 6, 6, 5, 5, 4, 3, 3, 0, 0, 1, 1, 4]) cert37 <;> omega

theorem row0_10 (l r : Nat) (h : l=10) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 16 10 2 5 ((l-10)/2) ((r-2)/2) (seq [2, 2, 3, 6, 6, 7, 7, 4, 4, 3, 0, 0, 1, 1, 5, 5]) cert38 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 15 10 4 3 ((l-10)/2) ((r-1)/2) (seq [4, 6, 7, 5, 6, 2, 5, 4, 2, 3, 0, 0, 1, 1, 3]) cert39 <;> omega

theorem row0_11 (l r : Nat) (h : l=11) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 17 11 2 6 ((l-11)/2) ((r-2)/2) (seq [2, 5, 5, 7, 8, 6, 7, 4, 4, 2, 3, 0, 0, 1, 1, 3, 6]) cert40 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 16 11 4 3 ((l-11)/2) ((r-1)/2) (seq [4, 4, 2, 7, 7, 6, 6, 5, 5, 2, 3, 0, 0, 1, 1, 3]) cert41 <;> omega

theorem row0_12 (l r : Nat) (h : l=12) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 18 12 3 5 ((l-12)/2) ((r-2)/2) (seq [3, 4, 4, 7, 8, 8, 6, 6, 7, 2, 2, 3, 0, 0, 1, 1, 5, 5]) cert42 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 17 12 3 5 ((l-12)/2) ((r-1)/2) (seq [3, 4, 8, 7, 7, 6, 4, 5, 6, 2, 2, 3, 0, 0, 1, 1, 5]) cert43 <;> omega

theorem row0_13 (l r : Nat) (h : l=13) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 19 13 5 4 ((l-13)/2) ((r-2)/2) (seq [5, 3, 6, 8, 9, 7, 8, 5, 7, 4, 2, 2, 3, 0, 0, 1, 1, 6, 4]) cert44 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 18 13 5 3 ((l-13)/2) ((r-1)/2) (seq [5, 6, 8, 8, 7, 5, 2, 7, 6, 4, 4, 2, 3, 0, 0, 1, 1, 3]) cert45 <;> omega

theorem row0_14 (l r : Nat) (h : l=14) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 20 14 3 6 ((l-14)/2) ((r-2)/2) (seq [3, 8, 9, 9, 7, 7, 8, 5, 5, 4, 4, 2, 2, 3, 0, 0, 1, 1, 6, 6]) cert46 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 19 14 3 6 ((l-14)/2) ((r-1)/2) (seq [3, 8, 9, 7, 8, 6, 7, 5, 5, 4, 4, 2, 2, 3, 0, 0, 1, 1, 6]) cert47 <;> omega

theorem row0_15 (l r : Nat) (h : l=15) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 21 15 4 6 ((l-15)/2) ((r-2)/2) (seq [4, 7, 10, 9, 9, 5, 8, 8, 7, 3, 5, 4, 2, 2, 3, 0, 0, 1, 1, 6, 6]) cert48 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 12 7 2 3 ((l-7)/2) ((r-1)/2) (seq [2, 5, 5, 4, 4, 2, 3, 0, 0, 1, 1, 3]) cert33 <;> omega

theorem row0_16 (l r : Nat) (h : l=16) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 22 16 5 5 ((l-16)/2) ((r-2)/2) (seq [5, 6, 6, 10, 10, 9, 9, 8, 7, 7, 3, 4, 4, 2, 2, 3, 0, 0, 1, 1, 8, 5]) cert49 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 21 16 3 7 ((l-16)/2) ((r-1)/2) (seq [3, 4, 10, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 2, 2, 3, 0, 0, 1, 1, 7]) cert50 <;> omega

theorem row0_17 (l r : Nat) (h : l=17) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 13 7 2 4 ((l-7)/2) ((r-2)/2) (seq [2, 4, 5, 5, 6, 2, 3, 0, 0, 1, 1, 3, 4]) cert32 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 12 7 2 3 ((l-7)/2) ((r-1)/2) (seq [2, 5, 5, 4, 4, 2, 3, 0, 0, 1, 1, 3]) cert33 <;> omega

theorem row0_18 (l r : Nat) (h : l=18) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 14 8 2 4 ((l-8)/2) ((r-2)/2) (seq [2, 2, 5, 5, 6, 6, 3, 3, 0, 0, 1, 1, 4, 4]) cert34 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 13 8 2 4 ((l-8)/2) ((r-1)/2) (seq [2, 2, 6, 5, 5, 4, 3, 3, 0, 0, 1, 1, 4]) cert35 <;> omega

theorem row0_19 (l r : Nat) (h : l=19) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 13 7 2 4 ((l-7)/2) ((r-2)/2) (seq [2, 4, 5, 5, 6, 2, 3, 0, 0, 1, 1, 3, 4]) cert32 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 12 7 2 3 ((l-7)/2) ((r-1)/2) (seq [2, 5, 5, 4, 4, 2, 3, 0, 0, 1, 1, 3]) cert33 <;> omega

theorem row0_20 (l r : Nat) (h : (20≤l ∧ l%2=0)) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 14 8 2 4 ((l-8)/2) ((r-2)/2) (seq [2, 2, 5, 5, 6, 6, 3, 3, 0, 0, 1, 1, 4, 4]) cert34 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 13 8 2 4 ((l-8)/2) ((r-1)/2) (seq [2, 2, 6, 5, 5, 4, 3, 3, 0, 0, 1, 1, 4]) cert35 <;> omega

theorem row0_21 (l r : Nat) (h : (20≤l ∧ l%2=1)) (le : l≤r) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : r%2=0
  · have hb : r%2=0 := by omega
    apply useBlock 13 7 2 4 ((l-7)/2) ((r-2)/2) (seq [2, 4, 5, 5, 6, 2, 3, 0, 0, 1, 1, 3, 4]) cert32 <;> omega
  · have hb : r%2=1 := by omega
    apply useBlock 12 7 2 3 ((l-7)/2) ((r-1)/2) (seq [2, 5, 5, 4, 4, 2, 3, 0, 0, 1, 1, 3]) cert33 <;> omega

theorem row1_0 (l r : Nat) (h : r=0) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 4 0 0 1 ((l-0)/2) ((r-0)/2) (seq [0, 0, 1, 1]) cert0 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 7 3 2 1 ((l-3)/2) ((r-0)/2) (seq [2, 2, 3, 0, 0, 1, 1]) cert17 <;> omega

theorem row1_1 (l r : Nat) (h : r=1) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 5 0 0 2 ((l-0)/2) ((r-1)/2) (seq [0, 0, 1, 1, 2]) cert1 <;> omega
  · have hb : l%2=1 := by omega
    by_cases eq7 : l=r+6
    · apply useBlock 12 7 2 3 ((l-7)/2) ((r-1)/2) (seq [2, 5, 5, 4, 4, 2, 3, 0, 0, 1, 1, 3]) cert33 <;> omega
    by_cases eq9 : l=r+8
    · apply useBlock 14 9 2 4 ((l-9)/2) ((r-1)/2) (seq [2, 2, 6, 6, 5, 5, 4, 3, 3, 0, 0, 1, 1, 4]) cert37 <;> omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-1)/2) (seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) cert29 <;> omega

theorem row1_2 (l r : Nat) (h : r=2) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 4 0 0 1 ((l-0)/2) ((r-0)/2) (seq [0, 0, 1, 1]) cert0 <;> omega
  · have hb : l%2=1 := by omega
    by_cases eq7 : l=r+5
    · apply useBlock 13 7 2 4 ((l-7)/2) ((r-2)/2) (seq [2, 4, 5, 5, 6, 2, 3, 0, 0, 1, 1, 3, 4]) cert32 <;> omega
    by_cases eq9 : l=r+7
    · apply useBlock 15 9 2 5 ((l-9)/2) ((r-2)/2) (seq [2, 2, 6, 5, 7, 6, 4, 3, 3, 0, 0, 1, 1, 4, 5]) cert36 <;> omega
    apply useBlock 11 5 3 2 ((l-5)/2) ((r-2)/2) (seq [3, 3, 4, 4, 5, 0, 0, 1, 1, 2, 2]) cert51 <;> omega

theorem row1_3 (l r : Nat) (h : r=3) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    by_cases eq6 : l=r+3
    · apply useBlock 13 6 2 4 ((l-6)/2) ((r-3)/2) (seq [2, 5, 6, 4, 5, 3, 0, 0, 1, 1, 3, 2, 4]) cert52 <;> omega
    apply useBlock 5 0 0 2 ((l-0)/2) ((r-1)/2) (seq [0, 0, 1, 1, 2]) cert1 <;> omega
  · have hb : l%2=1 := by omega
    by_cases eq5 : l=r+2
    · apply useBlock 12 5 2 3 ((l-5)/2) ((r-3)/2) (seq [2, 5, 5, 4, 4, 0, 0, 1, 1, 2, 3, 3]) cert53 <;> omega
    by_cases eq7 : l=r+4
    · apply useBlock 14 7 2 4 ((l-7)/2) ((r-3)/2) (seq [2, 5, 6, 6, 4, 2, 3, 0, 0, 1, 1, 3, 5, 4]) cert54 <;> omega
    by_cases eq9 : l=r+6
    · apply useBlock 16 9 4 3 ((l-9)/2) ((r-3)/2) (seq [4, 5, 7, 7, 6, 4, 2, 2, 3, 0, 0, 1, 1, 6, 5, 3]) cert55 <;> omega
    by_cases eq11 : l=r+8
    · apply useBlock 18 11 5 3 ((l-11)/2) ((r-3)/2) (seq [5, 7, 8, 8, 6, 5, 4, 4, 2, 2, 3, 0, 0, 1, 1, 6, 7, 3]) cert56 <;> omega
    apply useBlock 12 5 2 3 ((l-5)/2) ((r-3)/2) (seq [2, 5, 5, 4, 4, 0, 0, 1, 1, 2, 3, 3]) cert53 <;> omega

theorem row1_4 (l r : Nat) (h : r=4) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    by_cases eq4 : l=r+0
    · apply useBlock 12 4 3 2 ((l-4)/2) ((r-4)/2) (seq [3, 5, 5, 4, 0, 0, 1, 1, 2, 3, 4, 2]) cert21 <;> omega
    by_cases eq6 : l=r+2
    · apply useBlock 14 6 2 4 ((l-6)/2) ((r-4)/2) (seq [2, 2, 3, 5, 4, 3, 0, 0, 1, 1, 5, 6, 6, 4]) cert57 <;> omega
    apply useBlock 4 0 0 1 ((l-0)/2) ((r-0)/2) (seq [0, 0, 1, 1]) cert0 <;> omega
  · have hb : l%2=1 := by omega
    by_cases eq5 : l=r+1
    · apply useBlock 13 5 2 4 ((l-5)/2) ((r-4)/2) (seq [2, 2, 5, 3, 3, 0, 0, 1, 1, 4, 6, 5, 4]) cert58 <;> omega
    by_cases eq7 : l=r+3
    · apply useBlock 15 7 2 5 ((l-7)/2) ((r-4)/2) (seq [2, 4, 7, 6, 6, 2, 3, 0, 0, 1, 1, 3, 4, 5, 5]) cert59 <;> omega
    by_cases eq9 : l=r+5
    · apply useBlock 17 9 6 2 ((l-9)/2) ((r-4)/2) (seq [6, 7, 8, 6, 5, 4, 4, 2, 3, 0, 0, 1, 1, 3, 7, 5, 2]) cert60 <;> omega
    by_cases eq11 : l=r+7
    · apply useBlock 19 11 4 5 ((l-11)/2) ((r-4)/2) (seq [4, 5, 7, 8, 9, 7, 6, 4, 2, 2, 3, 0, 0, 1, 1, 6, 8, 3, 5]) cert61 <;> omega
    apply useBlock 15 7 5 2 ((l-7)/2) ((r-4)/2) (seq [5, 5, 6, 6, 7, 2, 3, 0, 0, 1, 1, 3, 4, 4, 2]) cert62 <;> omega

theorem row1_5 (l r : Nat) (h : r=5) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    by_cases eq6 : l=r+1
    · apply useBlock 15 6 3 4 ((l-6)/2) ((r-5)/2) (seq [3, 4, 6, 2, 2, 3, 0, 0, 1, 1, 5, 6, 7, 5, 4]) cert63 <;> omega
    apply useBlock 11 2 3 2 ((l-2)/2) ((r-5)/2) (seq [3, 3, 0, 0, 1, 1, 4, 4, 5, 2, 2]) cert16 <;> omega
  · have hb : l%2=1 := by omega
    by_cases eq5 : l=r+0
    · apply useBlock 14 5 2 4 ((l-5)/2) ((r-5)/2) (seq [2, 5, 4, 2, 3, 0, 0, 1, 1, 3, 5, 6, 6, 4]) cert28 <;> omega
    by_cases eq7 : l=r+2
    · apply useBlock 16 7 4 3 ((l-7)/2) ((r-5)/2) (seq [4, 5, 6, 4, 2, 2, 3, 0, 0, 1, 1, 6, 7, 7, 5, 3]) cert64 <;> omega
    by_cases eq9 : l=r+4
    · apply useBlock 18 9 5 3 ((l-9)/2) ((r-5)/2) (seq [5, 7, 6, 5, 4, 4, 2, 2, 3, 0, 0, 1, 1, 6, 8, 8, 7, 3]) cert65 <;> omega
    apply useBlock 12 3 2 3 ((l-3)/2) ((r-5)/2) (seq [2, 2, 3, 0, 0, 1, 1, 5, 5, 4, 4, 3]) cert18 <;> omega

theorem row1_6 (l r : Nat) (h : r=6) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    by_cases eq6 : l=r+0
    · apply useBlock 16 6 5 2 ((l-6)/2) ((r-6)/2) (seq [5, 7, 7, 6, 2, 3, 0, 0, 1, 1, 3, 4, 6, 5, 4, 2]) cert30 <;> omega
    apply useBlock 12 2 3 2 ((l-2)/2) ((r-6)/2) (seq [3, 3, 0, 0, 1, 1, 4, 4, 5, 5, 2, 2]) cert10 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 11 1 3 2 ((l-1)/2) ((r-6)/2) (seq [3, 0, 0, 1, 1, 4, 5, 3, 4, 2, 2]) cert5 <;> omega

theorem row1_7 (l r : Nat) (h : r=7) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 13 2 4 2 ((l-2)/2) ((r-7)/2) (seq [4, 3, 0, 0, 1, 1, 3, 2, 6, 5, 5, 4, 2]) cert66 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 12 1 3 2 ((l-1)/2) ((r-7)/2) (seq [3, 0, 0, 1, 1, 3, 2, 4, 4, 5, 5, 2]) cert6 <;> omega

theorem row1_8 (l r : Nat) (h : r=8) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-8)/2) (seq [4, 4, 0, 0, 1, 1, 2, 3, 3, 6, 6, 5, 5, 2]) cert67 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-8)/2) (seq [4, 0, 0, 1, 1, 2, 3, 3, 5, 4, 6, 5, 2]) cert2 <;> omega

theorem row1_9 (l r : Nat) (h : r=9) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 15 2 4 3 ((l-2)/2) ((r-9)/2) (seq [4, 3, 0, 0, 1, 1, 5, 4, 6, 5, 7, 6, 2, 2, 3]) cert68 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 14 1 3 3 ((l-1)/2) ((r-9)/2) (seq [3, 0, 0, 1, 1, 4, 2, 2, 6, 6, 5, 5, 4, 3]) cert7 <;> omega

theorem row1_10 (l r : Nat) (h : r=10) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 16 2 5 2 ((l-2)/2) ((r-10)/2) (seq [5, 3, 0, 0, 1, 1, 4, 5, 6, 6, 7, 7, 3, 4, 2, 2]) cert69 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 15 1 3 4 ((l-1)/2) ((r-10)/2) (seq [3, 0, 0, 1, 1, 3, 2, 4, 5, 2, 6, 5, 7, 6, 4]) cert3 <;> omega

theorem row1_11 (l r : Nat) (h : r=11) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 17 2 5 3 ((l-2)/2) ((r-11)/2) (seq [5, 3, 0, 0, 1, 1, 4, 2, 2, 5, 6, 4, 8, 7, 7, 6, 3]) cert70 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 16 1 3 4 ((l-1)/2) ((r-11)/2) (seq [3, 0, 0, 1, 1, 3, 2, 5, 5, 6, 6, 7, 7, 2, 4, 4]) cert8 <;> omega

theorem row1_12 (l r : Nat) (h : r=12) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 18 2 4 4 ((l-2)/2) ((r-12)/2) (seq [4, 3, 0, 0, 1, 1, 3, 2, 6, 6, 5, 5, 8, 8, 7, 7, 2, 4]) cert71 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 17 1 3 5 ((l-1)/2) ((r-12)/2) (seq [3, 0, 0, 1, 1, 3, 2, 4, 4, 5, 6, 6, 7, 7, 8, 2, 5]) cert4 <;> omega

theorem row1_13 (l r : Nat) (h : r=13) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 19 2 4 5 ((l-2)/2) ((r-13)/2) (seq [4, 3, 0, 0, 1, 1, 3, 2, 6, 4, 2, 7, 7, 5, 8, 8, 9, 6, 5]) cert72 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 18 1 3 5 ((l-1)/2) ((r-13)/2) (seq [3, 0, 0, 1, 1, 3, 2, 4, 4, 6, 7, 2, 5, 7, 8, 8, 6, 5]) cert9 <;> omega

theorem row1_14 (l r : Nat) (h : r=14) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 20 2 4 5 ((l-2)/2) ((r-14)/2) (seq [4, 3, 0, 0, 1, 1, 3, 2, 6, 4, 2, 7, 5, 6, 7, 8, 8, 9, 9, 5]) cert73 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 11 1 3 2 ((l-1)/2) ((r-6)/2) (seq [3, 0, 0, 1, 1, 4, 5, 3, 4, 2, 2]) cert5 <;> omega

theorem row1_15 (l r : Nat) (h : r=15) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 21 2 4 6 ((l-2)/2) ((r-15)/2) (seq [4, 3, 0, 0, 1, 1, 3, 2, 7, 4, 2, 6, 8, 5, 5, 7, 9, 8, 10, 9, 6]) cert74 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 12 1 3 2 ((l-1)/2) ((r-7)/2) (seq [3, 0, 0, 1, 1, 3, 2, 4, 4, 5, 5, 2]) cert6 <;> omega

theorem row1_16 (l r : Nat) (h : r=16) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 22 2 4 6 ((l-2)/2) ((r-16)/2) (seq [4, 3, 0, 0, 1, 1, 3, 2, 6, 4, 2, 7, 7, 5, 8, 8, 9, 9, 10, 10, 5, 6]) cert75 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 11 1 3 2 ((l-1)/2) ((r-6)/2) (seq [3, 0, 0, 1, 1, 4, 5, 3, 4, 2, 2]) cert5 <;> omega

theorem row1_17 (l r : Nat) (h : r=17) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 13 2 4 2 ((l-2)/2) ((r-7)/2) (seq [4, 3, 0, 0, 1, 1, 3, 2, 6, 5, 5, 4, 2]) cert66 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 12 1 3 2 ((l-1)/2) ((r-7)/2) (seq [3, 0, 0, 1, 1, 3, 2, 4, 4, 5, 5, 2]) cert6 <;> omega

theorem row1_18 (l r : Nat) (h : r=18) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-8)/2) (seq [4, 4, 0, 0, 1, 1, 2, 3, 3, 6, 6, 5, 5, 2]) cert67 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 11 1 3 2 ((l-1)/2) ((r-6)/2) (seq [3, 0, 0, 1, 1, 4, 5, 3, 4, 2, 2]) cert5 <;> omega

theorem row1_19 (l r : Nat) (h : r=19) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 13 2 4 2 ((l-2)/2) ((r-7)/2) (seq [4, 3, 0, 0, 1, 1, 3, 2, 6, 5, 5, 4, 2]) cert66 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 12 1 3 2 ((l-1)/2) ((r-7)/2) (seq [3, 0, 0, 1, 1, 3, 2, 4, 4, 5, 5, 2]) cert6 <;> omega

theorem row1_20 (l r : Nat) (h : (20≤r ∧ r%2=0)) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-8)/2) (seq [4, 4, 0, 0, 1, 1, 2, 3, 3, 6, 6, 5, 5, 2]) cert67 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 11 1 3 2 ((l-1)/2) ((r-6)/2) (seq [3, 0, 0, 1, 1, 4, 5, 3, 4, 2, 2]) cert5 <;> omega

theorem row1_21 (l r : Nat) (h : (20≤r ∧ r%2=1)) (le : r≤l) (lo : 8≤l+r) : Fits (l+r+4) 3 l true := by
  by_cases z : l%2=0
  · have hb : l%2=0 := by omega
    apply useBlock 13 2 4 2 ((l-2)/2) ((r-7)/2) (seq [4, 3, 0, 0, 1, 1, 3, 2, 6, 5, 5, 4, 2]) cert66 <;> omega
  · have hb : l%2=1 := by omega
    apply useBlock 12 1 3 2 ((l-1)/2) ((r-7)/2) (seq [3, 0, 0, 1, 1, 3, 2, 4, 4, 5, 5, 2]) cert6 <;> omega
theorem allThree (n : Nat) (hn : 12≤n) : AllAt n 3 true := by
  intro l hl
  let r := n-l-4
  have eq : n=l+r+4 := by unfold r; omega
  rw [eq]
  by_cases le : l≤r
  · have low : 8≤l+r := by omega
    by_cases e0 : l=0
    · exact row0_0 l r e0 (by omega) low
    by_cases e1 : l=1
    · exact row0_1 l r e1 (by omega) low
    by_cases e2 : l=2
    · exact row0_2 l r e2 (by omega) low
    by_cases e3 : l=3
    · exact row0_3 l r e3 (by omega) low
    by_cases e4 : l=4
    · exact row0_4 l r e4 (by omega) low
    by_cases e5 : l=5
    · exact row0_5 l r e5 (by omega) low
    by_cases e6 : l=6
    · exact row0_6 l r e6 (by omega) low
    by_cases e7 : l=7
    · exact row0_7 l r e7 (by omega) low
    by_cases e8 : l=8
    · exact row0_8 l r e8 (by omega) low
    by_cases e9 : l=9
    · exact row0_9 l r e9 (by omega) low
    by_cases e10 : l=10
    · exact row0_10 l r e10 (by omega) low
    by_cases e11 : l=11
    · exact row0_11 l r e11 (by omega) low
    by_cases e12 : l=12
    · exact row0_12 l r e12 (by omega) low
    by_cases e13 : l=13
    · exact row0_13 l r e13 (by omega) low
    by_cases e14 : l=14
    · exact row0_14 l r e14 (by omega) low
    by_cases e15 : l=15
    · exact row0_15 l r e15 (by omega) low
    by_cases e16 : l=16
    · exact row0_16 l r e16 (by omega) low
    by_cases e17 : l=17
    · exact row0_17 l r e17 (by omega) low
    by_cases e18 : l=18
    · exact row0_18 l r e18 (by omega) low
    by_cases e19 : l=19
    · exact row0_19 l r e19 (by omega) low
    by_cases h : l%2=0
    · exact row0_20 l r (by omega) (by omega) low
    exact row0_21 l r (by omega) (by omega) low
  · have low : 8≤l+r := by omega
    by_cases e0 : r=0
    · exact row1_0 l r e0 (by omega) low
    by_cases e1 : r=1
    · exact row1_1 l r e1 (by omega) low
    by_cases e2 : r=2
    · exact row1_2 l r e2 (by omega) low
    by_cases e3 : r=3
    · exact row1_3 l r e3 (by omega) low
    by_cases e4 : r=4
    · exact row1_4 l r e4 (by omega) low
    by_cases e5 : r=5
    · exact row1_5 l r e5 (by omega) low
    by_cases e6 : r=6
    · exact row1_6 l r e6 (by omega) low
    by_cases e7 : r=7
    · exact row1_7 l r e7 (by omega) low
    by_cases e8 : r=8
    · exact row1_8 l r e8 (by omega) low
    by_cases e9 : r=9
    · exact row1_9 l r e9 (by omega) low
    by_cases e10 : r=10
    · exact row1_10 l r e10 (by omega) low
    by_cases e11 : r=11
    · exact row1_11 l r e11 (by omega) low
    by_cases e12 : r=12
    · exact row1_12 l r e12 (by omega) low
    by_cases e13 : r=13
    · exact row1_13 l r e13 (by omega) low
    by_cases e14 : r=14
    · exact row1_14 l r e14 (by omega) low
    by_cases e15 : r=15
    · exact row1_15 l r e15 (by omega) low
    by_cases e16 : r=16
    · exact row1_16 l r e16 (by omega) low
    by_cases e17 : r=17
    · exact row1_17 l r e17 (by omega) low
    by_cases e18 : r=18
    · exact row1_18 l r e18 (by omega) low
    by_cases e19 : r=19
    · exact row1_19 l r e19 (by omega) low
    by_cases h : r%2=0
    · exact row1_20 l r (by omega) (by omega) low
    exact row1_21 l r (by omega) (by omega) low
theorem allTwo (n : Nat) (hn : 12≤n) : AllAt n 2 true := by
  intro p hp
  by_cases h : p+3<n
  · obtain ⟨f,F,T,A⟩ := allThree n hn p h
    exact ⟨f,F,fun j hj => T j (by omega),A⟩
  by_cases e : n%2=0
  · apply useBlock 6 3 1 1 ((n-6)/2) 0 (seq [1,2,2,0,0,1])
    · decide +kernel
    all_goals omega
  · apply useBlock 3 0 0 1 ((n-3)/2) 0 (seq [0,0,1])
    · decide +kernel
    all_goals omega

def trial (n s p : Nat) (a : Bool) (t : Nat) :
    List (Nat × Nat) → List Nat → List Nat → SeqN → Bool
  | [], _, _, _ => true
  | (i,j)::rest, vs, ds, g =>
    (List.range n).any fun x =>
      let d := diff x (g j)
      let k := min i j
      decide (x ∉ vs ∧ d ∉ ds ∧
         (a=true → ¬(x<t ↔ g j<t)) ∧
         (p≤k → k<p+s → d=n-1-(k-p))) &&
      trial n s p a t rest (x::vs) (d::ds) (fun z => if z=i then x else g z)

def legal (n : Nat) : List (Nat × Nat) → List Nat → List Nat → Bool
  | [],_,_ => true
  | (i,j)::rest, v, e =>
    decide (i<n ∧ i ∉ v ∧ j ∈ v ∧ (i+1=j ∨ j+1=i) ∧ min i j ∉ e) &&
    legal n rest (i::v) (min i j::e)

def edgeD (f : SeqN) (i : Nat) := diff (f i) (f (i+1))

theorem trial_true {n s p t : Nat} {a : Bool} {f : SeqN}
    (F : PathOK n f) (T : Top n s p f)
    (A : a=true → ∀ i, i+1<n → ¬(f i<t ↔ f (i+1)<t))
    (steps : List (Nat × Nat)) (v e : List Nat) (g : SeqN)
    (L : legal n steps v e=true)
    (V : ∀ i ∈ v, i<n) (E : ∀ i ∈ e, i+1<n) (G : ∀ i ∈ v, g i=f i) :
    trial n s p a t steps (v.map f) (e.map (edgeD f)) g=true := by
  induction steps generalizing v e g with
  | nil => rfl
  | cons z rest ih =>
    obtain ⟨i,j⟩ := z
    rw [legal,Bool.and_eq_true] at L
    obtain ⟨hi,vi,vj,adj,de⟩ := of_decide_eq_true L.1
    have hj := V j vj
    have hk : min i j+1<n := by omega
    have eq : diff (f i) (g j)=edgeD f (min i j) := by
      rw [G j vj]
      unfold edgeD
      rcases adj with h|h
      · rw [Nat.min_eq_left (by omega : i≤j),h]
      · rw [Nat.min_eq_right (by omega : j≤i),h]
        unfold diff; omega
    rw [trial,List.any_eq_true]
    refine ⟨f i,List.mem_range.mpr (F.lt i hi),?_⟩
    try dsimp only
    rw [Bool.and_eq_true]
    constructor
    · apply decide_eq_true
      refine ⟨?_,?_,?_,?_⟩
      · intro h
        obtain ⟨b,hb,be⟩ := List.mem_map.mp h
        exact vi ((F.inj b i (V b hb) hi be) ▸ hb)
      · rw [eq]
        intro h
        obtain ⟨b,hb,be⟩ := List.mem_map.mp h
        exact de ((F.dinj b _ (E b hb) hk be) ▸ hb)
      · intro h
        rw [G j vj]
        rcases adj with h'|h'
        · subst j; exact A h i (by omega)
        · subst i; exact fun he => A h j (by omega) he.symm
      · intro h1 h2
        rw [eq]
        have m := T (min i j-p) (by omega)
        rw [show p+(min i j-p)=min i j by omega] at m
        exact m
    · rw [eq]
      refine ih (i::v) (min i j::e) (fun z => if z=i then f i else g z) L.2 ?_ ?_ ?_
      · intro u hu
        rcases List.mem_cons.mp hu with rfl|h
        · exact hi
        · exact V u h
      · intro u hu
        rcases List.mem_cons.mp hu with rfl|h
        · exact hk
        · exact E u h
      · intro u hu
        by_cases b : u=i
        · simp [b]
        · simp [b,G u ((List.mem_cons.mp hu).resolve_left b)]

def test (n s p : Nat) (a : Bool) (steps : List (Nat × Nat)) :=
  (List.range (n+1)).any fun t =>
    (List.range n).any fun x =>
      trial n s p a t steps [x] [] (fun _ => x)

theorem obstruct {n s : Nat} {a : Bool} (p : Nat) (steps : List (Nat × Nat))
    (hi : p+s<n) (L : legal n steps [p] []=true)
    (no : test n s p a steps=false) : ¬AllAt n s a := by
  intro h
  obtain ⟨f,F,T,A⟩ := h p hi
  obtain ⟨t,ht,H⟩ : ∃ t, t≤n ∧ (a=true → ∀ i, i+1<n → ¬(f i<t ↔ f (i+1)<t)) := by
    by_cases b : a=true
    · obtain ⟨t,B⟩ := A b
      refine ⟨min t n,by omega,?_⟩
      intro _ i hi'
      have := F.lt i (by omega)
      have := F.lt (i+1) hi'
      have := B.side i hi'
      omega
    · exact ⟨0,by omega,fun u => False.elim (b u)⟩
  have yes : test n s p a steps=true := by
    unfold test
    apply List.any_eq_true.mpr
    refine ⟨t,List.mem_range.mpr (by omega),List.any_eq_true.mpr ?_⟩
    refine ⟨f p,List.mem_range.mpr (F.lt p (by omega)),?_⟩
    exact trial_true F T H steps [p] [] (fun _ => f p) L
      (by simp <;> omega) (by simp) (by intro i h; simp at h; rw [h])
  rw [no] at yes
  contradiction

theorem plain {n s p : Nat} (f : SeqN)
    (h : (∀ i : Fin n, f i<n) ∧
       (∀ i j : Fin n, f i=f j → i.val=j.val) ∧
       (∀ i j : Fin (n-1), edgeD f i=edgeD f j → i.val=j.val) ∧
       (∀ j : Fin s, edgeD f (p+j.val)=n-1-j.val)) : Fits n s p false := by
  obtain ⟨A,B,C,D⟩ := h
  exact ⟨f,⟨fun i hi => A ⟨i,hi⟩,fun i j hi hj => B ⟨i,hi⟩ ⟨j,hj⟩,
    fun i j hi hj => C ⟨i,by omega⟩ ⟨j,by omega⟩⟩,
    fun j hj => D ⟨j,hj⟩,by simp⟩
theorem alpha2yes3 : AllAt 3 2 true := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply useBlock 3 0 0 1 0 0 (seq [0, 0, 1])
    · decide +kernel
    all_goals omega
  omega
theorem alpha2no4 : ¬AllAt 4 2 true := by
  apply obstruct 1 [(2, 1), (3, 2), (0, 1)] <;> decide +kernel
theorem alpha2no5 : ¬AllAt 5 2 true := by
  apply obstruct 1 [(2, 1), (3, 2), (0, 1), (4, 3)] <;> decide +kernel
theorem alpha2no6 : ¬AllAt 6 2 true := by
  apply obstruct 1 [(2, 1), (3, 2), (0, 1), (4, 3), (5, 4)] <;> decide +kernel
theorem alpha2no7 : ¬AllAt 7 2 true := by
  apply obstruct 2 [(3, 2), (4, 3), (1, 2), (0, 1), (5, 4), (6, 5)] <;> decide +kernel
theorem alpha2no8 : ¬AllAt 8 2 true := by
  apply obstruct 1 [(2, 1), (3, 2), (0, 1), (4, 3), (5, 4), (6, 5), (7, 6)] <;> decide +kernel
theorem alpha2no9 : ¬AllAt 9 2 true := by
  apply obstruct 1 [(2, 1), (3, 2), (0, 1), (4, 3), (5, 4), (6, 5), (7, 6), (8, 7)] <;> decide +kernel
theorem alpha2yes10 : AllAt 10 2 true := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply useBlock 10 0 0 4 0 0 (seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4])
    · decide +kernel
    all_goals omega
  by_cases h1 : p=1
  · subst p
    apply useBlock 10 1 2 2 0 0 (seq [2, 0, 0, 1, 3, 3, 4, 4, 1, 2])
    · decide +kernel
    all_goals omega
  by_cases h2 : p=2
  · subst p
    apply useBlock 10 2 3 1 0 0 (seq [3, 2, 0, 0, 1, 3, 4, 4, 2, 1])
    · decide +kernel
    all_goals omega
  by_cases h3 : p=3
  · subst p
    apply useBlock 10 3 1 3 0 0 (seq [1, 2, 2, 0, 0, 1, 4, 4, 3, 3])
    · decide +kernel
    all_goals omega
  by_cases h4 : p=4
  · subst p
    apply useBlock 10 4 3 1 0 0 (seq [3, 4, 4, 2, 0, 0, 1, 3, 2, 1])
    · decide +kernel
    all_goals omega
  by_cases h5 : p=5
  · subst p
    apply useBlock 10 5 2 2 0 0 (seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2])
    · decide +kernel
    all_goals omega
  by_cases h6 : p=6
  · subst p
    apply useBlock 10 6 3 1 0 0 (seq [3, 4, 4, 2, 2, 3, 0, 0, 1, 1])
    · decide +kernel
    all_goals omega
  by_cases h7 : p=7
  · subst p
    apply useBlock 10 7 3 1 0 0 (seq [3, 3, 4, 4, 1, 2, 2, 0, 0, 1])
    · decide +kernel
    all_goals omega
  omega
theorem alpha2no11 : ¬AllAt 11 2 true := by
  apply obstruct 3 [(4, 3), (5, 4), (2, 3), (1, 2), (0, 1), (6, 5), (7, 6), (8, 7), (9, 8), (10, 9)] <;> decide +kernel
theorem alpha2 (n : Nat) (lo : 3≤n) : AllAt n 2 true ↔ n=3 ∨ n=10 ∨ 12≤n := by
  constructor
  · intro H
    have ne4 : n≠4 := by intro hv; subst n; exact alpha2no4 H
    have ne5 : n≠5 := by intro hv; subst n; exact alpha2no5 H
    have ne6 : n≠6 := by intro hv; subst n; exact alpha2no6 H
    have ne7 : n≠7 := by intro hv; subst n; exact alpha2no7 H
    have ne8 : n≠8 := by intro hv; subst n; exact alpha2no8 H
    have ne9 : n≠9 := by intro hv; subst n; exact alpha2no9 H
    have ne11 : n≠11 := by intro hv; subst n; exact alpha2no11 H
    omega
  · intro h
    by_cases e3 : n=3
    · subst n; exact alpha2yes3
    by_cases e10 : n=10
    · subst n; exact alpha2yes10
    exact allTwo n (by omega)
theorem ordinary2yes3 : AllAt 3 2 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (seq [0, 2, 1])
    decide +kernel
  omega
theorem ordinary2no4 : ¬AllAt 4 2 false := by
  apply obstruct 1 [(2, 1), (3, 2), (0, 1)] <;> decide +kernel
theorem ordinary2no5 : ¬AllAt 5 2 false := by
  apply obstruct 1 [(2, 1), (3, 2), (0, 1), (4, 3)] <;> decide +kernel
theorem ordinary2yes6 : AllAt 6 2 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (seq [0, 5, 1, 4, 2, 3])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (seq [2, 0, 5, 1, 4, 3])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (seq [3, 2, 0, 5, 1, 4])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (seq [4, 2, 3, 0, 5, 1])
    decide +kernel
  omega
theorem ordinary2no7 : ¬AllAt 7 2 false := by
  apply obstruct 2 [(3, 2), (4, 3), (1, 2), (0, 1), (5, 4), (6, 5)] <;> decide +kernel
theorem ordinary2yes8 : AllAt 8 2 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (seq [0, 7, 1, 6, 2, 5, 3, 4])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (seq [3, 0, 7, 1, 6, 2, 4, 5])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (seq [4, 5, 0, 7, 1, 3, 6, 2])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (seq [4, 5, 3, 0, 7, 1, 6, 2])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (seq [2, 5, 3, 4, 0, 7, 1, 6])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (seq [3, 4, 6, 2, 5, 0, 7, 1])
    decide +kernel
  omega
theorem ordinary2yes9 : AllAt 9 2 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (seq [0, 8, 1, 7, 2, 6, 3, 5, 4])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (seq [3, 0, 8, 1, 7, 2, 6, 4, 5])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (seq [2, 5, 0, 8, 1, 7, 3, 4, 6])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (seq [4, 5, 3, 0, 8, 1, 7, 2, 6])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (seq [6, 3, 5, 4, 0, 8, 1, 7, 2])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (seq [3, 4, 6, 2, 5, 0, 8, 1, 7])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (seq [5, 3, 4, 7, 2, 6, 0, 8, 1])
    decide +kernel
  omega
theorem ordinary2yes10 : AllAt 10 2 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (seq [0, 9, 1, 8, 2, 7, 3, 6, 4, 5])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (seq [4, 0, 9, 1, 8, 2, 7, 5, 6, 3])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (seq [3, 5, 0, 9, 1, 8, 2, 6, 7, 4])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (seq [6, 3, 4, 0, 9, 1, 8, 2, 7, 5])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (seq [6, 3, 5, 4, 0, 9, 1, 8, 2, 7])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (seq [7, 3, 6, 4, 5, 0, 9, 1, 8, 2])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (seq [5, 3, 4, 7, 2, 6, 0, 9, 1, 8])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (seq [6, 3, 5, 4, 8, 2, 7, 0, 9, 1])
    decide +kernel
  omega
theorem ordinary2yes11 : AllAt 11 2 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (seq [0, 10, 1, 9, 2, 8, 3, 7, 4, 6, 5])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (seq [4, 0, 10, 1, 9, 2, 8, 3, 6, 5, 7])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (seq [7, 4, 0, 10, 1, 9, 2, 8, 3, 5, 6])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (seq [7, 5, 4, 0, 10, 1, 9, 2, 8, 3, 6])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (seq [6, 5, 7, 4, 0, 10, 1, 9, 2, 8, 3])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (seq [7, 3, 6, 4, 5, 0, 10, 1, 9, 2, 8])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (seq [7, 5, 4, 8, 3, 6, 0, 10, 1, 9, 2])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (seq [6, 3, 5, 4, 8, 2, 7, 0, 10, 1, 9])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (seq [6, 3, 7, 5, 4, 9, 2, 8, 0, 10, 1])
    decide +kernel
  omega
theorem ordinary2 (n : Nat) (lo : 3≤n) : AllAt n 2 false ↔ n=3 ∨ n=6 ∨ 8≤n := by
  constructor
  · intro H
    have ne4 : n≠4 := by intro hv; subst n; exact ordinary2no4 H
    have ne5 : n≠5 := by intro hv; subst n; exact ordinary2no5 H
    have ne7 : n≠7 := by intro hv; subst n; exact ordinary2no7 H
    omega
  · intro h
    by_cases e3 : n=3
    · subst n; exact ordinary2yes3
    by_cases e6 : n=6
    · subst n; exact ordinary2yes6
    by_cases e8 : n=8
    · subst n; exact ordinary2yes8
    by_cases e9 : n=9
    · subst n; exact ordinary2yes9
    by_cases e10 : n=10
    · subst n; exact ordinary2yes10
    by_cases e11 : n=11
    · subst n; exact ordinary2yes11
    exact fun p hp => weaken (allTwo n (by omega) p hp)
theorem alpha3yes4 : AllAt 4 3 true := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply useBlock 4 0 0 1 0 0 (seq [0, 0, 1, 1])
    · decide +kernel
    all_goals omega
  omega
theorem alpha3no5 : ¬AllAt 5 3 true := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (0, 1)] <;> decide +kernel
theorem alpha3no6 : ¬AllAt 6 3 true := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (0, 1), (5, 4)] <;> decide +kernel
theorem alpha3no7 : ¬AllAt 7 3 true := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (0, 1), (5, 4), (6, 5)] <;> decide +kernel
theorem alpha3no8 : ¬AllAt 8 3 true := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (0, 1), (5, 4), (6, 5), (7, 6)] <;> decide +kernel
theorem alpha3no9 : ¬AllAt 9 3 true := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (0, 1), (5, 4), (6, 5), (7, 6), (8, 7)] <;> decide +kernel
theorem alpha3no10 : ¬AllAt 10 3 true := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (0, 1), (5, 4), (6, 5), (7, 6), (8, 7), (9, 8)] <;> decide +kernel
theorem alpha3no11 : ¬AllAt 11 3 true := by
  apply obstruct 3 [(4, 3), (5, 4), (6, 5), (2, 3), (1, 2), (0, 1), (7, 6), (8, 7), (9, 8), (10, 9)] <;> decide +kernel
theorem alpha3 (n : Nat) (lo : 4≤n) : AllAt n 3 true ↔ n=4 ∨ 12≤n := by
  constructor
  · intro H
    have ne5 : n≠5 := by intro hv; subst n; exact alpha3no5 H
    have ne6 : n≠6 := by intro hv; subst n; exact alpha3no6 H
    have ne7 : n≠7 := by intro hv; subst n; exact alpha3no7 H
    have ne8 : n≠8 := by intro hv; subst n; exact alpha3no8 H
    have ne9 : n≠9 := by intro hv; subst n; exact alpha3no9 H
    have ne10 : n≠10 := by intro hv; subst n; exact alpha3no10 H
    have ne11 : n≠11 := by intro hv; subst n; exact alpha3no11 H
    omega
  · intro h
    by_cases e4 : n=4
    · subst n; exact alpha3yes4
    exact allThree n (by omega)
theorem ordinary3yes4 : AllAt 4 3 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (seq [0, 3, 1, 2])
    decide +kernel
  omega
theorem ordinary3no5 : ¬AllAt 5 3 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (0, 1)] <;> decide +kernel
theorem ordinary3yes6 : AllAt 6 3 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (seq [0, 5, 1, 4, 2, 3])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (seq [2, 0, 5, 1, 4, 3])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (seq [3, 2, 0, 5, 1, 4])
    decide +kernel
  omega
theorem ordinary3no7 : ¬AllAt 7 3 false := by
  apply obstruct 2 [(3, 2), (4, 3), (5, 4), (1, 2), (0, 1), (6, 5)] <;> decide +kernel
theorem ordinary3no8 : ¬AllAt 8 3 false := by
  apply obstruct 2 [(3, 2), (4, 3), (5, 4), (1, 2), (0, 1), (6, 5), (7, 6)] <;> decide +kernel
theorem ordinary3yes9 : AllAt 9 3 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (seq [0, 8, 1, 7, 2, 6, 3, 5, 4])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (seq [3, 0, 8, 1, 7, 2, 6, 4, 5])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (seq [2, 5, 0, 8, 1, 7, 3, 4, 6])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (seq [4, 5, 3, 0, 8, 1, 7, 2, 6])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (seq [6, 3, 5, 4, 0, 8, 1, 7, 2])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (seq [3, 4, 6, 2, 5, 0, 8, 1, 7])
    decide +kernel
  omega
theorem ordinary3yes10 : AllAt 10 3 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (seq [0, 9, 1, 8, 2, 7, 3, 6, 4, 5])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (seq [4, 0, 9, 1, 8, 2, 7, 5, 6, 3])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (seq [3, 5, 0, 9, 1, 8, 2, 6, 7, 4])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (seq [6, 3, 4, 0, 9, 1, 8, 2, 7, 5])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (seq [6, 3, 5, 4, 0, 9, 1, 8, 2, 7])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (seq [7, 3, 6, 4, 5, 0, 9, 1, 8, 2])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (seq [5, 3, 4, 7, 2, 6, 0, 9, 1, 8])
    decide +kernel
  omega
theorem ordinary3yes11 : AllAt 11 3 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (seq [0, 10, 1, 9, 2, 8, 3, 7, 4, 6, 5])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (seq [4, 0, 10, 1, 9, 2, 8, 3, 6, 5, 7])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (seq [7, 4, 0, 10, 1, 9, 2, 8, 3, 5, 6])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (seq [7, 5, 4, 0, 10, 1, 9, 2, 8, 3, 6])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (seq [6, 5, 7, 4, 0, 10, 1, 9, 2, 8, 3])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (seq [7, 3, 6, 4, 5, 0, 10, 1, 9, 2, 8])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (seq [7, 5, 4, 8, 3, 6, 0, 10, 1, 9, 2])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (seq [6, 3, 5, 4, 8, 2, 7, 0, 10, 1, 9])
    decide +kernel
  omega
theorem ordinary3 (n : Nat) (lo : 4≤n) : AllAt n 3 false ↔ n=4 ∨ n=6 ∨ 9≤n := by
  constructor
  · intro H
    have ne5 : n≠5 := by intro hv; subst n; exact ordinary3no5 H
    have ne7 : n≠7 := by intro hv; subst n; exact ordinary3no7 H
    have ne8 : n≠8 := by intro hv; subst n; exact ordinary3no8 H
    omega
  · intro h
    by_cases e4 : n=4
    · subst n; exact ordinary3yes4
    by_cases e6 : n=6
    · subst n; exact ordinary3yes6
    by_cases e9 : n=9
    · subst n; exact ordinary3yes9
    by_cases e10 : n=10
    · subst n; exact ordinary3yes10
    by_cases e11 : n=11
    · subst n; exact ordinary3yes11
    exact fun p hp => weaken (allThree n (by omega) p hp)
theorem oddSharp (n : Nat) (lo : 13≤n) :
    AllAt n 2 true ∧ ¬AllAt 11 2 true := by
  exact ⟨allTwo n (by omega),alpha2no11⟩

#check alpha2
#print axioms alpha2
#check ordinary2
#print axioms ordinary2
#check alpha3
#print axioms alpha3
#check ordinary3
#print axioms ordinary3
#check oddSharp
#print axioms oddSharp
end PathAudit

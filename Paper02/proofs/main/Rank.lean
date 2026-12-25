import Check
namespace Spider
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

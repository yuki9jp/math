import Lift
namespace Spider
set_option maxHeartbeats 4000000
def rd (A : List (List Nat)) (i j : Nat) : Nat := (A.getD i []).getD j 0
def seq (P : List Nat) (j : Nat) := P.getD j 0

def pathTest (l : Nat) (p : Nat → Nat) := decide (
 (∀ j : Fin l, p j < l) ∧
 (∀ j b : Fin l, p j=p b → j.val=b.val) ∧
 (∀ j b : Fin l, j.val+1<l → b.val+1<l →
  diff (p j) (p (j.val+1))=diff (p b) (p (b.val+1)) → j.val=b.val))

def coreTest (r l t c d : Nat) (g : Row) := decide (
 (c<t ∧ t≤r*l+1 ∧ d≤1 ∧ d<r) ∧
 (∀ i : Fin r, ∀ j : Fin l,
   g i j ≤ r*l ∧ g i j ≠ c ∧ 1 ≤ wt c g i j ∧ wt c g i j ≤ r*l ∧
   ((g i j<t ↔ (if j.val=0 then c else g i (j.val-1))<t) ↔ d=1 ∧ wt c g i j=l)) ∧
 (∀ i : Fin r, ∀ j : Fin l, ∀ a : Fin r, ∀ b : Fin l,
  (g i j=g a b ∨ wt c g i j=wt c g a b) → i.val=a.val ∧ j.val=b.val))

theorem coreSound {r l t c d : Nat} {g : Row}
 (h : coreTest r l t c d g = true) : Core r l t c d g := by
 unfold coreTest at h
 obtain ⟨⟨a,b,e,f⟩,u,v⟩ := of_decide_eq_true h
 refine ⟨a,b,e,f,⟨?_,?_⟩,?_,⟨?_,?_⟩,?_⟩
 · intro i j hi hj; exact ⟨Nat.zero_le _, (u ⟨i,hi⟩ ⟨j,hj⟩).1⟩
 · intro i j m n hi hj hm hn h
   exact v ⟨i,hi⟩ ⟨j,hj⟩ ⟨m,hm⟩ ⟨n,hn⟩ (.inl h)
 · intro i j hi hj; exact (u ⟨i,hi⟩ ⟨j,hj⟩).2.1
 · intro i j hi hj
   have H := (u ⟨i,hi⟩ ⟨j,hj⟩).2.2
   exact ⟨H.1,H.2.1⟩
 · intro i j m n hi hj hm hn h
   exact v ⟨i,hi⟩ ⟨j,hj⟩ ⟨m,hm⟩ ⟨n,hn⟩ (.inr h)
 · intro i j hi hj
   have H := (u ⟨i,hi⟩ ⟨j,hj⟩).2.2.2.2
   cases j <;> simpa [wt,weight,mk,parent] using H

theorem pathSound {l} {p} (h : pathTest l p=true) : PathOK l p := by
 unfold pathTest at h
 obtain ⟨u,v,w⟩ := of_decide_eq_true h
 exact ⟨fun j hj => u ⟨j,hj⟩,fun j b hj hb => v ⟨j,hj⟩ ⟨b,hb⟩,
   fun j b hj hb => w ⟨j,by omega⟩ ⟨b,by omega⟩ hj hb⟩

def hitTest (r l t c d : Nat) (g : Row) (p : Nat → Nat) (e f : Edge) :=
 decide (0<l ∧ e.1<r ∧ f.1<r ∧ e.2<l ∧ f.2<l ∧
   t+p 0=c+(d+1)*l ∧
   wt c g e.1 e.2=r*l ∧ wt c g f.1 f.2=r*l-1 ∧
   (d≠1 ∨ (r*l≠l ∧ r*l-1≠l)))

theorem fromCertificate {k l : Nat} {e f : Edge} (r t c d : Nat)
 (A : List (List Nat)) (P : List Nat) (hk : r≤k)
 (hc : coreTest r l t c d (rd A)=true)
 (hp : pathTest l (seq P)=true)
 (hh : hitTest r l t c d (rd A) (seq P) e f=true) :
 Realizes k l e f := by
 unfold hitTest at hh
 obtain ⟨hl,ei,fi,ej,fj,b,h1,h2,hd⟩ := of_decide_eq_true hh
 have H := coreSound hc
 have pos : 0<r*l := Nat.mul_pos (by omega) hl
 let s := k-r
 have eq : k=r+s := by unfold s; omega
 rw [eq]
 refine ⟨_,lift H (pathSound hp) hl b s,?_,?_⟩
 · change wt c (join r _ _) e.1 e.2 = _
   rw [wtJoin,join,if_pos ei,wt_up H _ _ _ ei ej,h1,Nat.add_mul]
   unfold shifted; split <;> omega
 · change wt c (join r _ _) f.1 f.2 = _
   rw [wtJoin,join,if_pos fi,wt_up H _ _ _ fi fj,h2,Nat.add_mul]
   unfold shifted; split <;> omega
end Spider

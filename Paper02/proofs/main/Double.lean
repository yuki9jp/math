import Rank
namespace Spider
set_option maxHeartbeats 6000000
set_option maxRecDepth 4000
structure Duo (h : Nat) (w : Row) : Prop where
 start : w 0 0=h-1 ∧ w 1 0=h+1
 bound : ∀ i j, i<2 → j<2*h-1 → 1≤w i j ∧ w i j≤2*h-1
 inj : ∀ i j a b, i<2 → j<2*h-1 → a<2 → b<2*h-1 →
    (i+j)%2=(a+b)%2 → w i j=w a b → i=a ∧ j=b
 miss : ∀ i j, i<2 → j<2*h-2 → plus (w i) j ≠ 2*h-1
 ei : ∀ i j a b, i<2 → j<2*h-2 → a<2 → b<2*h-2 →
    plus (w i) j=plus (w a) b → i=a ∧ j=b

def base := rd [[2,1,1,3,3],[4,4,5,5,2]]
theorem baseOK : Duo 3 base := by
 have hh : (∀ i : Fin 2, ∀ j : Fin 5, 1≤base i j ∧ base i j≤5) ∧
  (∀ i : Fin 2, ∀ j : Fin 5, ∀ a : Fin 2, ∀ b : Fin 5,
    (i.val+j.val)%2=(a.val+b.val)%2 → base i j=base a b → i.val=a.val ∧ j.val=b.val) ∧
  (∀ i : Fin 2, ∀ j : Fin 4, plus (base i) j≠5) ∧
  (∀ i : Fin 2, ∀ j : Fin 4, ∀ a : Fin 2, ∀ b : Fin 4,
    plus (base i) j=plus (base a) b → i.val=a.val ∧ j.val=b.val) := by decide +kernel
 obtain ⟨u,v,y,z⟩ := hh
 exact ⟨by decide,fun i j hi hj => u ⟨i,hi⟩ ⟨j,hj⟩,
   fun i j a b hi hj ha hb => v ⟨i,hi⟩ ⟨j,hj⟩ ⟨a,ha⟩ ⟨b,hb⟩,
   fun i j hi hj => y ⟨i,hi⟩ ⟨j,hj⟩,
   fun i j a b hi hj ha hb => z ⟨i,hi⟩ ⟨j,hj⟩ ⟨a,ha⟩ ⟨b,hb⟩⟩

def dbl (r : Nat) (u v : SeqN) : Row := fun i j =>
 if j<5 then r+base i j else if i=0 then r+6+u (j-5) else 1+v (j-5)

theorem duos (h : Nat) (hh : 10≤h) : ∃ w, Duo h w := by
 let r:=h-3
 have R : h=r+3 := by unfold r; omega
 obtain ⟨u,U,u0,u1⟩ := evAll r 2 (by omega)
 obtain ⟨v,V,v0,v1⟩ := evAll r (r-2) (by omega)
 let w := dbl r u v
 have B (i j : Nat) (hi : i<2) (hj : j<2*h-1) :
  (j<5 ∧ w i j=r+base i j ∧ r<w i j ∧ w i j≤r+5) ∨
  (5≤j ∧ i=0 ∧ w i j=r+6+u (j-5) ∧ r+6≤w i j ∧ w i j≤2*h-1) ∨
  (5≤j ∧ i=1 ∧ w i j=1+v (j-5) ∧ 1≤w i j ∧ w i j≤r) := by
    by_cases e : j<5
    · have := baseOK.bound i j hi e; simp [w,dbl,e]; omega
    have a := U.bound (j-5) (by omega)
    have b := V.bound (j-5) (by omega)
    by_cases z : i=0 <;> simp [w,dbl,e,z] <;> omega
 have E (i j : Nat) (hi : i<2) (hj : j<2*h-2) :
  (j<4 ∧ plus (w i) j=2*r+plus (base i) j ∧ 2*r+2≤plus (w i) j ∧ plus (w i) j≤2*r+10 ∧ plus (w i) j≠2*h-1) ∨
  (j=4 ∧ i=0 ∧ plus (w i) j=2*r+11) ∨
  (j=4 ∧ i=1 ∧ plus (w i) j=2*r+1) ∨
  (5≤j ∧ i=0 ∧ plus (w i) j=2*r+12+plus u (j-5) ∧ 2*r+12≤plus (w i) j) ∨
  (5≤j ∧ i=1 ∧ plus (w i) j=2+plus v (j-5) ∧ plus (w i) j≤2*r) := by
    by_cases e : j<4
    · left
      have x:=baseOK.bound i j hi (by omega)
      have y:=baseOK.bound i (j+1) hi (by omega)
      have z:=baseOK.miss i j hi e
      simp only [w,dbl,plus,if_pos (show j<5 by omega),if_pos (show j+1<5 by omega)] at *
      omega
    by_cases f : j=4
    · subst j
      rcases (show i=0 ∨ i=1 by omega) with rfl|rfl
      · right; left
        change 4=4 ∧ 0=0 ∧ r+3+(r+6+u 0)=2*r+11
        omega
      · right; right; left
        change 4=4 ∧ 1=1 ∧ r+2+(1+v 0)=2*r+1
        omega
    have x:=V.eb (j-5) (by omega)
    rcases (show i=0 ∨ i=1 by omega) with rfl|rfl
    · right; right; right; left
      simp only [w,dbl,plus,if_neg (show ¬j<5 by omega),if_neg (show ¬j+1<5 by omega),
        show j+1-5=j-5+1 by omega,if_pos (show 0=0 by rfl)]
      simp
      omega
    · right; right; right; right
      simp [w,dbl,plus,show ¬j<5 by omega,show ¬j+1<5 by omega,show j+1-5=j-5+1 by omega] at *
      omega
 refine ⟨w,⟨?_,?_,?_,?_,?_⟩⟩
 · change r+2=h-1 ∧ r+4=h+1; omega
 · intro i j hi hj; have := B i j hi hj; omega
 · intro i j a b hi hj ha hb ep eq
   rcases B i j hi hj with X|X|X <;> rcases B a b ha hb with Y|Y|Y <;> try omega
   · exact baseOK.inj i j a b hi (by omega) ha (by omega) ep (by omega)
   · have := U.inj (j-5) (b-5) (by omega) (by omega) (by omega) (by omega); omega
   · have := V.inj (j-5) (b-5) (by omega) (by omega) (by omega) (by omega); omega
 · intro i j hi hj; have := E i j hi hj; omega
 · intro i j a b hi hj ha hb eq
   rcases E i j hi hj with X|X|X|X|X <;> rcases E a b ha hb with Y|Y|Y|Y|Y <;> try omega
   · exact baseOK.ei i j a b hi (by omega) ha (by omega) (by omega)
   · have := U.ei (j-5) (b-5) (by omega) (by omega) (by omega); omega
   · have := V.ei (j-5) (b-5) (by omega) (by omega) (by omega); omega
end Spider

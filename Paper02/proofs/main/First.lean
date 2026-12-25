import Alpha
namespace Spider
set_option maxHeartbeats 6000000
def First (n x : Nat) := ∃ p, PathOK n p ∧ p 0=x

theorem walecki (h : Nat) : Rank (2*h+1) (fun i => i/2) := by
 constructor
 · intros; omega
 · intros; omega
 · intro i hi; simp only [plus]; omega
 · intro i j hi hj e; simp only [plus] at e; omega

theorem apart {h x : Nat} (hz : 2*x<h) :
 ∃ w, Rank (2*h+1) w ∧ w 0=x ∧ w (2*h)=h-x := by
 let r := h-x
 obtain ⟨v,V,v0,v1⟩ := evAll r x (by unfold r; omega)
 have Q := revRank (walecki x)
 have H := snocRank (by omega) (by omega) Q V (by simp; omega)
 rw [show 2*x+1+2*r=2*h+1 by unfold r; omega] at H
 refine ⟨_,H,?_,?_⟩
 · simp
 · simp only [if_neg (show ¬2*h<2*x+1 by omega),show 2*h-(2*x+1)=2*r-1 by unfold r; omega,v1]
   unfold r; omega

theorem glue {r m x : Nat} (hx : x<r) (hr : x<m) (ht : First m x) :
 First (2*r+m) x := by
 obtain ⟨u,U,u0,u1⟩ := evAll r x hx
 obtain ⟨v,V,v0⟩ := ht
 let z : SeqN := fun i => if i<2*r then (if i%2=0 then u i else 2*r+m-1-u i) else r+v (i-2*r)
 have B (i : Nat) (hi : i<2*r) := U.bound i hi
 have D (i : Nat) (hi : i+1<2*r+m) :
   diff (z i) (z (i+1)) =
   if i+1<2*r then 2*r+m-1-plus u i else if i+1=2*r then m
   else diff (v (i-2*r)) (v (i-2*r+1)) := by
   by_cases a : i+1<2*r
   · have := U.eb i a
     simp only [z,diff,plus,if_pos a,if_pos (show i<2*r by omega)] at *
     split <;> split <;> omega
   by_cases b : i+1=2*r
   · simp only [if_neg a,if_pos b,z,if_pos (show i<2*r by omega),diff,
       if_neg (show ¬i%2=0 by omega),show i+1-2*r=0 by omega,v0]
     rw [show u i=r-1-x by rw [← u1]; congr 1; omega]
     omega
   · simp only [z,if_neg a,if_neg b,if_neg (show ¬i<2*r by omega),diff,
       show i+1-2*r=i-2*r+1 by omega]; omega
 have tail (i : Nat) (hi : i+1<2*r+m) (h : 2*r≤i) :
   diff (v (i-2*r)) (v (i-2*r+1)) < m := by
   have := V.lt (i-2*r) (by omega)
   have w := V.lt (i-2*r+1) (by omega)
   unfold diff; omega
 refine ⟨z,⟨?_,?_,?_⟩,by simp [z,u0,show 0<2*r by omega]⟩
 · intro i hi
   unfold z; split
   · have := B i (by omega); split <;> omega
   · have := V.lt (i-2*r) (by omega); omega
 · intro i j hi hj e
   have A : i<2*r → 2*u i+i%2<2*r := B i
   have C := B j
   have Z : (i-2*r)<m := by omega
   have W := V.lt _ Z
   have T := V.lt (j-2*r) (by omega)
   unfold z at e
   by_cases a : i<2*r <;> by_cases b : j<2*r
   · rw [if_pos a,if_pos b] at e
     specialize A a; specialize C b
     apply U.inj i j a b <;> split at e <;> split at e <;> omega
   · rw [if_pos a,if_neg b] at e; specialize A a; split at e <;> omega
   · rw [if_neg a,if_pos b] at e; specialize C b; split at e <;> omega
   · rw [if_neg a,if_neg b] at e; have := V.inj _ _ Z (by omega) (Nat.add_left_cancel e); omega
 · intro i j hi hj e
   rw [D i hi,D j hj] at e
   have a := tail i hi
   have b := tail j hj
   have c : i+1<2*r → plus u i+1<2*r := U.eb i
   have d : j+1<2*r → plus u j+1<2*r := U.eb j
   repeat' first | split at e | done
   all_goals first | omega | exact U.ei i j (by omega) (by omega) (by omega) | (have := V.dinj (i-2*r) (j-2*r) (by omega) (by omega) e; omega)

theorem firstAll (n x : Nat) (hx : x<n) : First n x := by
 induction n using Nat.strongRecOn generalizing x with
 | ind n ih =>
   have aux : ∀ z, 2*z<n → First n z := by
     intro z hz
     let h := n/2
     rcases (show n=2*h ∨ n=2*h+1 by unfold h; omega) with e|e
     · obtain ⟨u,U,hu,_⟩ := evAll h z (by omega)
       rw [e]; exact ⟨_,(conv U 0).1.toPathOK,by simp [lab,hu]⟩
     · by_cases eq : 2*z=h
       · by_cases ez : z=0
         · rw [ez,show n=1 by omega]
           exact ⟨_,pathSound (p:=seq [0]) (by decide),rfl⟩
         by_cases ez1 : z=1
         · rw [ez1,show n=5 by omega]
           exact ⟨_,pathSound (p:=seq [1,2,4,0,3]) (by decide),rfl⟩
         have ht := ih (2*z-1) (by omega) z (by omega)
         rw [show n=2*(z+1)+(2*z-1) by omega]
         exact glue (by omega) (by omega) ht
       by_cases low : 2*z<h
       · obtain ⟨u,U,hu,_⟩ := apart low
         rw [e]; exact ⟨_,(conv U 0).1.toPathOK,by simp [lab,hu]⟩
       · obtain ⟨u,U,_,hu⟩ := apart (h:=h) (x:=h-z) (by omega)
         rw [e]; exact ⟨_,(conv (revRank U) 0).1.toPathOK,by simp [lab,hu]; omega⟩
   by_cases low : 2*x<n
   · exact aux x low
   obtain ⟨u,U,h⟩ := aux (n-1-x) (by omega)
   refine ⟨fun i => n-1-u i,⟨?_,?_,?_⟩,by dsimp; omega⟩
   · intros; omega
   · intro i j hi hj e
     have a := U.lt i hi; have b := U.lt j hj
     exact U.inj i j hi hj (by omega)
   · intro i j hi hj e
     have a := U.lt i (by omega); have b := U.lt j (by omega)
     have c := U.lt _ hi; have d := U.lt _ hj
     apply U.dinj i j hi hj; unfold diff at *; omega
#print axioms firstAll
end Spider

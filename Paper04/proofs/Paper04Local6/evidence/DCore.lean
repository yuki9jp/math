import DPeel
namespace DeficitTwoFull
set_option maxRecDepth 16000
set_option maxHeartbeats 60000000
def core (i j : Bool) (a b c d e f : Int) :=
  let R := reg 0 i j
  let C := reg 0 (!j) (!i)
  let S := dropAt R a (b+4)
  let T := dropAt C (a+4) b
  admissible R C 4 a b ∧ admissible S T 2 c d ∧
    admissible (dropAt S c (d+2)) (dropAt T (c+2) d) 2 e f

theorem endCase (i j : Bool) (es : List Ed) :
    rest 0 i j es ↔ ∃ a b c d e f, core i j a b c d e f ∧
      es=pair 4 a b (pair 2 c d (pair 2 e f [])) := by
  unfold rest
  simp only [remD,real]
  constructor
  · rintro ⟨a,b,t,A,rfl,c,d,u,B,rfl,e,f,v,H,rfl,rfl⟩
    exact ⟨a,b,c,d,e,f,⟨A,B,H⟩,rfl⟩
  · rintro ⟨a,b,c,d,e,f,⟨A,B,H⟩,rfl⟩
    exact ⟨a,b,_,A,rfl,c,d,_,B,rfl,e,f,[],H,rfl,rfl⟩


end DeficitTwoFull

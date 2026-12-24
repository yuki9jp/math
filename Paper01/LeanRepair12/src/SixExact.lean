import SixUpper
import SixBounds
namespace SixStd
set_option maxHeartbeats 80000000
set_option maxRecDepth 16000

-- Four different integers in an interval of width at most three fill it.
private theorem four {a M x y z t : Nat}
    (hx : a ≤ x ∧ x+2*a ≤ M) (hy : a ≤ y ∧ y+2*a ≤ M)
    (hz : a ≤ z ∧ z+2*a ≤ M) (ht : a ≤ t ∧ t+2*a ≤ M)
    (xy : x ≠ y) (xz : x ≠ z) (xt : x ≠ t)
    (yz : y ≠ z) (yt : y ≠ t) (zt : z ≠ t)
    (small : M < 3*a+4) (d : Nat) (hd : d ≤ 2) :
    x+2*a+d = M ∨ y+2*a+d = M ∨ z+2*a+d = M ∨ t+2*a+d = M := by
  have cover : M = 3*a+3 := by omega
  have casesD : d=0 ∨ d=1 ∨ d=2 := by omega
  rcases casesD with rfl | rfl | rfl <;> omega

theorem sixMin {a M : Nat} {p v : Nat → Nat}
    (H : Extension a M p) (C : Chain a M 4 p v) : 3*a+4 ≤ M := by
  by_cases small : M < 3*a+4
  · have box (i : Nat) (hi : i < 4) :
        a ≤ inner p v i ∧ inner p v i + 2*a ≤ M :=
      ⟨(innerBox H C i hi).1,(innerBox H C i hi).2.1⟩
    have ne (i j : Nat) (h : i < j) (hj : j < 4) :
        inner p v i ≠ inner p v j := by
      intro e
      have eq := H.inj _ _ (C.mem (i+2) (by omega)) (C.mem (j+2) (by omega)) e
      have ij := C.inj _ _ (by omega) (by omega) eq
      omega
    have hit (d : Nat) (hd : d ≤ 2) :
        ∃ i, i < 4 ∧ inner p v i + 2*a + d = M := by
      have q := four (box 0 (by decide)) (box 1 (by decide))
        (box 2 (by decide)) (box 3 (by decide))
        (ne 0 1 (by decide) (by decide)) (ne 0 2 (by decide) (by decide))
        (ne 0 3 (by decide) (by decide)) (ne 1 2 (by decide) (by decide))
        (ne 1 3 (by decide) (by decide)) (ne 2 3 (by decide) (by decide))
        small d hd
      rcases q with e | e | e | e
      · exact ⟨0,by decide,e⟩
      · exact ⟨1,by decide,e⟩
      · exact ⟨2,by decide,e⟩
      · exact ⟨3,by decide,e⟩
    obtain ⟨i,hi,ei⟩ := hit 0 (by decide)
    obtain ⟨j,hj,ej⟩ := hit 1 (by decide)
    obtain ⟨k,hk,ek⟩ := hit 2 (by decide)
    exact False.elim (missingTop H C i j k hi hj hk ei ej ek)
  · omega

theorem exactSix (m : Nat) (hm : 1 ≤ m) :
    CanGrow m (2*m+7) 6 ∧ ∀ r, CanGrow m r 6 → 2*m+7 ≤ r := by
  constructor
  · unfold CanGrow
    rw [show m+(2*m+7)=3*(m+1)+4 by omega]
    exact ⟨sixP (m+1),sixV (m+1),sixExtension _ (by omega),
      sixReach _ (by omega),by decide,sixChain _ (by omega)⟩
  · intro r hr
    obtain ⟨p,v,H,_,_,C⟩ := hr
    have bound := sixMin H C
    omega

#check sixMin
#print axioms sixMin
#check exactSix
#print axioms exactSix
end SixStd

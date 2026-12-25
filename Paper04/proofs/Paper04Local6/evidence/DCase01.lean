import DCase00
namespace DeficitTwoFull
set_option maxRecDepth 16000
set_option maxHeartbeats 60000000
theorem choices01 (es : List Ed) (H : rest 0 false true es) :
    es=pair 4 1 3 (pair 2 2 1 (pair 2 5 2 [])) ∨
    es=pair 4 1 3 (pair 2 2 2 (pair 2 5 1 [])) ∨
    es=pair 4 1 3 (pair 2 5 1 (pair 2 2 2 [])) ∨
    es=pair 4 1 3 (pair 2 5 2 (pair 2 2 1 [])) ∨
    es=pair 4 3 1 (pair 2 1 2 (pair 2 2 5 [])) ∨
    es=pair 4 3 1 (pair 2 1 5 (pair 2 2 2 [])) ∨
    es=pair 4 3 1 (pair 2 2 2 (pair 2 1 5 [])) ∨
    es=pair 4 3 1 (pair 2 2 5 (pair 2 1 2 [])) := by
  obtain ⟨a,b,c,d,e,f,K,rfl⟩ := (endCase _ _ _).mp H
  have ha : a = 1 ∨ a = 3 := by
    have p0 := K.1.1
    have p1 := K.1.2.1
    clear K
    simp [reg, dropAt] at p0 p1 <;> omega
  rcases ha with rfl | rfl
  · have hb : b = 1 ∨ b = 3 := by
      have p0 := K.1.2.2.1
      have p1 := K.1.2.2.2.1
      have p2 := K.1.2.2.2.2.1
      have p3 := K.1.2.2.2.2.2
      clear K
      simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
    rcases hb with rfl | rfl
    · have hc : c = 2 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl
      · have hd : d = 2 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim
    · have hc : c = 2 ∨ c = 5 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 1 ∨ d = 2 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 5 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 2 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inl rfl
        · have he : e = 5 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 1 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inl rfl)
      · have hd : d = 1 ∨ d = 2 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 2 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 2 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inl rfl))
        · have he : e = 2 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 1 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
  · have hb : b = 1 ∨ b = 3 := by
      have p0 := K.1.2.2.1
      have p1 := K.1.2.2.2.1
      have p2 := K.1.2.2.2.2.1
      have p3 := K.1.2.2.2.2.2
      clear K
      simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
    rcases hb with rfl | rfl
    · have hc : c = 1 ∨ c = 2 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 2 ∨ d = 5 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 2 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 5 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
        · have he : e = 2 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 2 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))
      · have hd : d = 2 ∨ d = 5 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 1 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 5 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))
        · have he : e = 1 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 2 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (rfl)))))))
    · have hc : c = 2 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl
      · have hd : d = 2 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl
        · have he : False := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          exact he.elim


end DeficitTwoFull

import DCase01
namespace DeficitTwoFull
set_option maxRecDepth 16000
set_option maxHeartbeats 60000000
theorem choices10 (es : List Ed) (H : rest 0 true false es) :
    es=pair 4 0 2 (pair 2 3 0 (pair 2 4 3 [])) ∨
    es=pair 4 0 2 (pair 2 3 3 (pair 2 4 0 [])) ∨
    es=pair 4 0 2 (pair 2 4 0 (pair 2 3 3 [])) ∨
    es=pair 4 0 2 (pair 2 4 3 (pair 2 3 0 [])) ∨
    es=pair 4 2 0 (pair 2 0 3 (pair 2 3 4 [])) ∨
    es=pair 4 2 0 (pair 2 0 4 (pair 2 3 3 [])) ∨
    es=pair 4 2 0 (pair 2 3 3 (pair 2 0 4 [])) ∨
    es=pair 4 2 0 (pair 2 3 4 (pair 2 0 3 [])) := by
  obtain ⟨a,b,c,d,e,f,K,rfl⟩ := (endCase _ _ _).mp H
  have ha : a = 0 ∨ a = 2 := by
    have p0 := K.1.1
    have p1 := K.1.2.1
    clear K
    simp [reg, dropAt] at p0 p1 <;> omega
  rcases ha with rfl | rfl
  · have hb : b = 0 ∨ b = 2 := by
      have p0 := K.1.2.2.1
      have p1 := K.1.2.2.2.1
      have p2 := K.1.2.2.2.2.1
      have p3 := K.1.2.2.2.2.2
      clear K
      simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
    rcases hb with rfl | rfl
    · have hc : c = 3 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl
      · have hd : d = 3 := by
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
    · have hc : c = 3 ∨ c = 4 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 0 ∨ d = 3 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 4 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 3 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inl rfl
        · have he : e = 4 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 0 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inl rfl)
      · have hd : d = 0 ∨ d = 3 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 3 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 3 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inl rfl))
        · have he : e = 3 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 0 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
  · have hb : b = 0 ∨ b = 2 := by
      have p0 := K.1.2.2.1
      have p1 := K.1.2.2.2.1
      have p2 := K.1.2.2.2.2.1
      have p3 := K.1.2.2.2.2.2
      clear K
      simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
    rcases hb with rfl | rfl
    · have hc : c = 0 ∨ c = 3 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 3 ∨ d = 4 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 3 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 4 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
        · have he : e = 3 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 3 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))
      · have hd : d = 3 ∨ d = 4 := by
          have p0 := K.2.1.2.2.1
          have p1 := K.2.1.2.2.2.1
          have p2 := K.2.1.2.2.2.2.1
          have p3 := K.2.1.2.2.2.2.2
          clear K
          simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
        rcases hd with rfl | rfl
        · have he : e = 0 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 4 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))))
        · have he : e = 0 := by
            have p0 := K.2.2.1
            have p1 := K.2.2.2.1
            clear K
            simp [reg, dropAt] at p0 p1 <;> omega
          rcases he with rfl
          · have hf : f = 3 := by
              have p0 := K.2.2.2.2.1
              have p1 := K.2.2.2.2.2.1
              have p2 := K.2.2.2.2.2.2.1
              have p3 := K.2.2.2.2.2.2.2
              clear K
              simp [reg, dropAt] at p0 p1 p2 p3 <;> omega
            rcases hf with rfl
            · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (rfl)))))))
    · have hc : c = 3 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl
      · have hd : d = 3 := by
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

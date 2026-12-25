import DCore
namespace DeficitTwoFull
set_option maxRecDepth 16000
set_option maxHeartbeats 60000000
theorem choices00 (es : List Ed) (H : rest 0 false false es) :
    False := by
  obtain ⟨a,b,c,d,e,f,K,rfl⟩ := (endCase _ _ _).mp H
  have ha : a = 1 ∨ a = 3 := by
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
    · have hc : c = 2 ∨ c = 5 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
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
      · have hd : d = 4 := by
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
      · have hd : d = 0 := by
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
  · have hb : b = 0 ∨ b = 2 := by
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
      · have hd : d = 4 := by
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
    · have hc : c = 1 ∨ c = 2 := by
        have p0 := K.2.1.1
        have p1 := K.2.1.2.1
        clear K
        simp [reg, dropAt] at p0 p1 <;> omega
      rcases hc with rfl | rfl
      · have hd : d = 0 := by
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

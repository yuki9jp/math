import DBase
namespace DeficitTwoFull
set_option maxRecDepth 16000
set_option maxHeartbeats 60000000
theorem bound (k : Nat) (i j : Bool) (es : List Ed) (H : rest k i j es)
    (z : Ed) (hz : z ∈ es) : -(2*(k:Int)+5) ≤ z.2-z.1 ∧ z.2-z.1 ≤ 2*(k:Int)+5 := by
  induction k generalizing i j es with
  | zero =>
    obtain ⟨a,b,c,d,e,f,_,rfl⟩ := (endCase _ _ _).mp H
    simp only [pair,List.mem_cons,List.not_mem_nil,or_false] at hz
    rcases hz with rfl|rfl|rfl|rfl|rfl|rfl <;> simp <;> omega
  | succ k ih =>
    obtain ⟨t,rfl,T⟩ := (peel _ _ _ _).mp H
    simp only [pair,List.mem_cons] at hz
    rcases hz with rfl|rfl|h
    · simp <;> omega
    · simp <;> omega
    · have := ih _ _ _ T h; omega

theorem separateStep (d a b : Int) (hd : 0<d) (ne : a≠b)
    (e f : List Ed) (z : Ed)
    (A : z ∈ e → -d<z.2-z.1 ∧ z.2-z.1<d)
    (B : z ∈ f → -d<z.2-z.1 ∧ z.2-z.1<d)
    (H : z ∈ e → z ∈ f → False)
    (he : z ∈ pair d a a e) (hf : z ∈ pair d b b f) : False := by
  simp only [pair,List.mem_cons] at he hf
  rcases he with rfl|rfl|u
  · rcases hf with h|h|h
    · exact ne (congrArg Prod.fst h)
    · have hx := congrArg Prod.fst h
      have hy := congrArg Prod.snd h
      change a = b+d at hx
      change a+d = b at hy
      omega
    · have := B h; simp at this <;> omega
  · rcases hf with h|h|h
    · have hx := congrArg Prod.fst h
      have hy := congrArg Prod.snd h
      change a+d = b at hx
      change a = b+d at hy
      omega
    · exact ne (congrArg Prod.snd h)
    · have := B h; simp at this <;> omega
  · have h := A u
    rcases hf with rfl|rfl|v
    · simp at h <;> omega
    · simp at h <;> omega
    · exact H u v

theorem separated (k : Nat) (e f : List Ed) (A : rest k false true e)
    (B : rest k true false f) (z : Ed) (he : z ∈ e) (hf : z ∈ f) : False := by
  induction k generalizing e f with
  | zero => exact baseSeparate e f A B z he hf
  | succ k ih =>
    obtain ⟨t,rfl,T⟩ := (peel _ _ _ _).mp A
    obtain ⟨u,rfl,U⟩ := (peel _ _ _ _).mp B
    refine separateStep (2*(k:Int)+7) (later k false) (later k true) (by omega)
      (by simp [later] <;> omega) t u z ?_ ?_ ?_ he hf
    · intro h; have := bound _ _ _ _ T z h; omega
    · intro h; have := bound _ _ _ _ U z h; omega
    · exact fun ht hu => ih u t U T hu ht


end DeficitTwoFull

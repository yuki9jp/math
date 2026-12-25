import InsertionTests

namespace SlotState
structure Packet where
  x : ℕ
  lo : ℕ
  hi : ℕ

structure Bounds where
  a : ℕ
  b : ℕ
  c : ℕ
  d : ℕ

def Hit (p : Packet) (z : ℕ) := p.lo ≤ z ∧ z ≤ p.hi
def Accept (L : List Packet) (p : Packet) :=
  ∀ b ∈ L, Hit p b.x ∧ ¬Hit b p.x

def Summary (L : List Packet) (s : Bounds) : Prop :=
  (∀ u v : ℕ, (∀ b ∈ L, u ≤ b.x ∧ b.x ≤ v) ↔ u ≤ s.a ∧ s.b ≤ v) ∧
  (∀ x, (∃ b ∈ L, Hit b x) ↔ s.c ≤ x ∧ x ≤ s.d) ∧
  s.c ≤ s.a ∧ s.a ≤ s.b ∧ s.b ≤ s.d

theorem initial (p : Packet) (h : Hit p p.x) :
    Summary [p] ⟨p.x,p.x,p.lo,p.hi⟩ := by
  simp [Summary, Hit, h.1, h.2]

variable {L : List Packet} {s : Bounds} {p : Packet}
theorem transition (h : Summary L s) :
    Accept L p ↔ p.lo ≤ s.a ∧ s.b ≤ p.hi ∧ (p.x < s.c ∨ s.d < p.x) := by
  constructor
  · intro ok
    obtain ⟨a,b⟩ := (h.1 p.lo p.hi).mp (fun z hz => (ok z hz).1)
    have n : ¬(s.c ≤ p.x ∧ p.x ≤ s.d) := by
      intro e
      obtain ⟨z,hz,hx⟩ := (h.2.1 _).mpr e
      exact (ok z hz).2 hx
    exact ⟨a,b,by omega⟩
  · rintro ⟨a,b,n⟩ z hz
    refine ⟨(h.1 p.lo p.hi).mpr ⟨a,b⟩ z hz, ?_⟩
    intro e
    have := (h.2.1 p.x).mp ⟨z,hz,e⟩
    omega

def update (s : Bounds) (p : Packet) : Bounds :=
  ⟨min s.a p.x, max s.b p.x, min s.c p.lo, max s.d p.hi⟩

theorem preserve (h : Summary L s) (ok : Accept L p) (hp : Hit p p.x) :
    Summary (p::L) (update s p) := by
  obtain ⟨l,r,_⟩ := (transition h).mp ok
  obtain ⟨a,b,c⟩ := h.2.2
  unfold Hit at hp
  unfold Summary update
  try dsimp only
  refine ⟨?_,?_,by omega⟩
  · intro u v
    rw [List.forall_mem_cons, h.1 u v]
    omega
  · intro x
    have e : (∃ z ∈ p::L, Hit z x) ↔ Hit p x ∨ (∃ z ∈ L, Hit z x) := by
      simp
    rw [e, h.2.1 x]
    unfold Hit
    omega

def crosses (f : ℕ → ℕ) (w k : ℕ) := f w ≤ k ∧ k < f w + w

theorem nested (q : ℕ) (f : ℕ → ℕ) :
    (∀ w v k, 1 ≤ w → w ≤ v → v ≤ q → crosses f w k → crosses f v k) ↔
    (∀ w v, 1 ≤ w → w ≤ v → v ≤ q → f v ≤ f w ∧ f w + w ≤ f v + v) := by
  unfold crosses
  constructor
  · intro h w v a b c
    have := h w v (f w) a b c (by omega)
    have last := h w v (f w+w-1) a b c (by omega)
    omega
  · intro h w v k a b c d
    have := h w v a b c
    omega

#check initial
#print axioms initial
#check transition
#print axioms transition
#check preserve
#print axioms preserve
#check nested
#print axioms nested
end SlotState

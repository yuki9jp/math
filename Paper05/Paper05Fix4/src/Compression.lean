import SlotState
namespace SlotState

-- The point of a genuine packet is an endpoint of its interval.
def Endpoint (p : Packet) : Prop := p.x = p.lo ∨ p.x = p.hi
def Tight (s : Bounds) : Prop := s.c = s.a ∨ s.d = s.b

theorem initialTight (p : Packet) (hp : Endpoint p) :
    Tight ⟨p.x,p.x,p.lo,p.hi⟩ := by
  change p.lo = p.x ∨ p.hi = p.x
  unfold Endpoint at hp
  omega

theorem updateTight {L : List Packet} {s : Bounds} {p : Packet}
    (h : Summary L s) (ok : Accept L p) (hp : Endpoint p) :
    Tight (update s p) := by
  obtain ⟨l,r,out⟩ := (transition h).mp ok
  obtain ⟨ca,ab,bd⟩ := h.2.2
  unfold Endpoint at hp
  change min s.c p.lo = min s.a p.x ∨ max s.d p.hi = max s.b p.x
  omega

structure Code where
  left : Bool
  a : Nat
  b : Nat
  other : Nat

def pack (s : Bounds) : Code :=
  if s.c = s.a then ⟨true,s.a,s.b,s.d⟩ else ⟨false,s.a,s.b,s.c⟩

def unpack (z : Code) : Bounds :=
  if z.left then ⟨z.a,z.b,z.a,z.other⟩ else ⟨z.a,z.b,z.other,z.b⟩

theorem recover (s : Bounds) (h : Tight s) : unpack (pack s) = s := by
  rcases s with ⟨a,b,c,d⟩
  change c = a ∨ d = b at h
  by_cases e : c = a
  · subst c
    simp [pack,unpack]
  · have f : d = b := h.resolve_left e
    subst d
    simp [pack,unpack,e]

theorem packedTransition {L : List Packet} {s : Bounds} (p : Packet)
    (h : Summary L s) (t : Tight s) :
    Accept L p ↔
      p.lo ≤ (unpack (pack s)).a ∧ (unpack (pack s)).b ≤ p.hi ∧
      (p.x < (unpack (pack s)).c ∨ (unpack (pack s)).d < p.x) := by
  rw [recover s t]
  exact transition h

#check initialTight
#print axioms initialTight
#check updateTight
#print axioms updateTight
#check recover
#print axioms recover
#check packedTransition
#print axioms packedTransition
end SlotState

import SixModel

namespace SixStd
set_option maxHeartbeats 8000000
-- Vertices are their labels 0,...,n. E u v is the arc from child to parent.
abbrev Arcs := Nat → Nat → Prop

inductive Linked (E : Arcs) : Nat → Prop where
  | root : Linked E 0
  | step {u v} : E u v → Linked E v → Linked E u

-- Rooted arborescence: every vertex has a finite route to 0;
-- a vertex has at most one outgoing arc and 0 has none.
structure Tree (n : Nat) (E : Arcs) : Prop where
  ends : ∀ {u v}, E u v → 1 ≤ u ∧ u ≤ n ∧ v ≤ n
  unique : ∀ {u v w}, E u v → E u w → v = w
  connected : ∀ u, u ≤ n → Linked E u
  positive : ∀ {u v}, E u v → 1 ≤ gap u v
  distinct : ∀ {u v x y}, E u v → E x y → gap u v = gap x y → u = x
  full : ∀ d, 1 ≤ d → d ≤ n → ∃ u v, E u v ∧ gap u v = d

def Adj (E : Arcs) (u v : Nat) := E u v ∨ E v u

structure Route (m M l : Nat) (E : Arcs) (v : Nat → Nat) : Prop where
  mem : ∀ i, i ≤ l+1 → m+1 ≤ v i ∧ v i ≤ M
  inj : ∀ i j, i ≤ l+1 → j ≤ l+1 → v i = v j → i = j
  root : Adj E (v 0) 0
  step : ∀ i, i ≤ l → Adj E (v (i+1)) (v i)

def TreeGrow (G : Arcs) (m r k : Nat) : Prop :=
  ∃ E v, Tree (m+r) E ∧ (∀ u y, G u y → E u y) ∧
    2 ≤ k ∧ Route m (m+r) (k-2) E v

variable {m M l : Nat} {G E : Arcs} {p v : Nat → Nat}

theorem childArc (T : Tree M E) {u : Nat} (lo : 1 ≤ u) (hi : u ≤ M) :
    ∃ y, E u y := by
  have f : ∀ x, Linked E x → 1 ≤ x → ∃ y, E x y := by
    intro x h hx
    cases h with
    | root => omega
    | step e _ => exact ⟨_,e⟩
  exact f u (T.connected u hi) lo

-- A simple undirected path from the root must follow reversed arcs.
theorem outward (T : Tree M E) (R : Route m M l E v) :
    E (v 0) 0 ∧ ∀ i, i ≤ l → E (v (i+1)) (v i) := by
  have root : E (v 0) 0 := by
    rcases R.root with h | h
    · exact h
    · have := T.ends h
      omega
  refine ⟨root, ?_⟩
  intro i
  induction i with
  | zero =>
    intro h
    rcases R.step 0 h with e | e
    · exact e
    · have eq := T.unique e root
      have b := R.mem (0+1) (by omega)
      omega
  | succ i ih =>
    intro h
    rcases R.step (i+1) h with e | e
    · exact e
    · have eq := T.unique e (ih (by omega))
      have := R.inj (i+1+1) i (by omega) (by omega) eq
      omega

def attach (G : Arcs) (m M : Nat) (p : Nat → Nat) : Arcs :=
  fun u y => G u y ∨ ((m+1 ≤ u ∧ u ≤ M) ∧ p u = y)

theorem assemble (T : Tree m G) (le : m ≤ M) (H : Extension (m+1) M p)
    (R : Reach (m+1) p) : Tree M (attach G m M p) := by
  have old (u : Nat) (h : u ≤ m) : Linked (attach G m M p) u := by
    have e := T.connected u h
    clear h
    induction e with
    | root => exact .root
    | step edge _ ih => exact .step (Or.inl edge) ih
  have bound {u y} (e : G u y) : gap u y ≤ m := by
    have := T.ends e
    unfold gap
    omega
  constructor
  · intro u y e
    rcases e with e | ⟨hu,rfl⟩
    · have := T.ends e
      omega
    · exact ⟨by omega,hu.2,H.parent u hu⟩
  · intro u y z e f
    rcases e with e | ⟨hu,ey⟩ <;> rcases f with f | ⟨hv,ez⟩
    · exact T.unique e f
    · have := T.ends e
      omega
    · have := T.ends f
      omega
    · exact ey.symm.trans ez
  · intro u hi
    by_cases b : u ≤ m
    · exact old u b
    obtain ⟨i,hit⟩ := R u (by omega)
    clear b
    induction i generalizing u with
    | zero =>
      change u < m+1 at hit
      exact old u (by omega)
    | succ i ih =>
      by_cases b : u ≤ m
      · exact old u b
      have hu : m+1 ≤ u ∧ u ≤ M := ⟨by omega,hi⟩
      have next : Linked (attach G m M p) (p u) := by
        apply ih (u := p u)
        all_goals first | exact H.parent u hu | exact hit
      exact .step (Or.inr ⟨hu,rfl⟩) next
  · intro u y e
    rcases e with e | ⟨hu,rfl⟩
    · exact T.positive e
    · exact Nat.le_trans (by omega : 1 ≤ m+1) (H.maps u hu).1
  · intro u y x z e f eq
    rcases e with e | ⟨hu,rfl⟩ <;> rcases f with f | ⟨hx,rfl⟩
    · exact T.distinct e f eq
    · have A := bound e
      have B : m+1 ≤ gap x (p x) := (H.maps x hx).1
      omega
    · have A := bound f
      have B : m+1 ≤ gap u (p u) := (H.maps u hu).1
      omega
    · exact H.inj u x hu hx eq
  · intro d lo hi
    by_cases b : d ≤ m
    · obtain ⟨u,y,e,h⟩ := T.full d lo b
      exact ⟨u,y,Or.inl e,h⟩
    · obtain ⟨u,hu,h⟩ := H.surj d ⟨by omega,hi⟩
      exact ⟨u,p u,Or.inr ⟨hu,rfl⟩,h⟩

theorem extractParent (hm : 1 ≤ m) (T : Tree m G) (A : Tree M E)
    (keep : ∀ u y, G u y → E u y) :
    ∃ p, Extension (m+1) M p ∧ Reach (m+1) p ∧
      ∀ u y, m+1 ≤ u → E u y → p u = y := by
  classical
  have ex : ∀ u, ∃ y, (1 ≤ u → u ≤ M → E u y) ∧ (M < u → y=0) := by
    intro u
    by_cases h : 1 ≤ u ∧ u ≤ M
    · obtain ⟨y,e⟩ := childArc A h.1 h.2
      exact ⟨y,fun _ _ => e,by omega⟩
    · exact ⟨0,by intro a b; omega,fun _ => rfl⟩
  let p := fun u => Classical.choose (ex u)
  have spec (u) : (1 ≤ u → u ≤ M → E u (p u)) ∧ (M < u → p u=0) :=
    Classical.choose_spec (ex u)
  have arc (u) (h : m+1 ≤ u ∧ u ≤ M) := (spec u).1 (by omega) h.2
  have eq (u y) (e : E u y) : p u = y :=
    A.unique ((spec u).1 (A.ends e).1 (A.ends e).2.1) e
  refine ⟨p,?_,?_,fun u y _ e => eq u y e⟩
  · constructor
    · omega
    · intro u hu
      exact (A.ends (arc u hu)).2.2
    · intro u hu
      have e := arc u hu
      have z := A.ends e
      have pos := A.positive e
      change m+1 ≤ gap u (p u) ∧ gap u (p u) ≤ M
      constructor
      · by_cases b : gap u (p u) ≤ m
        · obtain ⟨x,y,f,d⟩ := T.full _ pos b
          have same := A.distinct (keep x y f) e d
          have := T.ends f
          omega
        · omega
      · unfold gap
        omega
    · intro u x hu hx h
      exact A.distinct (arc u hu) (arc x hx) h
    · intro d hd
      obtain ⟨u,y,e,h⟩ := A.full d (by omega) hd.2
      have b := A.ends e
      have lo : m+1 ≤ u := by
        by_cases small : u ≤ m
        · obtain ⟨z,f⟩ := childArc T b.1 small
          have same := A.unique e (keep u z f)
          have := T.ends f
          unfold gap at h
          omega
        · omega
      exact ⟨u,⟨lo,b.2.1⟩,by unfold wt; rw [eq u y e,h]⟩
  · have reaches (u) (h : Linked E u) : ∃ i, walk p u i < m+1 := by
      induction h with
      | root => exact ⟨0,by change 0 < m+1; omega⟩
      | @step u y e _ ih =>
        obtain ⟨i,b⟩ := ih
        exact ⟨i+1,by change walk p (p u) i < m+1; rw [eq u y e]; exact b⟩
    intro u _
    by_cases b : u ≤ M
    · exact reaches u (A.connected u b)
    · refine ⟨1,?_⟩
      change p u < m+1
      have := (spec u).2 (by omega)
      omega

theorem treeIff (hm : 1 ≤ m) (T : Tree m G) (r k : Nat) :
    TreeGrow G m r k ↔ CanGrow m r k := by
  constructor
  · rintro ⟨E,v,A,keep,hk,R⟩
    obtain ⟨p,H,B,eq⟩ := extractParent hm T A keep
    obtain ⟨root,step⟩ := outward A R
    exact ⟨p,v,H,B,hk,R.mem,R.inj,eq _ _ (R.mem 0 (by omega)).1 root,
      fun i hi => eq _ _ (R.mem (i+1) (by omega)).1 (step i hi)⟩
  · rintro ⟨p,v,H,B,hk,C⟩
    exact ⟨attach G m (m+r) p,v,assemble T (by omega) H B,fun _ _ e => Or.inl e,
      hk,C.mem,C.inj,Or.inl (Or.inr ⟨C.mem 0 (by omega),C.root⟩),
      fun i hi => Or.inl (Or.inr ⟨C.mem (i+1) (by omega),C.step i hi⟩)⟩

#print axioms outward
#print axioms assemble
#print axioms extractParent
#check treeIff
#print axioms treeIff
end SixStd

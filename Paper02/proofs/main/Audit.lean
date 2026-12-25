import Final
namespace Spider

def InTree (k l : Nat) : Vertex → Prop
  | none => True
  | some e => Valid k l e

def Incident (v : Vertex) (e : Edge) := v=some e ∨ v=parent e

theorem endpoints (k l : Nat) (e : Edge) (he : Valid k l e) :
    InTree k l (some e) ∧ InTree k l (parent e) ∧ some e ≠ parent e := by
  obtain ⟨i,j⟩ := e
  cases j <;> simp [InTree,Valid,parent] at * <;> omega

theorem common (e f : Edge) : Adj e f ↔
    e≠f ∧ ∃ v, Incident v e ∧ Incident v f := by
  unfold Adj Incident
  constructor
  · rintro ⟨ne,h|h|h⟩
    · exact ⟨ne,parent e,.inr rfl,.inr h⟩
    · exact ⟨ne,parent e,.inr rfl,.inl h⟩
    · exact ⟨ne,some e,.inl rfl,.inr h⟩
  · rintro ⟨ne,v,x,y⟩
    refine ⟨ne,?_⟩
    rcases x with rfl|rfl <;> rcases y with y|y
    · exact False.elim (ne (Option.some.inj y))
    · exact .inr (.inr y)
    · exact .inr (.inl y)
    · exact .inl y

theorem mapped_inj {A : Type} {s : List A} {f : A → Nat}
    (h : (s.map f).Nodup) (x y : A) (hx : x ∈ s) (hy : y ∈ s) (e : f x=f y) : x=y := by
  induction s with
  | nil => simp at hx
  | cons a t ih =>
    rw [List.map_cons,List.nodup_cons] at h
    rcases List.mem_cons.mp hx with rfl|hx1 <;> rcases List.mem_cons.mp hy with rfl|hy1
    · rfl
    · exact False.elim (h.1 (List.mem_map.mpr ⟨_,hy1,e.symm⟩))
    · exact False.elim (h.1 (List.mem_map.mpr ⟨_,hx1,e⟩))
    · exact ih h.2 hx1 hy1

def BijectionOn {A : Type} (X : A → Prop) (f : A → Nat) (Y : Nat → Prop) :=
    (∀ x, X x → Y (f x)) ∧
    (∀ x y, X x → X y → f x = f y → x=y) ∧
    (∀ y, Y y → ∃ x, X x ∧ f x=y)

theorem viaPerm {A : Type} {s : List A} {t : List Nat} {f : A → Nat}
    {X : A → Prop} {Y : Nat → Prop}
    (a : ∀ v, X v ↔ v ∈ s) (b : ∀ v, Y v ↔ v ∈ t)
    (n : t.Nodup) (h : (s.map f).Perm t) : BijectionOn X f Y := by
  refine ⟨?_,?_,?_⟩
  · intro x hx
    exact (b _).mpr (h.mem_iff.mp (List.mem_map.mpr ⟨_,(a _).mp hx,rfl⟩))
  · intro x y hx hy
    exact mapped_inj (h.nodup_iff.mpr n) x y ((a _).mp hx) ((a _).mp hy)
  · intro y hy
    obtain ⟨x,hx,e⟩ := List.mem_map.mp (h.mem_iff.mpr ((b _).mp hy))
    exact ⟨x,(a _).mpr hx,e⟩

theorem ordered_bijections (k l : Nat) (hk : k≥3) (hl : l≥2)
    (e f : Edge) (he : Valid k l e) (hf : Valid k l f)
    (hne : e≠f) (adj : ∃ v, Incident v e ∧ Incident v f) :
    ∃ F : Vertex → Nat,
      BijectionOn (InTree k l) F (fun x => x≤k*l) ∧
      BijectionOn (Valid k l) (weight F) (fun x => 1≤x ∧ x≤k*l) ∧
      weight F e=k*l ∧ weight F f=k*l-1 := by
  obtain ⟨F,V,W,a,b⟩ := ordered_adjacent_edges k l hk hl e f he hf ((common e f).mpr ⟨hne,adj⟩)
  refine ⟨F,viaPerm ?_ ?_ List.nodup_range V,viaPerm ?_ ?_ ?_ W,a,b⟩
  · intro v; cases v <;> simp [InTree,verts]
  · intro v; simp; omega
  · intro v; exact mem_grid.symm
  · intro v; simp only [List.mem_map,List.mem_range]; constructor
    · intro h; exact ⟨v-1,by omega,by omega⟩
    · rintro ⟨x,hx,h⟩; omega
  · exact ndmap _ List.nodup_range (by simp)
#print axioms ordered_bijections
end Spider

namespace Spider
def depth : Vertex → Nat
  | none => 0
  | some e => e.2+1

theorem depth_parent (e : Edge) : depth (parent e)=e.2 := by
  obtain ⟨a,j⟩ := e
  cases j <;> simp [depth,parent]

theorem no_parallel (e f : Edge)
    (same : ∀ x, Incident x e ↔ Incident x f) : e=f := by
  have a := (same (some e)).mp (.inl rfl)
  have b := (same (some f)).mpr (.inl rfl)
  rcases a with h|h
  · exact Option.some.inj h
  rcases b with g|g
  · exact (Option.some.inj g).symm
  have h1 := congrArg depth h
  have h2 := congrArg depth g
  rw [depth_parent,depth] at h1 h2
  omega

theorem nonempty_pairs (k l : Nat) (hk : 3≤k) (hl : 2≤l) :
  Valid k l (0,0) ∧ Valid k l (1,0) ∧ Valid k l (0,1) ∧
  Adj (0,0) (1,0) ∧ Adj (0,0) (0,1) ∧ Adj (0,1) (0,0) := by
  simp [Valid,Adj,parent]; omega
end Spider

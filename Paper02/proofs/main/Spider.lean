import Std

namespace Spider
set_option maxHeartbeats 8000000
abbrev Edge := Nat × Nat
abbrev Vertex := Option Edge
-- Edge (i,j) runs from depth j to j+1 on leg i, numbered from zero.
def parent (e : Edge) : Vertex :=
  if e.2 = 0 then none else some (e.1,e.2-1)
def Valid (k l : Nat) (e : Edge) := e.1 < k ∧ e.2 < l
def Adj (e f : Edge) :=
  e ≠ f ∧ (parent e = parent f ∨ parent e = some f ∨ some e = parent f)
def grid (k l : Nat) :=
  (List.range k).flatMap fun i => (List.range l).map fun j => (i,j)
def verts (k l : Nat) : List Vertex := none :: (grid k l).map some
abbrev Label := Vertex → Nat
def diff (x y : Nat) := x-y+(y-x)
def weight (F : Label) (e : Edge) := diff (F (some e)) (F (parent e))
def Graceful (k l : Nat) (F : Label) :=
  ((verts k l).map F).Perm (List.range (k*l+1)) ∧
  ((grid k l).map (weight F)).Perm ((List.range (k*l)).map Nat.succ)
def Realizes (k l : Nat) (e f : Edge) :=
  ∃ F, Graceful k l F ∧ weight F e = k*l ∧ weight F f = k*l-1
def Goal (k l : Nat) :=
  ∀ e f, Valid k l e → Valid k l f → Adj e f → Realizes k l e f

theorem permBySize {A : Type} [DecidableEq A] {s t : List A}
    (hs : s.Nodup) (len : s.length = t.length) (sub : ∀ x ∈ s, x ∈ t) :
    s.Perm t := by
  induction s generalizing t with
  | nil => cases t <;> simp_all
  | cons x xs ih =>
    have h := sub x (by simp)
    rw [List.nodup_cons] at hs
    apply List.Perm.trans _ (List.perm_cons_erase h).symm
    apply List.Perm.cons
    apply ih hs.2
    · rw [List.length_erase_of_mem h, ← len]; simp
    · intro y hy
      have hne : y ≠ x := by intro e; subst y; exact hs.1 hy
      exact (List.mem_erase_of_ne hne).mpr (sub y (by simp [hy]))

@[simp] theorem mem_grid {k l} {e : Edge} : e ∈ grid k l ↔ Valid k l e := by
  obtain ⟨i,j⟩ := e
  simp [grid,Valid]
@[simp] theorem length_grid (k l) : (grid k l).length = k*l := by
  induction k with
  | zero => simp [grid]
  | succ k ih => unfold grid at *; simp [List.range_succ, Nat.succ_mul, ih]

theorem ndmap {A B : Type} {s : List A} (f : A → B) (hs : s.Nodup)
    (inj : ∀ x ∈ s, ∀ y ∈ s, f x = f y → x = y) : (s.map f).Nodup := by
  induction s with
  | nil => simp
  | cons a t ih =>
    rw [List.nodup_cons] at hs
    rw [List.map_cons,List.nodup_cons]
    constructor
    · intro h
      obtain ⟨x,hx,he⟩ := List.mem_map.mp h
      have := inj x (by simp [hx]) a (by simp) he
      exact hs.1 (this ▸ hx)
    · exact ih hs.2 fun x hx y hy => inj x (by simp [hx]) y (by simp [hy])

theorem ndgrid (k l) : (grid k l).Nodup := by
  induction k with
  | zero => simp [grid]
  | succ k ih =>
    have eq : grid (k+1) l = grid k l ++ (List.range l).map (fun j => (k,j)) := by
      simp [grid,List.range_succ]
    rw [eq]; unfold List.Nodup; rw [List.pairwise_append]
    refine ⟨ih,ndmap _ List.nodup_range (by simp),?_⟩
    intro x hx y hy he
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp hy
    subst x
    exact Nat.lt_irrefl k (mem_grid.mp hx).1

def Good {A : Type} (s : List A) (f : A → Nat) (lo hi : Nat) :=
  (∀ x ∈ s, lo ≤ f x ∧ f x ≤ hi) ∧ ∀ x ∈ s, ∀ y ∈ s, f x = f y → x = y

theorem ofGood {k l} {F : Label}
    (v : Good (verts k l) F 0 (k*l)) (e : Good (grid k l) (weight F) 1 (k*l)) :
    Graceful k l F := by
  have nv : (verts k l).Nodup := by
    unfold verts
    rw [List.nodup_cons]
    exact ⟨by simp,ndmap _ (ndgrid k l) (by simp)⟩
  constructor
  · apply permBySize (ndmap _ nv v.2) (by simp [verts])
    intro x hx
    obtain ⟨a,h,rfl⟩ := List.mem_map.mp hx
    exact List.mem_range.mpr (Nat.lt_succ_of_le (v.1 a h).2)
  · apply permBySize (ndmap _ (ndgrid k l) e.2) (by simp)
    intro x hx
    obtain ⟨a,h,rfl⟩ := List.mem_map.mp hx
    have := e.1 a h
    exact List.mem_map.mpr ⟨weight F a - 1,List.mem_range.mpr (by omega),by omega⟩

def sw (a b i : Nat) := if i=a then b else if i=b then a else i
def shuffle (k : Nat) (g : Nat → Nat) :=
  ((List.range k).map g).Perm (List.range k)
theorem swap_ok {a b k} (ha : a<k) (hb : b<k) : shuffle k (sw a b) := by
  apply permBySize (ndmap _ List.nodup_range ?_) (by simp)
  · simp only [List.mem_map,List.mem_range]
    rintro _ ⟨x,hx,rfl⟩
    unfold sw; split <;> try split <;> omega
    omega
  · intro x _ y _ h
    unfold sw at h
    split at h <;> split at h <;> try split at h <;> try split at h <;> omega
    all_goals omega

def re (g : Nat → Nat) (e : Edge) : Edge := (g e.1,e.2)
theorem pull {k l g} (hg : shuffle k g) {e f}
    (h : Realizes k l (re g e) (re g f)) : Realizes k l e f := by
  obtain ⟨F,⟨hv,he⟩,ha,hb⟩ := h
  let G : Label := fun v => F (v.map (re g))
  have w : weight G = weight F ∘ re g := by
    funext u
    simp [weight,G,parent,re,apply_ite (Option.map _)]
  have hp : ((grid k l).map (re g)).Perm (grid k l) := by
    have ht := List.Perm.flatMap_right (fun i => (List.range l).map fun j => (i,j)) hg
    simpa [grid,List.map_flatMap,List.flatMap_map,Function.comp_def,re] using ht
  refine ⟨G,⟨?_,?_⟩,by rw [w]; exact ha,by rw [w]; exact hb⟩
  · apply List.Perm.trans _ hv
    have ht := (hp.map (some : Edge → Vertex)).cons none
    simpa [G,verts,Function.comp_def] using ht.map F
  · apply List.Perm.trans _ he
    rw [w,← List.map_map]
    exact hp.map _

def Cases (k l : Nat) :=
  Realizes k l (0,0) (1,0) ∧
  ∀ j : Nat, j+1 < l →
    Realizes k l (0,j) (0,j+1) ∧ Realizes k l (0,j+1) (0,j)

theorem reduce {k l} (hk : 3 ≤ k) (hc : Cases k l) : Goal k l := by
  rintro ⟨a,i⟩ ⟨b,j⟩ ⟨ha,hi⟩ ⟨hb,hj⟩ ⟨hne,h⟩
  simp only [parent,Option.some.injEq,Prod.mk.injEq] at *
  by_cases eq : a=b
  · subst b
    have dis : i+1=j ∨ j+1=i := by
      split at h <;> split at h <;> simp_all <;> omega
    apply pull (swap_ok ha (show 0<k by omega))
    simp only [re,sw,if_pos rfl]
    rcases dis with rfl | rfl
    · exact (hc.2 i hj).1
    · exact (hc.2 j hi).2
  · have zero : i=0 ∧ j=0 := by
      split at h <;> split at h <;> simp_all
    obtain ⟨rfl,rfl⟩ := zero
    let d := sw a 0 b
    have hd : d<k ∧ d≠0 := by
      unfold d sw
      split <;> first | omega | (split <;> omega)
    apply pull (swap_ok ha (show 0<k by omega))
    apply pull (swap_ok hd.1 (show 1<k by omega))
    change Realizes k l (sw d 1 (sw a 0 a),0) (sw d 1 d,0)
    have hz : 0≠d := Ne.symm hd.2
    have hz2 : sw d 1 0 = 0 := by simp [sw,hz]
    rw [show sw a 0 a = 0 by simp [sw],hz2,show sw d 1 d = 1 by simp [sw]]
    exact hc.1
end Spider

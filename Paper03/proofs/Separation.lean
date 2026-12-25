import PathClassification
namespace PathAudit
set_option maxHeartbeats 9000000
set_option maxRecDepth 8000

-- The separate existential statements do not imply the joint statement.
def separate (n : Nat) : Prop :=
  (∀ i, i<n → ∀ x : Nat, x≤1 → ∃ f, PathOK n f ∧ f i=x) ∧
  (∀ i, i+1<n → ∀ x : Nat, x≤1 → ∃ f, PathOK n f ∧ edgeD f i=n-1-x) ∧
  (∀ i, i+2<n → ∀ x : Nat, x≤1 → ∃ f, PathOK n f ∧ f i=x ∧ f (i+2)=1-x)

theorem finiteOK {n : Nat} (f : SeqN)
    (h : (∀ i : Fin n, f i<n) ∧
       (∀ i j : Fin n, f i=f j → i.val=j.val) ∧
       (∀ i j : Fin (n-1), edgeD f i=edgeD f j → i.val=j.val)) : PathOK n f := by
  obtain ⟨A,B,C⟩ := h
  exact ⟨fun i hi => A ⟨i,hi⟩,fun i j hi hj => B ⟨i,hi⟩ ⟨j,hj⟩,
    fun i j hi hj => C ⟨i,by omega⟩ ⟨j,by omega⟩⟩

theorem separation5 : separate 5 ∧ ¬AllAt 5 2 false := by
  refine ⟨⟨?_,?_,?_⟩,ordinary2no5⟩
  · intro i hi x hx
    by_cases h00 : i=0 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h00
      refine ⟨seq [0, 4, 1, 3, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h01 : i=0 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h01
      refine ⟨seq [1, 2, 4, 0, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h10 : i=1 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h10
      refine ⟨seq [3, 0, 4, 2, 1],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h11 : i=1 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h11
      refine ⟨seq [2, 1, 3, 0, 4],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h20 : i=2 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h20
      refine ⟨seq [1, 4, 0, 2, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h21 : i=2 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h21
      refine ⟨seq [0, 4, 1, 3, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h30 : i=3 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h30
      refine ⟨seq [1, 2, 4, 0, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h31 : i=3 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h31
      refine ⟨seq [4, 0, 3, 1, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h40 : i=4 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h40
      refine ⟨seq [2, 3, 1, 4, 0],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h41 : i=4 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h41
      refine ⟨seq [3, 0, 4, 2, 1],finiteOK _ (by decide +kernel),by decide +kernel⟩
    omega
  · intro i hi x hx
    by_cases h00 : i=0 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h00
      refine ⟨seq [0, 4, 1, 3, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h01 : i=0 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h01
      refine ⟨seq [1, 4, 0, 2, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h10 : i=1 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h10
      refine ⟨seq [1, 4, 0, 2, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h11 : i=1 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h11
      refine ⟨seq [0, 4, 1, 3, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h20 : i=2 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h20
      refine ⟨seq [1, 2, 4, 0, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h21 : i=2 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h21
      refine ⟨seq [2, 1, 3, 0, 4],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h30 : i=3 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h30
      refine ⟨seq [2, 1, 3, 0, 4],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h31 : i=3 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h31
      refine ⟨seq [1, 2, 4, 0, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    omega
  · intro i hi x hx
    by_cases h00 : i=0 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h00
      refine ⟨seq [0, 4, 1, 3, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h01 : i=0 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h01
      refine ⟨seq [1, 4, 0, 2, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h10 : i=1 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h10
      refine ⟨seq [4, 0, 3, 1, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h11 : i=1 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h11
      refine ⟨seq [2, 1, 3, 0, 4],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h20 : i=2 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h20
      refine ⟨seq [3, 2, 0, 4, 1],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h21 : i=2 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h21
      refine ⟨seq [2, 3, 1, 4, 0],finiteOK _ (by decide +kernel),by decide +kernel⟩
    omega
#check separation5
#print axioms separation5

theorem separation7 : separate 7 ∧ ¬AllAt 7 2 false := by
  refine ⟨⟨?_,?_,?_⟩,ordinary2no7⟩
  · intro i hi x hx
    by_cases h00 : i=0 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h00
      refine ⟨seq [0, 6, 1, 5, 2, 4, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h01 : i=0 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h01
      refine ⟨seq [1, 4, 3, 5, 0, 6, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h10 : i=1 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h10
      refine ⟨seq [3, 0, 6, 1, 5, 4, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h11 : i=1 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h11
      refine ⟨seq [3, 1, 4, 5, 0, 6, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h20 : i=2 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h20
      refine ⟨seq [1, 5, 0, 6, 3, 2, 4],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h21 : i=2 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h21
      refine ⟨seq [0, 6, 1, 5, 2, 4, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h30 : i=3 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h30
      refine ⟨seq [2, 4, 3, 0, 6, 1, 5],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h31 : i=3 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h31
      refine ⟨seq [2, 4, 5, 1, 6, 0, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h40 : i=4 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h40
      refine ⟨seq [1, 4, 3, 5, 0, 6, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h41 : i=4 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h41
      refine ⟨seq [3, 4, 2, 5, 1, 6, 0],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h50 : i=5 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h50
      refine ⟨seq [2, 4, 5, 1, 6, 0, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h51 : i=5 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h51
      refine ⟨seq [2, 4, 3, 0, 6, 1, 5],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h60 : i=6 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h60
      refine ⟨seq [3, 4, 2, 5, 1, 6, 0],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h61 : i=6 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h61
      refine ⟨seq [2, 4, 3, 6, 0, 5, 1],finiteOK _ (by decide +kernel),by decide +kernel⟩
    omega
  · intro i hi x hx
    by_cases h00 : i=0 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h00
      refine ⟨seq [0, 6, 1, 5, 2, 4, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h01 : i=0 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h01
      refine ⟨seq [1, 6, 0, 4, 3, 5, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h10 : i=1 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h10
      refine ⟨seq [1, 6, 0, 4, 3, 5, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h11 : i=1 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h11
      refine ⟨seq [0, 6, 1, 5, 2, 4, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h20 : i=2 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h20
      refine ⟨seq [1, 5, 0, 6, 3, 2, 4],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h21 : i=2 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h21
      refine ⟨seq [2, 6, 0, 5, 3, 4, 1],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h30 : i=3 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h30
      refine ⟨seq [2, 4, 3, 0, 6, 1, 5],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h31 : i=3 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h31
      refine ⟨seq [1, 4, 3, 5, 0, 6, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h40 : i=4 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h40
      refine ⟨seq [1, 4, 3, 5, 0, 6, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h41 : i=4 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h41
      refine ⟨seq [2, 4, 3, 0, 6, 1, 5],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h50 : i=5 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h50
      refine ⟨seq [3, 2, 4, 1, 5, 0, 6],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h51 : i=5 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h51
      refine ⟨seq [2, 5, 3, 4, 0, 6, 1],finiteOK _ (by decide +kernel),by decide +kernel⟩
    omega
  · intro i hi x hx
    by_cases h00 : i=0 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h00
      refine ⟨seq [0, 6, 1, 5, 2, 4, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h01 : i=0 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h01
      refine ⟨seq [1, 5, 0, 6, 3, 2, 4],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h10 : i=1 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h10
      refine ⟨seq [3, 0, 6, 1, 5, 4, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h11 : i=1 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h11
      refine ⟨seq [3, 1, 6, 0, 4, 5, 2],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h20 : i=2 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h20
      refine ⟨seq [3, 6, 0, 5, 1, 2, 4],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h21 : i=2 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h21
      refine ⟨seq [4, 2, 1, 5, 0, 6, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h30 : i=3 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h30
      refine ⟨seq [2, 4, 3, 0, 6, 1, 5],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h31 : i=3 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h31
      refine ⟨seq [2, 4, 5, 1, 6, 0, 3],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h40 : i=4 ∧ x=0
    · obtain ⟨rfl,rfl⟩ := h40
      refine ⟨seq [2, 4, 3, 6, 0, 5, 1],finiteOK _ (by decide +kernel),by decide +kernel⟩
    by_cases h41 : i=4 ∧ x=1
    · obtain ⟨rfl,rfl⟩ := h41
      refine ⟨seq [3, 4, 2, 5, 1, 6, 0],finiteOK _ (by decide +kernel),by decide +kernel⟩
    omega
#check separation7
#print axioms separation7

end PathAudit

import Spacing

namespace PathFive.AllDepth
open Finset
set_option maxHeartbeats 20000000
set_option maxRecDepth 8000

def T (l : ℕ) := 3*(l-1)/2
def coord (l i : ℕ) : ℕ :=
  if i=0 then 0 else
  if l%2=0 then (if i%2=0 then l-i/2 else l/2-1-i/2)
  else (if i%2=0 then i/2 else if i=l then 0 else (l+1)/2+i/2)

def tail (a l i : ℕ) :=
  if i%2=0 then a+coord l i else 2*a+T l-coord l i
def path (a l i : ℕ) := if i=0 then 3*a+T l else tail a l (i-1)
def offset (l i : ℕ) :=
  if l%2=0 then (if i=0 then l-1 else i-1)
  else (if i+1=l then l-1 else l-2-i)

variable {a l : ℕ}

theorem indexBound (hl : 3≤l) (i : ℕ) (hi : i≤l) : coord l i < l := by
  unfold coord; split_ifs <;> omega

theorem indexInj (hl : 3≤l) (i j : ℕ) (hi : 1 ≤ i) (hi' : i≤l)
    (hj : 1 ≤ j) (hj' : j≤l) (e : coord l i=coord l j) : i=j := by
  unfold coord at e; split_ifs at e <;> omega

theorem zeroOdd (hl : 3≤l) (i : ℕ) (hi : 1 ≤ i) (hi' : i≤l)
    (e : coord l i=0) : i%2=1 := by
  unfold coord at e; split_ifs at e <;> omega

theorem adjacent (hl : 3≤l) (i : ℕ) (hi : i<l) :
    coord l i + coord l (i+1) + offset l i = T l ∧ offset l i<l := by
  have pos : i+1 ≠ 0 := by omega
  have ne : i ≠ l := by omega
  by_cases even : l%2 = 0
  · by_cases z : i = 0
    · have e : (i+1)%2 ≠ 0 := by omega
      simp only [coord, offset, T, if_pos z, if_neg pos, if_pos even, if_neg e] <;> omega
    by_cases e : i%2 = 0
    · have o : (i+1)%2 ≠ 0 := by omega
      simp only [coord, offset, T, if_neg z, if_neg pos, if_pos even, if_pos e, if_neg o] <;> omega
    · have o : (i+1)%2 = 0 := by omega
      simp only [coord, offset, T, if_neg z, if_neg pos, if_pos even, if_neg e, if_pos o] <;> omega
  · by_cases last : i+1 = l
    · have e : i%2 = 0 := by omega
      have o : (i+1)%2 ≠ 0 := by omega
      have z : i ≠ 0 := by omega
      simp only [coord, offset, T, if_neg z, if_neg pos, if_neg even, if_pos e, if_neg o, if_pos last] <;> omega
    by_cases z : i = 0
    · have o : (i+1)%2 ≠ 0 := by omega
      simp only [coord, offset, T, if_pos z, if_neg pos, if_neg even, if_neg o, if_neg last] <;> omega
    by_cases e : i%2 = 0
    · have o : (i+1)%2 ≠ 0 := by omega
      simp only [coord, offset, T, if_neg z, if_neg pos, if_neg even, if_pos e, if_neg o, if_neg last] <;> omega
    · have o : (i+1)%2 = 0 := by omega
      simp only [coord, offset, T, if_neg z, if_neg pos, if_neg even, if_neg e, if_pos o, if_neg ne, if_neg last] <;> omega

theorem covers (hl : 3≤l) (r : ℕ) (hr : r<l) :
    ∃ i, i<l ∧ offset l i=r := by
  by_cases even : l%2 = 0
  · by_cases last : r+1 = l
    · refine ⟨0, by omega, ?_⟩
      unfold offset
      rw [if_pos even, if_pos (show (0 : ℕ) = 0 from rfl)]
      omega
    · refine ⟨r+1, by omega, ?_⟩
      have nz : r+1 ≠ 0 := by omega
      simp only [offset, if_pos even, if_neg nz] <;> omega
  · by_cases last : r+1 = l
    · refine ⟨l-1, by omega, ?_⟩
      have endEq : l-1+1 = l := by omega
      simp only [offset, if_neg even, if_pos endEq] <;> omega
    · refine ⟨l-2-r, by omega, ?_⟩
      have endNe : l-2-r+1 ≠ l := by omega
      simp only [offset, if_neg even, if_neg endNe] <;> omega

theorem bounds (hl : 3≤l) (ha : T l≤a) (i : ℕ) (hi : i≤l) :
    a≤tail a l i ∧ tail a l i≤2*a+T l ∧
    (tail a l i<a+l ↔ i%2=0) := by
  have := indexBound hl i hi
  unfold tail; unfold T at ha ⊢
  split_ifs <;> omega

theorem tailInj (hl : 3≤l) (ha : T l≤a) (i j : ℕ)
    (hi : i≤l) (hj : j≤l) (e : tail a l i=tail a l j) : i=j := by
  have b := bounds hl ha i hi
  have c := bounds hl ha j hj
  have same : i%2=j%2 := by omega
  have eq : coord l i=coord l j := by
    have u := indexBound hl i hi
    have w := indexBound hl j hj
    unfold tail at e; unfold T at e ha
    split_ifs at e <;> omega
  by_cases x : i=0
  · subst i
    have z : coord l 0=0 := by simp [coord]
    by_contra h
    have := zeroOdd hl j (by omega) hj (by omega)
    omega
  by_cases y : j=0
  · subst j
    have z : coord l 0=0 := by simp [coord]
    have := zeroOdd hl i (by omega) hi (by omega)
    omega
  exact indexInj hl i j (by omega) hi (by omega) hj eq

theorem gaps (hl : 3≤l) (ha : T l≤a) (i : ℕ) (hi : i<l) :
    gap (tail a l (i+1)) (tail a l i)=a+offset l i := by
  have := adjacent hl i hi
  unfold gap tail
  split_ifs <;> omega

def OnTail (a l u : ℕ) := ∃ i, i≤l ∧ tail a l i=u

noncomputable def parent (a l u : ℕ) : ℕ := by
  classical
  exact if h : OnTail a l u then path a l (Classical.choose h)
        else if a≤u ∧ u<a+l then 3*a+T l else 0

theorem atTail (hl : 3≤l) (ha : T l≤a) (i : ℕ) (hi : i≤l) :
    parent a l (tail a l i) = path a l i := by
  have H : OnTail a l (tail a l i) := ⟨i,hi,rfl⟩
  have E := Classical.choose_spec H
  unfold parent
  rw [dif_pos H,tailInj hl ha _ _ E.1 hi E.2]

theorem offTail (u : ℕ) (h : ¬OnTail a l u) :
    parent a l u = if a≤u ∧ u<a+l then 3*a+T l else 0 := by
  unfold parent; rw [dif_neg h]

theorem tailZero (a l : ℕ) : tail a l 0=a := by simp [tail,coord]

theorem topParent (hl : 3≤l) (ha : T l≤a) : parent a l (3*a+T l)=0 := by
  have big : 2≤a ∧ l≤T l := by unfold T at *; omega
  have out : ¬OnTail a l (3*a+T l) := by
    rintro ⟨i,hi,e⟩
    have := bounds hl ha i hi; omega
  rw [offTail _ out,if_neg (by omega)]

theorem chain (hl : 3≤l) (ha : T l≤a) :
    Chain a (3*a+T l) l (parent a l) (path a l) := by
  have big : 2≤a := by unfold T at ha; omega
  constructor
  · intro i hi
    have := bounds hl ha (i-1) (by omega)
    rw [mem_Icc]; unfold path; split <;> omega
  · intro i j hi hj e
    have b := bounds hl ha (i-1) (by omega)
    have c := bounds hl ha (j-1) (by omega)
    have q := tailInj hl ha (i-1) (j-1) (by omega) (by omega)
    unfold path at e; split_ifs at e <;> omega
  · simpa [path] using topParent hl ha
  · intro i hi
    have q : path a l (i+1)=tail a l i := by simp [path]
    rw [q,atTail hl ha i hi]

theorem returns (hl : 3≤l) (ha : T l≤a) : Reach a (parent a l) := by
  have big : 2≤a := by unfold T at ha; omega
  have P : ∀ i, i≤l+1 → ∃ n : ℕ, ((parent a l)^[n]) (path a l i)<a := by
    intro i
    induction i with
    | zero =>
      intro _
      exact ⟨1,by change parent a l (path a l 0)<a; rw [(chain hl ha).root]; omega⟩
    | succ i ih =>
      intro hi
      obtain ⟨n,e⟩ := ih (by omega)
      exact ⟨n+1,by rw [Function.iterate_succ_apply,(chain hl ha).step i (by omega)]; exact e⟩
  intro u _
  by_cases h : OnTail a l u
  · obtain ⟨i,hi,rfl⟩ := h
    simpa [path] using P (i+1) (by omega)
  · by_cases b : a≤u ∧ u<a+l
    · refine ⟨2,?_⟩
      change parent a l (parent a l u)<a
      rw [offTail _ h,if_pos b,topParent hl ha]; omega
    · refine ⟨1,?_⟩
      change parent a l u<a
      rw [offTail _ h,if_neg b]; omega

-- A high tail vertex of coordinate r is supplied by the low label a+r.
theorem supply (hl : 3≤l) (ha : T l≤a) (i : ℕ) (hi : i≤l) (odd : i%2=1) :
    parent a l (a+coord l i)=3*a+T l := by
  by_cases z : coord l i=0
  · have h := atTail hl ha 0 (by omega)
    rw [tailZero] at h
    simpa [z,path] using h
  have r := indexBound hl i hi
  have out : ¬OnTail a l (a+coord l i) := by
    rintro ⟨j,hj,e⟩
    have b := bounds hl ha j hj
    have even : j%2=0 := by omega
    rw [tail,if_pos even] at e
    have E : coord l j=coord l i := by omega
    have j0 : j≠0 := by
      intro hjz
      apply z
      rw [← E, hjz]
      rfl
    have := indexInj hl j i (by omega) hj (by omega) hi E
    omega
  rw [offTail _ out,if_pos (by omega)]

-- On a finite interval, surjectivity onto that interval suffices.
theorem finiteBij (f : ℕ → ℕ) (a b : ℕ)
    (S : Set.SurjOn f (Set.Icc a b) (Set.Icc a b)) :
    Set.BijOn f (Set.Icc a b) (Set.Icc a b) := by
  let A := Icc a b
  have sub : A ⊆ A.image f := by
    intro y hy
    obtain ⟨x,hx,e⟩ := S (mem_Icc.mp hy)
    exact mem_image.mpr ⟨x,mem_Icc.mpr hx,e⟩
  have E := eq_of_subset_of_card_le sub card_image_le
  have I : Set.InjOn f (A : Set ℕ) := card_image_iff.mp (congrArg Finset.card E.symm)
  refine ⟨?_,?_,S⟩
  · intro x hx
    have h : f x ∈ A.image f := mem_image.mpr ⟨x,mem_Icc.mpr hx,rfl⟩
    rw [← E] at h
    exact mem_Icc.mp h
  · intro x hx y hy e
    exact I (mem_Icc.mpr hx) (mem_Icc.mpr hy) e

theorem extend (hl : 3≤l) (ha : T l≤a) :
    Extension a (3*a+T l) (parent a l) := by
  have big : 2≤a ∧ l≤T l := by unfold T at *; omega
  refine ⟨big.1,?_,finiteBij _ _ _ ?_⟩
  · intro u _
    by_cases h : OnTail a l u
    · obtain ⟨i,hi,rfl⟩ := h
      rw [atTail hl ha i hi]
      exact (mem_Icc.mp ((chain hl ha).mem i (by omega))).2
    · rw [offTail _ h]; split <;> omega
  · intro y hy
    have yl := hy.1
    have yr := hy.2
    by_cases d : y<a+l
    · obtain ⟨i,hi,e⟩ := covers hl (y-a) (by omega)
      have b := bounds hl ha (i+1) hi
      refine ⟨tail a l (i+1),⟨by omega,by omega⟩,?_⟩
      unfold wt
      rw [atTail hl ha (i+1) hi,show path a l (i+1)=tail a l i by simp [path],gaps hl ha i hi]
      omega
    by_cases h : OnTail a l y
    · obtain ⟨i,hi,rfl⟩ := h
      have b := bounds hl ha i hi
      have odd : i%2=1 := by omega
      have r := indexBound hl i hi
      refine ⟨a+coord l i,⟨by omega,by omega⟩,?_⟩
      unfold wt
      rw [supply hl ha i hi odd,tail,if_neg (by omega : ¬i%2=0)]
      unfold gap; omega
    · refine ⟨y,hy,?_⟩
      unfold wt
      rw [offTail _ h,if_neg (by omega)]
      unfold gap; omega

theorem exactAll (m k : ℕ) (hk : 5≤k) (hm : 3*(k-3)/2 ≤ m+1) :
    IsLeast {r | CanGrow m r k} (2*m+3+3*(k-3)/2) := by
  have hl : 3≤k-2 := by omega
  have ht : T (k-2)=3*(k-3)/2 := by unfold T; rw [show k-2-1=k-3 by omega]
  have ha : T (k-2) ≤ m+1 := by omega
  constructor
  · change CanGrow m (2*m+3+3*(k-3)/2) k
    unfold CanGrow
    rw [show m+(2*m+3+3*(k-3)/2)=3*(m+1)+T (k-2) by omega]
    exact ⟨parent (m+1) (k-2), path (m+1) (k-2), extend hl ha, returns hl ha, by omega, chain hl ha⟩
  · intro r hr
    have := longLower (show CanGrow m r k from hr) hk
    omega

#check adjacent
#print axioms adjacent
#check chain
#print axioms chain
#check returns
#print axioms returns
#check extend
#print axioms extend
#check exactAll
#print axioms exactAll
end PathFive.AllDepth

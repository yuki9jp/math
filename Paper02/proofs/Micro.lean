import SpiderFinite
open SpiderFinite
namespace Micro
noncomputable section
def look (c i : Nat) := Nat.mod (Nat.shiftRight c (Nat.mul 6 i)) 64
def test (n c : Nat) (ps : List Nat) : Nat → Nat → Nat → Bool :=
 List.rec (motive := fun _ => Nat → Nat → Nat → Bool) (fun _ _ _ => true)
 (fun p _ k j a b =>
  let x := look c j
  let y := look c p
  let w := Nat.add (Nat.sub y x) (Nat.sub x y)
  (Nat.ble x n && Nat.ble 1 w && Nat.ble w n && Nat.beq (Nat.mod (Nat.shiftRight a x) 2) 0 && Nat.beq (Nat.mod (Nat.shiftRight b w) 2) 0 &&
    k (Nat.succ j) (Nat.lor a (Nat.shiftLeft 1 x)) (Nat.lor b (Nat.shiftLeft 1 w)))) ps
def check (n : Nat) (ps : List Nat) (c i : Nat) : Bool :=
  look c i == 0 && look c 0 ≤ n && test n c ps 1 (1 <<< look c 0) 0
def Safe (lo hi m : Nat) (xs : List Nat) :=
  xs.Nodup ∧ (∀ x ∈ xs, lo ≤ x ∧ x ≤ hi ∧ m.testBit x = false)
theorem put {l h m x : Nat} {xs : List Nat} (lo : l ≤ x) (hi : x ≤ h)
    (clear : (m >>> x) % 2 = 0) (tail : Safe l h (m ||| (1 <<< x)) xs) :
    Safe l h m (x :: xs) := by
  have rest (y) (hy : y ∈ xs) := (tail.2 y hy).2.2
  simp only [Nat.testBit_or, Bool.or_eq_false_iff] at rest
  refine ⟨List.nodup_cons.mpr ⟨?_,tail.1⟩,?_⟩
  · intro hx
    have z := (rest x hx).2
    simp [Nat.testBit_shiftLeft] at z
  intro y hy
  rcases List.mem_cons.mp hy with rfl|mem
  · rw [Nat.shiftRight_eq_div_pow] at clear
    exact ⟨lo,hi,by simp [Nat.testBit_to_div_mod,clear]⟩
  · exact ⟨(tail.2 _ mem).1,(tail.2 _ mem).2.1,(rest y mem).1⟩

theorem sound (n c : Nat) (ps : List Nat) (j a b : Nat)
    (h : test n c ps j a b = true) :
    Safe 0 n a ((List.range' j ps.length).map (look c)) ∧
    Safe 1 n b ((ps.zipIdx j).map (fun z => diff (look c z.1) (look c z.2))) := by
  induction ps generalizing j a b with
  | nil => simp [Safe]
  | cons p ps ih =>
    change (Nat.ble (look c j) n && Nat.ble 1 (diff (look c p) (look c j)) &&
      Nat.ble (diff (look c p) (look c j)) n && Nat.beq ((a >>> look c j) % 2) 0 &&
      Nat.beq ((b >>> diff (look c p) (look c j)) % 2) 0 &&
      test n c ps (j+1) (a ||| (1 <<< look c j)) (b ||| (1 <<< diff (look c p) (look c j)))) = true at h
    simp only [Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,Nat.beq_eq,Nat.ble_eq] at h
    obtain ⟨⟨⟨⟨⟨hx,hl⟩,hu⟩,ha⟩,hb⟩,ht⟩ := h
    have z := ih _ _ _ ht
    rw [List.length_cons,List.range'_succ,List.map_cons,List.zipIdx_cons,List.map_cons]
    exact ⟨put (Nat.zero_le _) hx ha z.1,put hl hu hb z.2⟩

theorem single (L : List Nat) (ps : List Nat) (n : Nat)
    (en : n=L.sum) (ep : ps=parents L) (len : ps.length=n)
    (small : ∀ p ∈ ps, p ≤ n)
    (c i : Nat) (hi : i ≤ n) (h : check n ps c i = true) :
    gracefulAt L i (decode L c) := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,Nat.beq_eq,Nat.ble_eq] at h
  obtain ⟨⟨hz,hc⟩,ht⟩ := h
  obtain ⟨a,b⟩ := sound _ _ _ _ _ _ ht
  have vs : Safe 0 n 0 (decode L c) := by
    change Safe 0 n 0 ((List.range (L.sum+1)).map (look c))
    rw [←en,←len,List.range_eq_range',List.range'_succ,List.map_cons,len]
    exact put (Nat.zero_le _) hc (by simp) (by simpa [len] using a)
  have get (p d : Nat) (hp : p ≤ n) : (decode L c).getD p d = look c p := by
    change ((List.range (L.sum+1)).map (look c)).getD p d = _
    rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem (by simp; omega),List.getElem_map,List.getElem_range]
    rfl
  have ws : Safe 1 n 0 (weights L (decode L c)) := by
    unfold weights
    rw [←ep]
    refine Eq.mpr (congrArg (Safe 1 n 0) (show _ = (ps.zipIdx 1).map (fun z => diff (look c z.1) (look c z.2)) from ?_)) b
    apply List.map_congr_left
    intro z hz'
    have p := List.mem_map_of_mem (f:=Prod.fst) hz'
    have q := List.mem_map_of_mem (f:=Prod.snd) hz'
    rw [List.zipIdx_map_fst] at p
    rw [List.zipIdx_map_snd,List.mem_range'] at q
    obtain ⟨j,hj,he⟩ := q
    simp only [get _ _ (small _ p),get z.2 0 (by omega)]
  unfold gracefulAt
  rw [←en]
  exact ⟨by simp [decode,en], (get i 1 hi).trans hz,vs.1,
    List.all_eq_true.mpr (fun x m => decide_eq_true (vs.2 x m).2.1),
    by simp [weights,←ep,len],ws.1,
    List.all_eq_true.mpr (fun x m => decide_eq_true ⟨(ws.2 x m).1,(ws.2 x m).2.1⟩)⟩

def batch (n : Nat) (ps : List Nat) (codes : List Nat) : Nat → Bool :=
  List.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun c _ k i => check n ps c i && k (i+1)) codes

theorem getCheck (n : Nat) (ps codes : List Nat) (i j : Nat)
    (ok : batch n ps codes j = true) (lo : j ≤ i) (hi : i < j + codes.length) :
    ∃ c, check n ps c i = true := by
  induction codes generalizing j with
  | nil => simp at hi; omega
  | cons c cs ih =>
    change (check n ps c j && batch n ps cs (j+1)) = true at ok
    obtain ⟨a,b⟩ := Bool.and_eq_true _ _ |>.mp ok
    by_cases e : i=j
    · exact ⟨c, e.symm ▸ a⟩
    · simp only [List.length_cons] at hi
      exact ih _ b (by omega) (by omega)

theorem finish (L : List Nat) (n : Nat) (ps codes : List Nat)
    (en : n=L.sum) (ep : ps=parents L) (len : ps.length=n)
    (small : ∀ p ∈ ps, p ≤ n) (nc : codes.length=n+1)
    (ok : batch n ps codes 0 = true) : Covered L := by
  intro i hi
  have le : i ≤ n := by
    unfold sites at hi
    split at hi
    · have m := List.mem_of_mem_erase hi
      rw [List.mem_range] at m
      omega
    · rw [List.mem_range] at hi
      omega
  obtain ⟨c,h⟩ := getCheck n ps codes i 0 ok (by omega) (by omega)
  exact ⟨_,single L ps n en ep len small c i le h⟩
#print axioms finish
end
end Micro

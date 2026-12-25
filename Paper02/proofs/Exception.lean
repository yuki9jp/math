import SpiderFinite
open SpiderFinite
namespace SiteException
set_option maxHeartbeats 200000000
set_option maxRecDepth 16000
theorem permFull (xs ys : List Nat) (nd : xs.Nodup)
    (sub : xs ⊆ ys) (len : xs.length = ys.length) : xs.Perm ys := by
  induction xs generalizing ys with
  | nil =>
    have h : ys = [] := List.eq_nil_of_length_eq_zero len.symm
    rw [h]
  | cons a xs ih =>
    obtain ⟨n,t⟩ := List.nodup_cons.mp nd
    have m : a ∈ ys := sub (by simp)
    have s : xs ⊆ ys.erase a := by
      intro x hx
      have ne : x ≠ a := by intro h; subst x; contradiction
      exact (List.mem_erase_of_ne ne).mpr (sub (List.mem_cons_of_mem _ hx))
    have p := ih (ys.erase a) t s (by rw [List.length_erase_of_mem m,←len]; simp)
    exact (p.cons a).trans (List.perm_cons_erase m).symm

def rest (c b d : Nat) := ((((List.range 8).erase c).erase 0).erase b).erase d

theorem noTriple : ∀ c b d : Fin 8,
    [c.val,0,b.val,d.val].Nodup →
    ¬ (((rest c.val b.val d.val).map (diff c.val)) ++
      [c.val,b.val,diff b.val d.val]).Nodup := by decide +kernel

theorem forbidden (f : List Nat) : ¬ gracefulAt [1,1,1,1,3] 5 f := by
  rintro ⟨len,zero,nd,bound,_,wn,_⟩
  change f.length = 8 at len
  have sub : f ⊆ List.range 8 := by
    intro a ha
    have h := of_decide_eq_true (List.all_eq_true.mp bound a ha)
    change a ≤ 7 at h
    exact List.mem_range.mpr (by omega)
  have perm := permFull f (List.range 8) nd sub (by simpa)
  cases f with | nil => simp at len | cons c f =>
  cases f with | nil => simp at len | cons l1 f =>
  cases f with | nil => simp at len | cons l2 f =>
  cases f with | nil => simp at len | cons l3 f =>
  cases f with | nil => simp at len | cons l4 f =>
  cases f with | nil => simp at len | cons z f =>
  cases f with | nil => simp at len | cons b f =>
  cases f with | nil => simp at len | cons d f =>
  cases f with | cons => simp at len | nil =>
  change z = 0 at zero
  subst z
  let ls := [l1,l2,l3,l4]
  have p : ([c,0,b,d] ++ ls).Perm (List.range 8) :=
    (List.Perm.cons c (List.perm_append_comm (l₁:=[0,b,d]) (l₂:=ls))).trans perm
  have t := (show (c::0::b::d::ls).Perm (List.range 8) from p).erase c
  change ((c::0::b::d::ls).erase c).Perm _ at t
  rw [List.erase_cons_head] at t
  have u := t.erase 0
  rw [List.erase_cons_head] at u
  have v := u.erase b
  rw [List.erase_cons_head] at v
  have w := v.erase d
  rw [List.erase_cons_head] at w
  have ww : ls.Perm (rest c b d) := w
  have nd4 : [c,0,b,d].Nodup := by
    have n := p.nodup_iff.mpr (by decide)
    exact List.Nodup.sublist (List.sublist_append_left _ _) n
  have cc : c < 8 := List.mem_range.mp (p.subset (by simp))
  have bb : b < 8 := List.mem_range.mp (p.subset (by simp))
  have dd : d < 8 := List.mem_range.mp (p.subset (by simp))
  apply noTriple ⟨c,cc⟩ ⟨b,bb⟩ ⟨d,dd⟩ nd4
  apply ((ww.map (diff c)).append_right [c,b,diff b d]).nodup_iff.mp
  change ((ls.map (diff c)) ++ [diff c 0,diff 0 b,diff b d]).Nodup at wn
  have h (x : Nat) : diff x 0 = x := by simp [diff]
  have g (x : Nat) : diff 0 x = x := by simp [diff]
  rw [h,g] at wn
  exact wn
#print axioms forbidden
theorem remainingSites : Covered [1, 1, 1, 1, 3] := by
  apply certify _ [17736153174208, 13538912378887, 13538912370823, 13538911338631, 13538812248199, 0, 30792802910401, 482194501894]
  decide +kernel

theorem exactSites (i : Nat) :
    (∃ f, gracefulAt [1,1,1,1,3] i f) ↔ i < 8 ∧ i ≠ 5 := by
  constructor
  · rintro ⟨f,H⟩
    have len : f.length = 8 := H.1
    have z := H.2.1
    constructor
    · apply Classical.byContradiction; intro h
      rw [List.getD_eq_getElem?_getD,List.getElem?_eq_none (by omega)] at z
      contradiction
    · intro e
      subst i
      exact forbidden f H
  · rintro ⟨hi,ne⟩
    apply remainingSites
    unfold sites
    rw [if_pos rfl,List.mem_erase_of_ne ne,List.mem_range]
    exact hi
#print axioms exactSites
end SiteException

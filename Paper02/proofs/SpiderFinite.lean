import Std
namespace SpiderFinite

-- Vertex 0 is the hub. Number the legs consecutively from the hub outwards.
-- One parent entry per non-hub vertex, in vertex order.
def parentsFrom (start : Nat) : List Nat → List Nat
  | [] => []
  | n::ns => (List.range n).map (fun j => if j=0 then 0 else start+j-1) ++
      parentsFrom (start+n) ns

def parents (L : List Nat) := parentsFrom 1 L

def diff (x y : Nat) := x-y + (y-x)

def weights (L : List Nat) (f : List Nat) : List Nat :=
  ((parents L).zipIdx 1).map (fun z => diff (f.getD z.1 0) (f.getD z.2 0))

-- Distinct values in an interval of exactly the same size.
def gracefulAt (L : List Nat) (i : Nat) (f : List Nat) : Prop :=
  f.length = L.sum+1 ∧ f.getD i 1 = 0 ∧ f.Nodup ∧
  f.all (fun x => decide (x ≤ L.sum)) = true ∧
  (weights L f).length = L.sum ∧ (weights L f).Nodup ∧
  (weights L f).all (fun x => decide (1 ≤ x ∧ x ≤ L.sum)) = true

instance (L : List Nat) (i : Nat) (f : List Nat) : Decidable (gracefulAt L i f) := by
  unfold gracefulAt
  infer_instance

-- No assertion of impossibility is inferred from omitting a vertex.
def sites (L : List Nat) : List Nat :=
  if L = [1,1,1,1,3] then (List.range (L.sum+1)).erase 5 else List.range (L.sum+1)

def Covered (L : List Nat) := ∀ i ∈ sites L, ∃ f, gracefulAt L i f

def decode (L : List Nat) (code : Nat) :=
  (List.range (L.sum+1)).map (fun j => (code >>> (6*j)) % 64)

theorem certify (L : List Nat) (codes : List Nat)
    (ok : (sites L).all (fun i => decide (gracefulAt L i (decode L (codes.getD i 0)))) = true) :
    Covered L := by
  intro i hi
  exact ⟨_, of_decide_eq_true (List.all_eq_true.mp ok i hi)⟩

theorem allSites (L : List Nat) (h : Covered L) (ne : L ≠ [1,1,1,1,3]) :
    ∀ i, i ≤ L.sum → ∃ f, gracefulAt L i f := by
  intro i hi
  apply h
  simp [sites,ne,hi,Nat.lt_succ_iff]

#check certify
#print axioms certify
#check allSites
#print axioms allSites
end SpiderFinite

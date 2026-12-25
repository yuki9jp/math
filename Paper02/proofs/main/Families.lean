import Spider
namespace Spider
set_option maxHeartbeats 4000000
set_option maxRecDepth 8000
def mk (c : Nat) (g : Nat → Nat → Nat) : Label
 | none => c
 | some (i,j) => g i j

theorem build {k l c} {g w : Nat → Nat → Nat}
 (hc : c ≤ k*l)
 (hv : ∀ i j, i<k → j<l → g i j ≤ k*l ∧ g i j ≠ c)
 (iv : ∀ i j a b, i<k → j<l → a<k → b<l → g i j = g a b → i=a ∧ j=b)
 (he : ∀ i j, i<k → j<l → weight (mk c g) (i,j) = w i j ∧ 1 ≤ w i j ∧ w i j ≤ k*l)
 (ie : ∀ i j a b, i<k → j<l → a<k → b<l → w i j = w a b → i=a ∧ j=b) :
 Graceful k l (mk c g) := by
 apply ofGood
 constructor
 · rintro (_|⟨i,j⟩) h
   · exact ⟨Nat.zero_le _,hc⟩
   · simp [verts,Valid] at h
     exact ⟨Nat.zero_le _,(hv i j h.1 h.2).1⟩
 · rintro (_|⟨i,j⟩) hi (_|⟨a,b⟩) ha h <;> simp [verts,Valid,mk] at *
   · exact (hv a b ha.1 ha.2).2 h.symm
   · exact (hv i j hi.1 hi.2).2 h
   · exact iv i j a b hi.1 hi.2 ha.1 ha.2 h
 constructor
 · rintro ⟨i,j⟩ h
   obtain ⟨h1,h2⟩ := mem_grid.mp h
   rw [(he i j h1 h2).1]
   exact (he i j h1 h2).2
 · rintro ⟨i,j⟩ hi ⟨a,b⟩ ha h
   obtain ⟨h1,h2⟩ := mem_grid.mp hi
   obtain ⟨h3,h4⟩ := mem_grid.mp ha
   rw [(he i j h1 h2).1,(he a b h3 h4).1] at h
   exact Prod.ext (ie i j a b h1 h2 h3 h4 h).1 (ie i j a b h1 h2 h3 h4 h).2

def two (k o i j : Nat) :=
 if i=0 then (if j=0 then 0 else 2*k-o)
 else if j=0 then 2*i-1+o else 2*k-2*i-o
def tw (k o i j : Nat) :=
 if i=0 then (if j=0 then 2*k-1+o else 2*k-o)
 else if j=0 then 2*k-2*i else diff (2*i-1+o) (2*k-2*i-o)

theorem same2 (k o : Nat) (hk : k≥3) (ho : o≤1) :
 Graceful k 2 (mk (2*k-1+o) (two k o)) := by
 apply build (w:=tw k o)
 · omega
 · unfold two; intros; repeat' first | split | omega <;> omega
 · unfold two; intros; repeat' first | split at * | omega <;> omega
 · intro i j hi hj
   rcases (show j=0 ∨ j=1 by omega) with rfl|rfl <;>
    simp [weight,mk,parent,two,tw,diff] <;> split <;> omega
 · unfold tw diff; intros; repeat' first | split at * | omega <;> omega

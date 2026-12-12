import Std.Tactic
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Union
import Mathlib.Data.Finset.Range
import Mathlib.Data.Finset.Card
set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace RhombRows
structure V where
  x : Int
  y : Int
  s : Nat
  k : Nat
  deriving DecidableEq, Repr

def valid (v : V) : Prop := v.s < 2 ∧ v.k < 3
instance (v : V) : Decidable (valid v) := inferInstanceAs (Decidable (v.s < 2 ∧ v.k < 3))

def shift (x y : Int) (v : V) : V := ⟨x+v.x,y+v.y,v.s,v.k⟩
def offsets (s k : Nat) : List V :=
  match s,k with
  | 0, 0 => [⟨0, 0, 0, 1⟩, ⟨0, 0, 0, 2⟩, ⟨(-1), 0, 1, 1⟩, ⟨0, (-1), 1, 2⟩]
  | 0, 1 => [⟨0, 0, 0, 0⟩, ⟨0, 0, 0, 2⟩, ⟨0, (-1), 1, 0⟩, ⟨0, 0, 1, 1⟩]
  | 0, 2 => [⟨0, 0, 0, 0⟩, ⟨0, 0, 0, 1⟩, ⟨(-1), 0, 1, 0⟩, ⟨0, 0, 1, 2⟩]
  | 1, 0 => [⟨0, 0, 1, 1⟩, ⟨0, 0, 1, 2⟩, ⟨0, 1, 0, 1⟩, ⟨1, 0, 0, 2⟩]
  | 1, 1 => [⟨0, 0, 1, 0⟩, ⟨0, 0, 1, 2⟩, ⟨0, 0, 0, 1⟩, ⟨1, 0, 0, 0⟩]
  | 1, 2 => [⟨0, 0, 1, 0⟩, ⟨0, 0, 1, 1⟩, ⟨0, 0, 0, 2⟩, ⟨0, 1, 0, 0⟩]
  | _,_ => []

def hood (v : V) : List V := v :: (offsets v.s v.k).map (shift v.x v.y)
def diff (v w : V) : List V :=
  ((hood v).filter (fun u => decide (u ∉ hood w))) ++
  ((hood w).filter (fun u => decide (u ∉ hood v)))

-- Translation-indexed statement of the original neighborhood conditions.
def Identifying (C : V → Bool) : Prop :=
  (∀ (x y : Int) (v : V), valid v → (hood v).any (fun u => C (shift x y u)) = true) ∧
  (∀ (x y : Int) (v w : V), valid v → valid w → v ≠ w →
    (diff v w).any (fun u => C (shift x y u)) = true)

end RhombRows

namespace RhombIntegrated
open RhombRows
def ball (c : V) : Nat → Finset V
  | 0 => {c}
  | n+1 => (ball c n).biUnion (fun v => (hood v).toFinset)

def codeCount (C : V → Bool) (B : Finset V) : Nat := (B.filter (fun v => C v = true)).card

theorem density_upper_witness :
    ∃ C : V → Bool, Identifying C ∧
      ∀ c : V, valid c → ∀ p q : Nat, 11*q<30*p →
        ∃ R, ∀ r ≥ R, q*codeCount C (ball c r) < p*(ball c r).card := by
  sorry -- independent statement oracle only
end RhombIntegrated

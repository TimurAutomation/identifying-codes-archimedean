import RhombGrowthR050
namespace RhombIntegrated
open RhombRows
def codeCount (C : V → Bool) (B : Finset V) : Nat := (B.filter (fun v => C v = true)).card
theorem codeCount_mono (C : V → Bool) (A B : Finset V) (h : A ⊆ B) :
    codeCount C A ≤ codeCount C B := by
  apply Finset.card_le_card
  intro v hv
  exact Finset.mem_filter.mpr ⟨h (Finset.mem_filter.mp hv).1,(Finset.mem_filter.mp hv).2⟩

theorem ball_mono (c : V) (r k : Nat) : ball c r ⊆ ball c (r+k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    exact Finset.Subset.trans ih (ball_step c (r+k))

end RhombIntegrated

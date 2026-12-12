import RhombLiminfR068
import RhombOrdinaryR069
import RhombTightR070
namespace RhombIntegrated
open RhombRows

theorem exact_density :
    (∀ C : V → Bool, OrdinaryIdentifying C → ∀ c : V, valid c →
       ∀ p q : Nat, 30*p<11*q →
         ∃ R, ∀ r≥R, p*(ball c r).card<q*codeCount C (ball c r)) ∧
    (∃ C : V → Bool, OrdinaryIdentifying C ∧ ∀ c : V, valid c → ∀ p q : Nat, 11*q<30*p →
        ∃ R, ∀ r≥R, q*codeCount C (ball c r)<p*(ball c r).card) := by
  constructor
  · intro C h c hc p q hp
    exact density_lower_eventual C ((identifying_ordinary C).mpr h) c hc p q hp
  · obtain ⟨C,hC,hU⟩ := density_upper_witness
    exact ⟨C,(identifying_ordinary C).mp hC,hU⟩

/-- An explicit mathematical negative control for a stronger claimed lower bound. -/
theorem not_stronger_lower :
    ¬ (∀ C : V → Bool, OrdinaryIdentifying C → ∀ c : V, valid c →
       ∀ p q : Nat, 30*p<12*q →
         ∃ R, ∀ r≥R, p*(ball c r).card<q*codeCount C (ball c r)) := by
  intro h
  obtain ⟨C,hC,hU⟩ := density_upper_witness
  let c : V := ⟨0,0,0,0⟩
  have hc : valid c := by decide
  obtain ⟨R1,h1⟩ := h C ((identifying_ordinary C).mp hC) c hc 23 60 (by decide)
  obtain ⟨R2,h2⟩ := hU c hc 23 60 (by decide)
  have e1 := h1 (max R1 R2) (le_max_left _ _)
  have e2 := h2 (max R1 R2) (le_max_right _ _)
  omega

#print axioms exact_density
#print axioms not_stronger_lower
end RhombIntegrated

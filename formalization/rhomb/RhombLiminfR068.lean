import RhombAnnulusR061
import RhombBallRegionR051
import RhombPeriodDensityR062
import Mathlib.Tactic.Ring
namespace RhombIntegrated
open RhombRows

/-- The uniform annulus estimate upgrades the lower bound from limsup
    to liminf, about every valid centre, without assuming periodicity. -/
theorem density_lower_eventual (C : V → Bool) (h : Identifying C)
    (c : V) (hc : valid c) (p q : Nat) (hlt : 30*p < 11*q) :
    ∃ R, ∀ r≥R, p*(ball c r).card < q*codeCount C (ball c r) := by
  obtain ⟨R,hR⟩ := annulus_eventually_small c hc 6 (143*q)
  refine ⟨R+6,?_⟩
  intro r hr
  let t := r-6
  have ht : R ≤ t := by dsimp [t]; omega
  have et : t+6=r := by dsimp [t]; omega
  have hb := graph_ball_boundary C h c hc t
  have hs := hR t ht
  rw [et] at hb hs
  let N := (ball c r).card
  let cc := codeCount C (ball c r)
  let delta := ((ball c r) \ ball c t).card
  have hb' : 11*N ≤ 30*cc+143*delta := by exact_mod_cast hb
  have hs' : 143*q*delta < N := by
    exact lt_of_lt_of_le hs (Finset.card_le_card (by
      have hh := ball_mono c t 6
      rw [et] at hh
      exact hh))
  have h1 : 11*q*N ≤ 30*q*cc+143*q*delta := by
    calc
      _ = q*(11*N) := by ring
      _ ≤ q*(30*cc+143*delta) := Nat.mul_le_mul_left q hb'
      _ = _ := by ring
  have h2 : 30*p*N+N ≤ 11*q*N := by
    calc
      _ = (30*p+1)*N := by ring
      _ ≤ _ := Nat.mul_le_mul_right N (show 30*p+1≤11*q by omega)
      _ = _ := by ring
  have e1 : 30*p*N=30*(p*N) := by ring
  have e2 : 30*q*cc=30*(q*cc) := by ring
  rw [e2] at h1
  rw [e1] at h2
  change p*N < q*cc
  omega

/-- Both rational one-sided eventual bounds, on the same coordinate graph. -/
theorem exact_density_translated :
    (∀ C : V → Bool, Identifying C → ∀ c : V, valid c →
       ∀ p q : Nat, 30*p<11*q →
         ∃ R, ∀ r≥R, p*(ball c r).card<q*codeCount C (ball c r)) ∧
    (∃ C : V → Bool, Identifying C ∧ ∀ c : V, valid c → ∀ p q : Nat, 11*q<30*p →
        ∃ R, ∀ r≥R, q*codeCount C (ball c r)<p*(ball c r).card) :=
  ⟨density_lower_eventual,density_upper_witness⟩

#print axioms density_lower_eventual
#print axioms exact_density_translated
end RhombIntegrated

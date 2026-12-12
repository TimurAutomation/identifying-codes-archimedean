import RhombExpansionR066
import RhombUpperR054
namespace RhombIntegrated
open RhombRows
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- Standard domination and separation without redundant translation parameters. -/
def OrdinaryIdentifying (C : V → Bool) : Prop :=
  (∀ v : V, valid v → (hood v).any C = true) ∧
  (∀ v w : V, valid v → valid w → v ≠ w → (diff v w).any C = true)

theorem identifying_ordinary (C : V → Bool) : Identifying C ↔ OrdinaryIdentifying C := by
  constructor
  · intro h
    have hz (v : V) : shift 0 0 v = v := by cases v; simp [shift]
    exact ⟨fun v hv => by simpa only [hz] using h.1 0 0 v hv,
      fun v w hv hw hn => by simpa only [hz] using h.2 0 0 v w hv hw hn⟩
  · intro h
    constructor
    · intro a b v hv
      have hv' : valid (shift a b v) := hv
      obtain ⟨u,hu,he⟩ := List.any_eq_true.mp (h.1 _ hv')
      let t := shift (-a) (-b) u
      have et : shift a b t = u := by
        dsimp [t]
        rw [shift_shift_ball]
        cases u
        simp [shift]
      apply List.any_eq_true.mpr
      refine ⟨t,?_,?_⟩
      · apply (shift_mem_hood_iff a b v t).1
        rwa [et]
      · rwa [et]
    · intro a b v w hv hw hn
      have hv' : valid (shift a b v) := hv
      have hw' : valid (shift a b w) := hw
      have hn' : shift a b v ≠ shift a b w := fun e => hn (shift_inj a b e)
      obtain ⟨u,hu,he⟩ := List.any_eq_true.mp (h.2 _ _ hv' hw' hn')
      let t := shift (-a) (-b) u
      have et : shift a b t = u := by
        dsimp [t]
        rw [shift_shift_ball]
        cases u
        simp [shift]
      apply List.any_eq_true.mpr
      refine ⟨t,?_,?_⟩
      · apply (shift_mem_diff_iff a b v w t).1
        rwa [et]
      · rwa [et]
#print axioms identifying_ordinary
end RhombIntegrated

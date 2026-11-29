import RhombPathsR051
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Prod
namespace RhombIntegrated
open RhombRows

theorem offset_bounds (s k : Nat) (hs : s<2) (hk : k<3) (u : V)
    (hu : u ∈ offsets s k) :
    valid u ∧ -1 ≤ u.x ∧ u.x ≤ 1 ∧ -1 ≤ u.y ∧ u.y ≤ 1 := by
  have es : s=0 ∨ s=1 := by omega
  have ek : k=0 ∨ k=1 ∨ k=2 := by omega
  rcases es with rfl|rfl <;> rcases ek with rfl|rfl|rfl <;>
    simp [offsets] at hu <;>
    rcases hu with rfl|rfl|rfl|rfl <;> decide

theorem hood_bounds (v w : V) (hv : valid v) (hw : w ∈ hood v) :
    valid w ∧ v.x-1 ≤ w.x ∧ w.x ≤ v.x+1 ∧ v.y-1 ≤ w.y ∧ w.y ≤ v.y+1 := by
  rcases List.mem_cons.mp hw with rfl|hm
  · exact ⟨hv,by omega,by omega,by omega,by omega⟩
  · obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hm
    have e := offset_bounds v.s v.k hv.1 hv.2 u hu
    simp only [shift,valid] at e ⊢
    omega

theorem ball_bounds (c w : V) (r : Nat) (hc : valid c) (hw : w ∈ ball c r) :
    valid w ∧ c.x-(r:Int) ≤ w.x ∧ w.x ≤ c.x+(r:Int) ∧
       c.y-(r:Int) ≤ w.y ∧ w.y ≤ c.y+(r:Int) := by
  induction r generalizing w with
  | zero =>
    have e : w = c := by simpa [ball] using hw
    subst w
    simp [hc]
  | succ r ih =>
    obtain ⟨v,hv,he⟩ := (mem_ball_succ c w r).1 hw
    have h := ih v hv
    have b := hood_bounds v w h.1 he
    exact ⟨b.1,by omega,by omega,by omega,by omega⟩

theorem near_mem_ball (v w : V) (hv : valid v) (hw : valid w)
    (h : (w.x=v.x ∧ w.y=v.y) ∨ (w.x=v.x+1 ∧ w.y=v.y) ∨
         (w.x=v.x-1 ∧ w.y=v.y) ∨ (w.x=v.x ∧ w.y=v.y+1) ∨
         (w.x=v.x ∧ w.y=v.y-1)) :
    w ∈ ball v 6 := by
  let s : Fin 2 := ⟨v.s,hv.1⟩
  let k : Fin 3 := ⟨v.k,hv.2⟩
  let t : Fin 2 := ⟨w.s,hw.1⟩
  let l : Fin 3 := ⟨w.k,hw.2⟩
  have eqv : shift v.x v.y (origin s k) = v := by
    cases v
    simp [shift,origin,s,k]
  have gen (d : Fin 5) (eqw : shift v.x v.y (localTarget d t l) = w) :
      w ∈ ball v 6 := by
    have e := shift_mem_ball v.x v.y (origin s k) (localTarget d t l) 6
      (local_paths s k d t l)
    rw [eqv,eqw] at e
    exact e
  rcases h with h|h|h|h|h
  · apply gen 0
    cases w
    simp at h
    simp [localTarget,shift,t,l] <;> omega
  · apply gen 1
    cases w
    simp at h
    simp [localTarget,shift,t,l] <;> omega
  · apply gen 2
    cases w
    simp at h
    simp [localTarget,shift,t,l] <;> omega
  · apply gen 3
    cases w
    simp at h
    simp [localTarget,shift,t,l] <;> omega
  · apply gen 4
    cases w
    simp at h
    simp [localTarget,shift,t,l] <;> omega

def coord (c : V) (r : Nat) (v : V) : Nat × Nat × Nat × Nat :=
    ((v.x-c.x+r).toNat,(v.y-c.y+r).toNat,v.s,v.k)

theorem ball_card_bound (c : V) (hc : valid c) (r : Nat) :
    (ball c r).card ≤ 6*(2*r+1)^2 := by
  let P := (Finset.range (2*r+1)) ×ˢ ((Finset.range (2*r+1)) ×ˢ ((Finset.range 2) ×ˢ (Finset.range 3)))
  have hm : Set.MapsTo (coord c r) (ball c r : Set V) (P : Set (Nat × Nat × Nat × Nat)) := by
    intro v hv
    have e := ball_bounds c v r hc hv
    change coord c r v ∈ P
    simp only [P,coord,Finset.mem_product,Finset.mem_range]
    exact ⟨by omega,by omega,e.1.1,e.1.2⟩
  have hi : Set.InjOn (coord c r) (ball c r : Set V) := by
    intro v hv w hw he
    have ev := ball_bounds c v r hc hv
    have ew := ball_bounds c w r hc hw
    simp only [coord,Prod.mk.injEq] at he
    have hx : v.x=w.x := by omega
    have hy : v.y=w.y := by omega
    cases v
    cases w
    simp_all
  have h := Finset.card_le_card_of_injOn (coord c r) hm hi
  simp only [P,Finset.card_product,Finset.card_range] at h
  calc
    _ ≤ (2*r+1)*((2*r+1)*(2*3)) := h
    _ = _ := by ring

#print axioms hood_bounds
#print axioms ball_bounds
#print axioms near_mem_ball
#print axioms ball_card_bound
end RhombIntegrated

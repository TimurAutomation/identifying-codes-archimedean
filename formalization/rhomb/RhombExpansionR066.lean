import RhombGraph
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace RhombExpansion
open RhombRows

/-- Corners of the unit triangular tiling in its integral sixty-degree basis. -/
def corners (x y : Int) (s : Nat) : List (Int × Int) :=
  if s=0 then [(x,y),(x+1,y),(x,y+1)]
  else [(x+1,y+1),(x+1,y),(x,y+1)]

/-- The label of a flag is the corner of its original triangular face. -/
def corner (v : V) : Int × Int :=
  ((corners v.x v.y v.s)[v.k]!)

def sameFace (v w : V) : Prop :=
  v.x=w.x ∧ v.y=w.y ∧ v.s=w.s

/-- Two distinct contracted triangles are linked across an original common edge,
    at its common original corner.  Within a triangle all three corners join. -/
def FlagAdjacent (v w : V) : Prop :=
  v ≠ w ∧ (sameFace v w ∨
    (¬sameFace v w ∧ corner v = corner w ∧
      ∃ a : Int × Int, a ∈ corners v.x v.y v.s ∧
        a ∈ corners w.x w.y w.s ∧ a ≠ corner v))

theorem hood_iff_flag (v w : V) (hv : valid v) (hw : valid w) :
    w ∈ hood v ↔ w = v ∨ FlagAdjacent v w := by
  obtain ⟨x,y,s,k⟩ := v
  obtain ⟨a,b,t,l⟩ := w
  simp only [valid] at hv hw
  have hs : s=0 ∨ s=1 := by omega
  have hk : k=0 ∨ k=1 ∨ k=2 := by omega
  have ht : t=0 ∨ t=1 := by omega
  have hl : l=0 ∨ l=1 ∨ l=2 := by omega
  rcases hs with rfl|rfl <;> rcases hk with rfl|rfl|rfl <;>
    rcases ht with rfl|rfl <;> rcases hl with rfl|rfl|rfl <;>
    simp [hood,offsets,shift,FlagAdjacent,sameFace,corner,corners,List.mem_cons,
      V.mk.injEq,Prod.mk.injEq,or_assoc] <;> omega

/-- Every label is a corner of its original triangle; distinct labels in
    the same face represent distinct corners. -/
theorem corner_mem (v : V) (hv : valid v) : corner v ∈ corners v.x v.y v.s := by
  obtain ⟨x,y,s,k⟩ := v
  simp only [valid] at hv
  have hs : s=0 ∨ s=1 := by omega
  have hk : k=0 ∨ k=1 ∨ k=2 := by omega
  rcases hs with rfl|rfl <;> rcases hk with rfl|rfl|rfl <;>
    simp [corner,corners]

theorem corner_injective_face (v w : V) (hv : valid v) (hw : valid w)
    (hf : sameFace v w) (hc : corner v = corner w) : v=w := by
  obtain ⟨x,y,s,k⟩ := v
  obtain ⟨a,b,t,l⟩ := w
  simp [sameFace] at hf
  obtain ⟨rfl,rfl,rfl⟩ := hf
  simp only [valid] at hv hw
  have hs : s=0 ∨ s=1 := by omega
  have hk : k=0 ∨ k=1 ∨ k=2 := by omega
  have hl : l=0 ∨ l=1 ∨ l=2 := by omega
  rcases hs with rfl|rfl <;> rcases hk with rfl|rfl|rfl <;>
    rcases hl with rfl|rfl|rfl <;>
    simp [corner,corners,Prod.mk.injEq] at hc <;> first | rfl | omega
  all_goals rfl

#print axioms hood_iff_flag
#print axioms corner_mem
#print axioms corner_injective_face
end RhombExpansion

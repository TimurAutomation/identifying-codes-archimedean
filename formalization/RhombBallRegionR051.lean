import RhombGrowthR050
namespace RhombIntegrated
open RhombRows
open scoped BigOperators

def cellOf (v : V) : Cell := (v.x,v.y)
def cells (B : Finset V) : Finset Cell := B.image cellOf
def labels : Finset (Nat × Nat) := Finset.range 2 ×ˢ Finset.range 3
def mkVertex (p : Cell × (Nat × Nat)) : V := ⟨p.1.1,p.1.2,p.2.1,p.2.2⟩
theorem mkVertex_inj : Function.Injective mkVertex := by
  intro p q h
  have e := congrArg (fun v => (cellOf v,(v.s,v.k))) h
  exact e
def fill (A : Finset Cell) : Finset V := (A ×ˢ labels).image mkVertex
theorem mem_fill (A : Finset Cell) (v : V) :
    v ∈ fill A ↔ cellOf v ∈ A ∧ valid v := by
  constructor
  · intro h
    obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp h
    have e := Finset.mem_product.mp hp
    exact ⟨e.1,by simpa [labels,valid,mkVertex] using e.2⟩
  · intro h
    apply Finset.mem_image.mpr
    refine ⟨(cellOf v,(v.s,v.k)),?_,?_⟩
    · exact Finset.mem_product.mpr ⟨h.1,by simpa [labels,valid] using h.2⟩
    · cases v; rfl

theorem fill_card (A : Finset Cell) : (fill A).card = 6*A.card := by
  unfold fill
  rw [Finset.card_image_of_injective _ mkVertex_inj]
  simp [labels,Finset.card_product, Nat.mul_comm]

def codeCount (C : V → Bool) (B : Finset V) : Nat := (B.filter (fun v => C v = true)).card
theorem codeCount_mono (C : V → Bool) (A B : Finset V) (h : A ⊆ B) :
    codeCount C A ≤ codeCount C B := by
  apply Finset.card_le_card
  intro v hv
  exact Finset.mem_filter.mpr ⟨h (Finset.mem_filter.mp hv).1,(Finset.mem_filter.mp hv).2⟩

theorem codeCount_sum (C : V → Bool) (B : Finset V) :
    (codeCount C B : Int) = ∑ v ∈ B, (if C v then (1:Int) else 0) := by
  rw [← Finset.sum_filter]
  simp [codeCount]

theorem fill_code_count (C : V → Bool) (A : Finset Cell) :
    (codeCount C (fill A) : Int) = ∑ v ∈ A, countCell C v.1 v.2 := by
  rw [codeCount_sum]
  unfold fill
  rw [Finset.sum_image (fun x _ y _ e => mkVertex_inj e),Finset.sum_product]
  apply Finset.sum_congr rfl
  intro v hv
  unfold labels
  rw [Finset.sum_product]
  simp [Finset.sum_range_succ,mkVertex,countCell,countTri] <;> rfl

theorem ball_mono (c : V) (r k : Nat) : ball c r ⊆ ball c (r+k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    exact Finset.Subset.trans ih (ball_step c (r+k))

theorem cells_mono (A B : Finset V) (h : A ⊆ B) : cells A ⊆ cells B :=
  Finset.image_subset_image h

theorem fill_ball_bounds (c : V) (hc : valid c) (r : Nat) :
    ball c r ⊆ fill (cells (ball c r)) ∧
      fill (cells (ball c r)) ⊆ ball c (r+6) := by
  constructor
  · intro v hv
    apply (mem_fill _ _).2
    exact ⟨Finset.mem_image.mpr ⟨v,hv,rfl⟩,(ball_bounds c v r hc hv).1⟩
  · intro w hw
    have h := (mem_fill _ _).1 hw
    obtain ⟨v,hv,he⟩ := Finset.mem_image.mp h.1
    have hh := Prod.mk.injEq v.x v.y w.x w.y
    have e : v.x=w.x ∧ v.y=w.y := by simpa [cellOf] using he
    exact ball_add c v w r 6 hv (near_mem_ball v w (ball_bounds c v r hc hv).1 h.2
      (Or.inl ⟨e.1.symm,e.2.symm⟩))

theorem shifted_cell_in_ball (c : V) (hc : valid c) (r : Nat) (a : Cell)
    (ha : a ∈ cells (ball c r)) :
    east a ∈ cells (ball c (r+6)) ∧ north a ∈ cells (ball c (r+6)) := by
  obtain ⟨v,hv,rfl⟩ := Finset.mem_image.mp ha
  constructor
  · let w : V := ⟨v.x+1,v.y,0,0⟩
    have hw : w ∈ ball v 6 := near_mem_ball v w (ball_bounds c v r hc hv).1
      (by simp [valid,w]) (Or.inr (Or.inl ⟨rfl,rfl⟩))
    exact Finset.mem_image.mpr ⟨w,ball_add c v w r 6 hv hw,rfl⟩
  · let w : V := ⟨v.x,v.y+1,0,0⟩
    have hw : w ∈ ball v 6 := near_mem_ball v w (ball_bounds c v r hc hv).1
      (by simp [valid,w]) (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl,rfl⟩))))
    exact Finset.mem_image.mpr ⟨w,ball_add c v w r 6 hv hw,rfl⟩

theorem cut_bound (A B : Finset Cell) (f : Cell → Cell) (hf : Function.Injective f)
    (h : ∀ v ∈ A, f v ∈ B) :
    cutSize A f ≤ 2*(B \ A).card := by
  let I := A.filter (fun v => f v ∈ A)
  let J := I.image f
  have hi : I ⊆ A := Finset.filter_subset _ _
  have hj : J ⊆ A := by
    intro v hv
    obtain ⟨w,hw,rfl⟩ := Finset.mem_image.mp hv
    exact (Finset.mem_filter.mp hw).2
  have ci := Finset.card_sdiff_of_subset hi
  have cj := Finset.card_sdiff_of_subset hj
  have cJ : J.card = I.card := Finset.card_image_of_injective _ hf
  have hm : Set.MapsTo f ((A \ I : Finset Cell) : Set Cell) ((B \ A : Finset Cell) : Set Cell) := by
    intro v hv
    have e := Finset.mem_sdiff.mp hv
    apply Finset.mem_sdiff.mpr
    exact ⟨h v e.1,fun hh => e.2 (Finset.mem_filter.mpr ⟨e.1,hh⟩)⟩
  have hc := Finset.card_le_card_of_injOn f hm (fun _ _ _ _ e => hf e)
  unfold cutSize
  change (A \ J).card + (A \ I).card ≤ _
  omega

theorem cell_diff_bound (A B : Finset V) :
    (cells B \ cells A).card ≤ (B \ A).card := by
  have hs : cells B \ cells A ⊆ (B \ A).image cellOf := by
    intro v hv
    have e := Finset.mem_sdiff.mp hv
    obtain ⟨w,hw,rfl⟩ := Finset.mem_image.mp e.1
    exact Finset.mem_image.mpr ⟨w,Finset.mem_sdiff.mpr
      ⟨hw,fun ha => e.2 (Finset.mem_image.mpr ⟨w,ha,rfl⟩)⟩,rfl⟩
  exact le_trans (Finset.card_le_card hs) Finset.card_image_le

theorem graph_ball_boundary (C : V → Bool) (h : Identifying C) (c : V)
    (hc : valid c) (r : Nat) :
    11*((ball c (r+6)).card : Int) ≤ 30*(codeCount C (ball c (r+6)) : Int) +
      143*(((ball c (r+6)) \ ball c r).card : Int) := by
  let A := cells (ball c r)
  let B := cells (ball c (r+6))
  have hregion := code_region C h A
  have hf := fill_ball_bounds c hc r
  have hcard := Finset.card_le_card hf.1
  rw [fill_card] at hcard
  have hcode := codeCount_mono C _ _ hf.2
  have hs := fill_code_count C A
  have he := cut_bound A B east east_inj (fun v hv => (shifted_cell_in_ball c hc r v hv).1)
  have hn := cut_bound A B north north_inj (fun v hv => (shifted_cell_in_ball c hc r v hv).2)
  have hdiff := cell_diff_bound (ball c r) (ball c (r+6))
  have hsub := Finset.card_sdiff_of_subset (ball_mono c r 6)
  have hcard' : (ball c r).card ≤ 6*A.card := hcard
  have hdiff' : (B \ A).card ≤ ((ball c (r+6)) \ ball c r).card := hdiff
  have hreg : 132*(A.card : Int) ≤ 60*(codeCount C (fill A) : Int) +
      66*((cutSize A east + cutSize A north : Nat) : Int) := by
    rw [hs]
    exact hregion
  have hcode' : codeCount C (fill A) ≤ codeCount C (ball c (r+6)) := hcode
  dsimp only [A,B] at hreg hcode' hcard' he hn hdiff'
  push_cast at hreg
  omega

#print axioms fill_code_count
#print axioms cut_bound
#print axioms graph_ball_boundary
end RhombIntegrated

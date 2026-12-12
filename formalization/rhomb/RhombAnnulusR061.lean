import RhombMetricR060
import RhombBallBasics
namespace RhombIntegrated
open RhombRows
open scoped BigOperators
set_option maxHeartbeats 1000000
set_option maxRecDepth 10000

def facetCoord (d : Fin 6) (c w : V) : Int :=
  facetX d*(w.x-c.x)+facetY d*(w.y-c.y)
def crossCoord (d : Fin 6) (c w : V) : Int :=
  if d.val=1 ∨ d.val=4 then w.x-c.x else w.y-c.y

theorem facet_coord_bounds (d : Fin 6) (c w : V) (m : Nat)
    (h : HexBound m (w.x-c.x) (w.y-c.y)) :
    -(m:Int) ≤ facetCoord d c w ∧ facetCoord d c w ≤ m ∧
    -(m:Int) ≤ crossCoord d c w ∧ crossCoord d c w ≤ m := by
  unfold HexBound at h
  fin_cases d <;> simp [facetCoord,crossCoord,facetX,facetY] <;> omega

theorem hex_not_bound (c w : V) (n : Nat)
    (h : ¬ HexBound n (w.x-c.x) (w.y-c.y)) :
    ∃ d : Fin 6, (n:Int) < facetCoord d c w := by
  by_contra! hbad
  have a := hbad 0
  have b := hbad 1
  have e := hbad 2
  have f := hbad 3
  have g := hbad 4
  have j := hbad 5
  simp [facetCoord,facetX,facetY] at a b e f g j
  apply h
  unfold HexBound
  omega

theorem hex_bound_mono (n m : Nat) (x y : Int) (h : HexBound n x y) (hn : n≤m) :
    HexBound m x y := by
  unfold HexBound at *
  omega

def stripIndex (d : Fin 6) (c : V) (n m : Nat) (w : V) : Nat × Nat × Nat × Nat :=
    ((facetCoord d c w-n-1).toNat,(crossCoord d c w+m).toNat,w.s,w.k)

theorem strip_card (B : Finset V) (c : V) (n m : Nat) (d : Fin 6)
    (h : ∀ w ∈ B, valid w ∧ HexBound m (w.x-c.x) (w.y-c.y) ∧ (n:Int)<facetCoord d c w) :
    B.card ≤ 6*(m-n)*(2*m+1) := by
  let P := (Finset.range (m-n)) ×ˢ ((Finset.range (2*m+1)) ×ˢ ((Finset.range 2) ×ˢ (Finset.range 3)))
  have hm : Set.MapsTo (stripIndex d c n m) (B : Set V) (P : Set (Nat × Nat × Nat × Nat)) := by
    intro w hw
    have e := h w hw
    have b := facet_coord_bounds d c w m e.2.1
    change stripIndex d c n m w ∈ P
    simp only [P,stripIndex,Finset.mem_product,Finset.mem_range]
    exact ⟨by omega,by omega,e.1.1,e.1.2⟩
  have hi : Set.InjOn (stripIndex d c n m) (B : Set V) := by
    intro v hv w hw he
    have ev := h v hv
    have ew := h w hw
    have bv := facet_coord_bounds d c v m ev.2.1
    have bw := facet_coord_bounds d c w m ew.2.1
    simp only [stripIndex,Prod.mk.injEq] at he
    have ha : facetCoord d c v = facetCoord d c w := by omega
    have hb : crossCoord d c v = crossCoord d c w := by omega
    have xy : v.x=w.x ∧ v.y=w.y := by
      fin_cases d <;> simp [facetCoord,crossCoord,facetX,facetY] at ha hb <;> omega
    cases v
    cases w
    simp_all
  have e := Finset.card_le_card_of_injOn (stripIndex d c n m) hm hi
  simp only [P,Finset.card_product,Finset.card_range] at e
  calc
    _ ≤ (m-n)*((2*m+1)*(2*3)) := e
    _ = _ := by ring

theorem shell_card (B : Finset V) (c : V) (n m : Nat)
    (h : ∀ w ∈ B, valid w ∧ HexBound m (w.x-c.x) (w.y-c.y) ∧
        ¬ HexBound n (w.x-c.x) (w.y-c.y)) :
    B.card ≤ 36*(m-n)*(2*m+1) := by
  let S (d : Fin 6) := B.filter (fun w => (n:Int)<facetCoord d c w)
  let U : Finset (Fin 6) := Finset.univ
  have hs : B ⊆ U.biUnion S := by
    intro w hw
    obtain ⟨d,hd⟩ := hex_not_bound c w n (h w hw).2.2
    exact Finset.mem_biUnion.mpr ⟨d,Finset.mem_univ _,Finset.mem_filter.mpr ⟨hw,hd⟩⟩
  have hcard (d : Fin 6) : (S d).card ≤ 6*(m-n)*(2*m+1) := by
    apply strip_card (S d) c n m d
    intro w hw
    have b := Finset.mem_filter.mp hw
    exact ⟨(h w b.1).1,(h w b.1).2.1,b.2⟩
  calc
    B.card ≤ (U.biUnion S).card := Finset.card_le_card hs
    _ ≤ ∑ d ∈ U, (S d).card := Finset.card_biUnion_le
    _ ≤ ∑ _d ∈ U, 6*(m-n)*(2*m+1) := Finset.sum_le_sum (fun d _ => hcard d)
    _ = _ := by simp [U]; ring

theorem inner_card (c : V) (hc : valid c) (n : Nat) :
    (n+1)^2 ≤ (ball c (3*n+12)).card := by
  let P := (Finset.range (n+1)) ×ˢ (Finset.range (n+1))
  let f (z : Nat × Nat) : V := shift (c.x+z.1) (c.y-z.2) baseVertex
  have hm : Set.MapsTo f (P : Set (Nat × Nat)) (ball c (3*n+12) : Set V) := by
    intro z hz
    have h : z.1 < n+1 ∧ z.2 < n+1 := by
      simpa [P,Finset.mem_product,Finset.mem_range] using hz
    apply hex_inner c (f z) n hc
    · simp [f,shift,baseVertex,valid]
    · simp [HexBound,f,shift,baseVertex]
      omega
  have hi : Set.InjOn f (P : Set (Nat × Nat)) := by
    intro z _ w _ h
    have hx := congrArg V.x h
    have hy := congrArg V.y h
    simp [f,shift,baseVertex] at hx hy
    exact Prod.ext (by omega) (by omega)
  have e := Finset.card_le_card_of_injOn f hm hi
  simpa [P,Finset.card_product,pow_two] using e

theorem annulus_linear (c : V) (hc : valid c) (r d : Nat) (hr : 12 ≤ r) :
    ((ball c (r+d)) \ ball c r).card ≤ 36*(d+6)*(2*(r/3-4+(d+6))+1) := by
  let n := r/3-4
  let m := n+(d+6)
  have hinner : 3*n+12 ≤ r := by dsimp [n]; omega
  have houter : (r+d)/3+1 ≤ m := by dsimp [m,n]; omega
  have e := shell_card ((ball c (r+d)) \ ball c r) c n m (by
    intro w hw
    have hb := Finset.mem_sdiff.mp hw
    have hv := (ball_bounds c w (r+d) hc hb.1).1
    refine ⟨hv,hex_bound_mono _ _ _ _ (hex_outer c w (r+d) hc hb.1) houter,?_⟩
    intro h
    have h' := hex_inner c w n hc hv h
    have hh := ball_mono c (3*n+12) (r-(3*n+12)) h'
    have eq : 3*n+12+(r-(3*n+12))=r := by omega
    rw [eq] at hh
    exact hb.2 hh)
  have ee : m-n=d+6 := by dsimp [m]; omega
  rw [ee] at e
  exact e

theorem annulus_eventually_small (c : V) (hc : valid c) (d E : Nat) :
    ∃ R : Nat, ∀ r ≥ R, E*((ball c (r+d) \ ball c r).card) < (ball c r).card := by
  let k := d+6
  let K := 36*k*(2*k+3)
  use 3*(E*K+4)
  intro r hr
  let n := r/3-4
  have hr' : 12 ≤ r := by omega
  have hn : E*K ≤ n := by dsimp [n]; omega
  have hnr : 3*n+12 ≤ r := by dsimp [n]; omega
  have e := annulus_linear c hc r d hr'
  change ((ball c (r+d)) \ ball c r).card ≤ 36*k*(2*(n+k)+1) at e
  have hlin : 2*(n+k)+1 ≤ (2*k+3)*(n+1) := by
    have e' := Nat.mul_le_mul_right n (show 2≤2*k+3 by omega)
    simp only [Nat.mul_add, Nat.mul_one]
    omega
  have hlin' := Nat.mul_le_mul_left (36*k) hlin
  have hbound : ((ball c (r+d)) \ ball c r).card ≤ K*(n+1) := by
    calc
      _ ≤ 36*k*(2*(n+k)+1) := e
      _ ≤ 36*k*((2*k+3)*(n+1)) := hlin'
      _ = K*(n+1) := by dsimp [K]; ring
  have hp : E*K*(n+1) < (n+1)^2 := by
    rw [pow_two]
    exact Nat.mul_lt_mul_of_pos_right (by omega : E*K<n+1) (by omega)
  have he := Nat.mul_le_mul_left E hbound
  have hh : E*(K*(n+1)) = E*K*(n+1) := by ring
  rw [hh] at he
  have hsmall := lt_of_le_of_lt he hp
  have hc' := inner_card c hc n
  have hsub : ball c (3*n+12) ⊆ ball c r := by
    have e' := ball_mono c (3*n+12) (r-(3*n+12))
    have eq : 3*n+12+(r-(3*n+12))=r := by omega
    rwa [eq] at e'
  exact lt_of_lt_of_le hsmall (le_trans hc' (Finset.card_le_card hsub))

#print axioms inner_card
#print axioms annulus_linear
#print axioms annulus_eventually_small
end RhombIntegrated

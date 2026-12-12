import RhombAnnulusR061
import RhombUpperR054
namespace RhombIntegrated
open RhombRows
open scoped BigOperators
set_option maxHeartbeats 1000000
set_option maxRecDepth 10000

def baseTile : Finset V :=
  ((Finset.range 2) ×ˢ ((Finset.range 5) ×ˢ ((Finset.range 2) ×ˢ (Finset.range 3)))).image
    (fun p : Nat × Nat × Nat × Nat => ⟨p.1,p.2.1,p.2.2.1,p.2.2.2⟩)

theorem base_tile_card : baseTile.card = 60 := by decide

theorem base_tile_code_count : codeCount upperCode baseTile = 22 := by decide

theorem base_tile_mem (v : V) :
    v ∈ baseTile ↔ 0≤v.x ∧ v.x<2 ∧ 0≤v.y ∧ v.y<5 ∧ valid v := by
  unfold baseTile
  constructor
  · intro h
    obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp h
    simp only [Finset.mem_product,Finset.mem_range] at hp
    simp only [valid]
    omega
  · intro h
    refine Finset.mem_image.mpr ⟨(v.x.toNat,v.y.toNat,v.s,v.k),?_,?_⟩
    · simp only [Finset.mem_product,Finset.mem_range]
      unfold valid at h
      omega
    · have hx : (v.x.toNat:Int)=v.x := by omega
      have hy : (v.y.toNat:Int)=v.y := by omega
      cases v
      simp_all

def periodTile (a b : Int) : Finset V :=
  baseTile.image (shift (2*a) (5*b))

def periodIndex (v : V) : Int × Int := (v.x/2,v.y/5)

theorem period_tile_mem (v : V) (a b : Int) :
    v ∈ periodTile a b ↔ valid v ∧ v.x/2=a ∧ v.y/5=b := by
  unfold periodTile
  constructor
  · intro h
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp h
    have e := (base_tile_mem u).1 hu
    simp only [shift,valid] at e ⊢
    omega
  · intro h
    let u := shift (-2*a) (-5*b) v
    refine Finset.mem_image.mpr ⟨u,?_,?_⟩
    · apply (base_tile_mem u).2
      simp only [u,shift,valid] at h ⊢
      omega
    · cases v
      simp [u,shift]

theorem upper_period (a b : Int) (v : V) :
    upperCode (shift (2*a) (5*b) v) = upperCode v := by
  have ha : (2*a)%2=0 := by omega
  have hb : (5*b)%5=0 := by omega
  rw [upper_mod,ha,hb]
  cases v
  simp [shift]

theorem period_tile_card (a b : Int) : (periodTile a b).card=60 := by
  unfold periodTile
  rw [Finset.card_image_of_injective _ (shift_inj _ _)]
  exact base_tile_card

theorem period_tile_code_count (a b : Int) :
    codeCount upperCode (periodTile a b) = 22 := by
  unfold codeCount periodTile
  have e :
      (baseTile.image (shift (2*a) (5*b))).filter (fun v => upperCode v = true) =
      (baseTile.filter (fun v => upperCode v = true)).image (shift (2*a) (5*b)) := by
    ext v
    constructor
    · intro hv
      have h := Finset.mem_filter.mp hv
      obtain ⟨w,hw,rfl⟩ := Finset.mem_image.mp h.1
      refine Finset.mem_image.mpr ⟨w,Finset.mem_filter.mpr ⟨hw,?_⟩,rfl⟩
      simpa only [upper_period] using h.2
    · intro hv
      obtain ⟨w,hw,rfl⟩ := Finset.mem_image.mp hv
      have h := Finset.mem_filter.mp hw
      exact Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨w,h.1,rfl⟩,by simpa only [upper_period] using h.2⟩
  rw [e,Finset.card_image_of_injective _ (shift_inj _ _)]
  exact base_tile_code_count

theorem period_tile_disjoint (a b : Int × Int) (h : a≠b) :
    Disjoint (periodTile a.1 a.2) (periodTile b.1 b.2) := by
  rw [Finset.disjoint_left]
  intro v ha hb
  have ea := (period_tile_mem v a.1 a.2).1 ha
  have eb := (period_tile_mem v b.1 b.2).1 hb
  exact h (Prod.ext (by omega) (by omega))

def periodFill (B : Finset V) : Finset V :=
    (B.image periodIndex).biUnion (fun p => periodTile p.1 p.2)

theorem period_fill_balance (B : Finset V) :
    30*codeCount upperCode (periodFill B)=11*(periodFill B).card := by
  let I := B.image periodIndex
  let T (a : Int × Int) := periodTile a.1 a.2
  let S (a : Int × Int) := (T a).filter (fun v => upperCode v = true)
  have hd : (I : Set (Int × Int)).PairwiseDisjoint T := by
    intro a ha b hb hab
    exact period_tile_disjoint a b hab
  have hs : (I : Set (Int × Int)).PairwiseDisjoint S := by
    intro a ha b hb hab
    exact Disjoint.mono (Finset.filter_subset _ _) (Finset.filter_subset _ _) (period_tile_disjoint a b hab)
  have he : (I.biUnion T).filter (fun v => upperCode v = true) = I.biUnion S := by
    ext v
    constructor
    · intro h
      have e := Finset.mem_filter.mp h
      obtain ⟨a,ha,hv⟩ := Finset.mem_biUnion.mp e.1
      exact Finset.mem_biUnion.mpr ⟨a,ha,Finset.mem_filter.mpr ⟨hv,e.2⟩⟩
    · intro h
      obtain ⟨a,ha,hv⟩ := Finset.mem_biUnion.mp h
      have e := Finset.mem_filter.mp hv
      exact Finset.mem_filter.mpr ⟨Finset.mem_biUnion.mpr ⟨a,ha,e.1⟩,e.2⟩
  have hcard : (I.biUnion T).card = ∑ a ∈ I, (T a).card := Finset.card_biUnion hd
  have hcode : (I.biUnion S).card = ∑ a ∈ I, (S a).card := Finset.card_biUnion hs
  have hT (a : Int × Int) : (T a).card = 60 := period_tile_card _ _
  have hS (a : Int × Int) : (S a).card = 22 := period_tile_code_count _ _
  change 30*((I.biUnion T).filter (fun v => upperCode v = true)).card = 11*(I.biUnion T).card
  rw [he,hcard,hcode]
  simp [hT,hS]
  ring

theorem period_fill_ball_bounds (c : V) (hc : valid c) (r : Nat) :
    ball c r ⊆ periodFill (ball c r) ∧ periodFill (ball c r) ⊆ ball c (r+27) := by
  constructor
  · intro v hv
    apply Finset.mem_biUnion.mpr
    refine ⟨periodIndex v,Finset.mem_image.mpr ⟨v,hv,rfl⟩,?_⟩
    exact (period_tile_mem _ _ _).2 ⟨(ball_bounds c v r hc hv).1,rfl,rfl⟩
  · intro w hw
    obtain ⟨a,ha,hw'⟩ := Finset.mem_biUnion.mp hw
    obtain ⟨v,hv,he⟩ := Finset.mem_image.mp ha
    have ev := (ball_bounds c v r hc hv).1
    have ew := (period_tile_mem w a.1 a.2).1 hw'
    have h1 : v.x/2=a.1 ∧ v.y/5=a.2 := by
      exact ⟨congrArg Prod.fst he,congrArg Prod.snd he⟩
    have hn : HexBound 5 (w.x-v.x) (w.y-v.y) := by
      unfold HexBound
      omega
    have h' := hex_inner v w 5 ev ew.1 hn
    exact ball_add c v w r 27 hv h'

theorem graph_ball_upper_boundary (c : V) (hc : valid c) (r : Nat) :
    30*codeCount upperCode (ball c r) ≤ 11*(ball c (r+27)).card := by
  have h := period_fill_ball_bounds c hc r
  calc
    _ ≤ 30*codeCount upperCode (periodFill (ball c r)) :=
      Nat.mul_le_mul_left 30 (codeCount_mono _ _ _ h.1)
    _ = 11*(periodFill (ball c r)).card := period_fill_balance _
    _ ≤ _ := Nat.mul_le_mul_left 11 (Finset.card_le_card h.2)

/- For every rational p/q > 11/30, all sufficiently large graph balls
of the explicit periodic identifying code have density below p/q. -/
theorem density_upper_eventual (c : V) (hc : valid c) (p q : Nat) (hfrac : 11*q<30*p) :
    ∃ R, ∀ r ≥ R, q*codeCount upperCode (ball c r) < p*(ball c r).card := by
  obtain ⟨R,hR⟩ := annulus_eventually_small c hc 27 (11*q)
  refine ⟨R,?_⟩
  intro r hr
  let N := (ball c r).card
  let M := (ball c (r+27)).card
  let D := ((ball c (r+27)) \ ball c r).card
  let A := codeCount upperCode (ball c r)
  have hD : D = M-N := Finset.card_sdiff_of_subset (ball_mono c r 27)
  have hNM : N≤M := Finset.card_le_card (ball_mono c r 27)
  have hM : M=N+D := by omega
  have hb : 30*A ≤ 11*M := graph_ball_upper_boundary c hc r
  have hsmall : 11*q*D<N := hR r hr
  have h1 : 30*(q*A) ≤ (11*q)*N+(11*q)*D := by
    calc
      _ = q*(30*A) := by ring
      _ ≤ q*(11*M) := Nat.mul_le_mul_left q hb
      _ = _ := by rw [hM]; ring
  have h2 : (11*q)*N+N ≤ 30*(p*N) := by
    calc
      _ = (11*q+1)*N := by ring
      _ ≤ (30*p)*N := Nat.mul_le_mul_right N (by omega)
      _ = _ := by ring
  change q*A<p*N
  omega

theorem density_upper_witness :
    ∃ C : V → Bool, Identifying C ∧
      ∀ c : V, valid c → ∀ p q : Nat, 11*q<30*p →
        ∃ R, ∀ r ≥ R, q*codeCount C (ball c r) < p*(ball c r).card := by
  exact ⟨upperCode,upper_identifying,density_upper_eventual⟩

#print axioms base_tile_code_count
#print axioms period_fill_balance
#print axioms graph_ball_upper_boundary
#print axioms density_upper_eventual
#print axioms density_upper_witness
end RhombIntegrated

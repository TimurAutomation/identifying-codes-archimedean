import RhombGrowthR050
namespace RhombIntegrated
open RhombRows

/- All-radius metric comparison for the actual six-type incidence graph.
The hexagonal cell norm is max(|x|, |y|, |x+y|).
Six explicit facet potentials and six actual three-edge walks suffice. -/
set_option maxHeartbeats 1000000
set_option maxRecDepth 10000

def HexBound (n : Nat) (x y : Int) : Prop :=
  -(n:Int) ≤ x ∧ x ≤ n ∧ -(n:Int) ≤ y ∧ y ≤ n ∧
  -(n:Int) ≤ x+y ∧ x+y ≤ n

def facetX (d : Fin 6) : Int :=
  #[1,0,1,-1,0,-1][d.val]!
def facetY (d : Fin 6) : Int :=
  #[0,1,1,0,-1,-1][d.val]!
def facetPotential (d : Fin 6) (v : V) : Int :=
  (#[#[2,1,2,0,0,1],#[2,2,1,0,1,0],#[3,2,2,0,1,1],
     #[0,1,0,2,2,1],#[0,0,1,2,1,2],#[0,1,1,3,2,2]][d.val]!)[3*v.s+v.k]!

def facetHeight (d : Fin 6) (v : V) : Int :=
  3*(facetX d*v.x+facetY d*v.y)-facetPotential d v

theorem facet_shift (d : Fin 6) (a b : Int) (v : V) :
    facetHeight d (shift a b v) =
      facetHeight d v + 3*(facetX d*a+facetY d*b) := by
  simp only [facetHeight,shift,facetPotential]
  ring

theorem facet_potential_local : ∀ (d : Fin 6) (s : Fin 2) (k : Fin 3),
    0 ≤ facetPotential d (origin s k) ∧ facetPotential d (origin s k) ≤ 3 := by decide

theorem facet_potential_bound (d : Fin 6) (v : V) (hv : valid v) :
    0 ≤ facetPotential d v ∧ facetPotential d v ≤ 3 := by
  let s : Fin 2 := ⟨v.s,hv.1⟩
  let k : Fin 3 := ⟨v.k,hv.2⟩
  simpa [facetPotential,origin,s,k] using facet_potential_local d s k

theorem facet_step_local : ∀ (d : Fin 6) (s : Fin 2) (k : Fin 3),
    (offsets s k).all (fun w => decide (facetHeight d w ≤ facetHeight d (origin s k)+1)) = true := by decide

theorem facet_step (d : Fin 6) (v w : V) (hv : valid v) (hw : w ∈ hood v) :
    facetHeight d w ≤ facetHeight d v + 1 := by
  rcases List.mem_cons.mp hw with e|hm
  · subst w
    omega
  · obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hm
    let s : Fin 2 := ⟨v.s,hv.1⟩
    let k : Fin 3 := ⟨v.k,hv.2⟩
    have hu' : u ∈ offsets s k := hu
    have e := of_decide_eq_true (List.all_eq_true.mp (facet_step_local d s k) u hu')
    have ev : shift v.x v.y (origin s k) = v := by
      cases v
      simp [shift,origin,s,k]
    have he := facet_shift d v.x v.y (origin s k)
    rw [ev] at he
    rw [facet_shift]
    omega

theorem facet_ball (d : Fin 6) (c w : V) (r : Nat) (hc : valid c)
    (hw : w ∈ ball c r) : facetHeight d w ≤ facetHeight d c + r := by
  induction r generalizing w with
  | zero =>
    have e : w=c := by simpa [ball] using hw
    subst w
    simp
  | succ r ih =>
    obtain ⟨v,hv,he⟩ := (mem_ball_succ c w r).1 hw
    have a := ih v hv
    have b := facet_step d v w (ball_bounds c v r hc hv).1 he
    omega

theorem facet_coord_ball (d : Fin 6) (c w : V) (r : Nat) (hc : valid c)
    (hw : w ∈ ball c r) :
    3*(facetX d*(w.x-c.x)+facetY d*(w.y-c.y)) ≤ (r:Int)+3 := by
  have a := facet_ball d c w r hc hw
  have b := facet_potential_bound d c hc
  have e := facet_potential_bound d w (ball_bounds c w r hc hw).1
  unfold facetHeight at a
  have h : 3*(facetX d*(w.x-c.x)+facetY d*(w.y-c.y)) =
      3*(facetX d*w.x+facetY d*w.y)-3*(facetX d*c.x+facetY d*c.y) := by ring
  rw [h]
  omega

theorem hex_outer (c w : V) (r : Nat) (hc : valid c) (hw : w ∈ ball c r) :
    HexBound (r/3+1) (w.x-c.x) (w.y-c.y) := by
  have a := facet_coord_ball 0 c w r hc hw
  have b := facet_coord_ball 1 c w r hc hw
  have e := facet_coord_ball 2 c w r hc hw
  have f := facet_coord_ball 3 c w r hc hw
  have g := facet_coord_ball 4 c w r hc hw
  have j := facet_coord_ball 5 c w r hc hw
  simp [facetX,facetY] at a b e f g j
  unfold HexBound
  omega

def stepDirs : List (Int × Int) :=
  [(0,0),(1,0),(-1,0),(0,1),(0,-1),(1,-1),(-1,1)]

theorem hex_step (n : Nat) (x y : Int) (h : HexBound (n+1) x y) :
    ∃ dx dy : Int, (dx,dy) ∈ stepDirs ∧ HexBound n (x-dx) (y-dy) := by
  unfold HexBound at h
  by_cases hx : 0 < x
  · by_cases hy : y < 0
    · refine ⟨1,-1,by decide,?_⟩
      unfold HexBound
      omega
    · refine ⟨1,0,by decide,?_⟩
      unfold HexBound
      omega
  · by_cases hx' : x < 0
    · by_cases hy : 0 < y
      · refine ⟨-1,1,by decide,?_⟩
        unfold HexBound
        omega
      · refine ⟨-1,0,by decide,?_⟩
        unfold HexBound
        omega
    · by_cases hy : 0 < y
      · refine ⟨0,1,by decide,?_⟩
        unfold HexBound
        omega
      · by_cases hy' : y < 0
        · refine ⟨0,-1,by decide,?_⟩
          unfold HexBound
          omega
        · refine ⟨0,0,by decide,?_⟩
          unfold HexBound
          omega

def baseVertex : V := ⟨0,0,0,0⟩

theorem base_valid : valid baseVertex := by decide

theorem base_walk (dx dy : Int) (h : (dx,dy) ∈ stepDirs) :
    shift dx dy baseVertex ∈ ball baseVertex 3 := by
  simp [stepDirs] at h
  rcases h with h|h|h|h|h|h|h <;> rcases h with ⟨rfl,rfl⟩ <;> decide

theorem base_reach (n : Nat) (x y : Int) (h : HexBound n x y) :
    shift x y baseVertex ∈ ball baseVertex (3*n) := by
  induction n generalizing x y with
  | zero =>
    unfold HexBound at h
    have hx : x=0 := by omega
    have hy : y=0 := by omega
    subst x
    subst y
    decide
  | succ n ih =>
    obtain ⟨dx,dy,hd,hn⟩ := hex_step n x y h
    have a := ih (x-dx) (y-dy) hn
    have b := shift_mem_ball (x-dx) (y-dy) baseVertex (shift dx dy baseVertex) 3 (base_walk dx dy hd)
    rw [shift_shift_ball] at b
    have ex : x-dx+dx=x := by omega
    have ey : y-dy+dy=y := by omega
    rw [ex,ey] at b
    have e := ball_add baseVertex (shift (x-dx) (y-dy) baseVertex) (shift x y baseVertex) (3*n) 3 a b
    simpa [Nat.mul_succ] using e

theorem hex_inner (c w : V) (n : Nat) (hc : valid c) (hw : valid w)
    (h : HexBound n (w.x-c.x) (w.y-c.y)) : w ∈ ball c (3*n+12) := by
  let a := shift c.x c.y baseVertex
  let b := shift w.x w.y baseVertex
  have ha : valid a := by simp [a,valid,shift,baseVertex]
  have hb : valid b := by simp [b,valid,shift,baseVertex]
  have ca : a ∈ ball c 6 := near_mem_ball c a hc ha
    (Or.inl ⟨by simp [a,shift,baseVertex],by simp [a,shift,baseVertex]⟩)
  have ab := shift_mem_ball c.x c.y baseVertex
    (shift (w.x-c.x) (w.y-c.y) baseVertex) (3*n) (base_reach n _ _ h)
  rw [shift_shift_ball] at ab
  have ex : c.x+(w.x-c.x)=w.x := by omega
  have ey : c.y+(w.y-c.y)=w.y := by omega
  rw [ex,ey] at ab
  have bw : w ∈ ball b 6 := near_mem_ball b w hb hw
    (Or.inl ⟨by simp [b,shift,baseVertex],by simp [b,shift,baseVertex]⟩)
  have cb := ball_add c a b 6 (3*n) ca ab
  have cw := ball_add c b w (6+3*n) 6 cb bw
  have er : 6+3*n+6 = 3*n+12 := by omega
  rwa [er] at cw

#print axioms hex_outer
#print axioms hex_inner
end RhombIntegrated

import RhombUpperLocalR054
namespace RhombIntegrated
open RhombRows
set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem shift_inj (a b : Int) : Function.Injective (shift a b) := by
  intro v w h
  cases v
  cases w
  simp [shift] at h
  simp_all

theorem shift_mem_hood_iff (a b : Int) (v w : V) :
    shift a b w ∈ hood (shift a b v) ↔ w ∈ hood v := by
  rw [shift_hood]
  constructor
  · intro h
    obtain ⟨u,hu,he⟩ := List.mem_map.mp h
    exact shift_inj a b he ▸ hu
  · intro h
    exact List.mem_map.mpr ⟨w,h,rfl⟩

theorem mem_diff_iff (v w u : V) :
    u ∈ diff v w ↔ (u ∈ hood v ∧ u ∉ hood w) ∨ (u ∈ hood w ∧ u ∉ hood v) := by
  simp [diff]

theorem shift_mem_diff_iff (a b : Int) (v w u : V) :
    shift a b u ∈ diff (shift a b v) (shift a b w) ↔ u ∈ diff v w := by
  simp only [mem_diff_iff,shift_mem_hood_iff]

theorem upper_dom (x y : Int) (v : V) (hv : valid v) :
    (hood v).any (fun u => upperCode (shift x y u)) = true := by
  let s : Fin 2 := ⟨v.s,hv.1⟩
  let k : Fin 3 := ⟨v.k,hv.2⟩
  let a : Fin 2 := ⟨((x+v.x)%2).toNat,by omega⟩
  let b : Fin 5 := ⟨((y+v.y)%5).toNat,by omega⟩
  have ha : (a.val:Int)=(x+v.x)%2 := by dsimp [a]; omega
  have hb : (b.val:Int)=(y+v.y)%5 := by dsimp [b]; omega
  have ev : shift v.x v.y (origin s k) = v := by cases v; simp [shift,origin,s,k]
  obtain ⟨u,hu,he⟩ := List.any_eq_true.mp (upper_dom_local a b s k)
  rw [ha,hb,← upper_mod] at he
  apply List.any_eq_true.mpr
  refine ⟨shift v.x v.y u,?_,?_⟩
  · have hh := (shift_mem_hood_iff v.x v.y (origin s k) u).2 hu
    rwa [ev] at hh
  · rw [shift_shift_ball]
    exact he

theorem upper_identifying : Identifying upperCode := by
  constructor
  · exact upper_dom
  · intro x y v w hv hw hne
    by_cases hnear : -2 ≤ w.x-v.x ∧ w.x-v.x ≤ 2 ∧ -2 ≤ w.y-v.y ∧ w.y-v.y ≤ 2
    · let s : Fin 2 := ⟨v.s,hv.1⟩
      let k : Fin 3 := ⟨v.k,hv.2⟩
      let t : Fin 2 := ⟨w.s,hw.1⟩
      let l : Fin 3 := ⟨w.k,hw.2⟩
      let i : Fin 5 := ⟨(w.x-v.x+2).toNat,by omega⟩
      let j : Fin 5 := ⟨(w.y-v.y+2).toNat,by omega⟩
      let a : Fin 2 := ⟨((x+v.x)%2).toNat,by omega⟩
      let b : Fin 5 := ⟨((y+v.y)%5).toNat,by omega⟩
      have ha : (a.val:Int)=(x+v.x)%2 := by dsimp [a]; omega
      have hb : (b.val:Int)=(y+v.y)%5 := by dsimp [b]; omega
      have ei : (i.val:Int)-2=w.x-v.x := by dsimp [i]; omega
      have ej : (j.val:Int)-2=w.y-v.y := by dsimp [j]; omega
      have ev : shift v.x v.y (origin s k) = v := by cases v; simp [shift,origin,s,k]
      have ew : shift v.x v.y (target i j t l) = w := by
        simp only [target,shift,ei,ej,t,l]
        cases w
        simp
      have hn : origin s k ≠ target i j t l := by
        intro he
        apply hne
        rw [← ev,← ew,he]
      obtain ⟨u,hu,he⟩ := List.any_eq_true.mp (upper_sep_local a b s k i j t l hn)
      rw [ha,hb,← upper_mod] at he
      apply List.any_eq_true.mpr
      refine ⟨shift v.x v.y u,?_,?_⟩
      · have hh := (shift_mem_diff_iff v.x v.y (origin s k) (target i j t l) u).2 hu
        rwa [ev,ew] at hh
      · rw [shift_shift_ball]
        exact he
    · obtain ⟨u,hu,he⟩ := List.any_eq_true.mp (upper_dom x y v hv)
      have hn : u ∉ hood w := by
        intro hw'
        have h1 := hood_bounds v u hv hu
        have h2 := hood_bounds w u hw hw'
        exact hnear (by omega)
      exact List.any_eq_true.mpr ⟨u,(mem_diff_iff _ _ _).2 (Or.inl ⟨hu,hn⟩),he⟩

#print axioms upper_identifying
end RhombIntegrated

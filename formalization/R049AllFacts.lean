import R048NamedCertificate
set_option maxRecDepth 10000
set_option maxHeartbeats 30000
set_option profiler false
namespace RhombIntegrated
open RhombRows
theorem star0_fact (C : V → Bool) (h : Identifying C) (x y : Int) :
    66 ≤ 60*countTri C x y 0 + charge C 0 0 x y + charge C 1 0 x y + charge C 2 0 x y ∧
      charge C 0 0 x y ≤ 66 ∧ charge C 1 0 x y ≤ 66 ∧ charge C 2 0 x y ≤ 66 := by
  let z := up C x y
  have hz : z < 4096 := by
    have hb := encode_bound (fun v => C (shift x y v)) patch0
    have hs : 2^patch0.length = 4096 := by decide
    rw [hs] at hb
    exact hb
  have ha : allowed z starRows[0]! = true := patch_sound0 C h x y
  have he : star0Pred z = true := allRangePoint 4096 star0Pred star0_check z hz
  simp only [star0Pred, ha, Bool.not_true, Bool.false_or, Bool.and_eq_true, decide_eq_true_eq] at he
  have hp : pop3 z = countTri C x y 0 := he.1.1.trans (count_exact0 C x y)
  change 66 ≤ 60*countTri C x y 0 + tabs[0]![z]! + tabs[1]![z]! + tabs[2]![z]! ∧
      tabs[0]![z]! ≤ 66 ∧ tabs[1]![z]! ≤ 66 ∧ tabs[2]![z]! ≤ 66
  exact ⟨hp ▸ he.2, he.1.2⟩
#print axioms star0_fact

theorem star1_fact (C : V → Bool) (h : Identifying C) (x y : Int) :
    66 ≤ 60*countTri C x y 1 + charge C 0 1 x y + charge C 1 1 x y + charge C 2 1 x y ∧
      charge C 0 1 x y ≤ 66 ∧ charge C 1 1 x y ≤ 66 ∧ charge C 2 1 x y ≤ 66 := by
  let z := dn C x y
  have hz : z < 4096 := by
    have hb := encode_bound (fun v => C (shift x y v)) patch1
    have hs : 2^patch1.length = 4096 := by decide
    rw [hs] at hb
    exact hb
  have ha : allowed z starRows[1]! = true := patch_sound1 C h x y
  have he : star1Pred z = true := allRangePoint 4096 star1Pred star1_check z hz
  simp only [star1Pred, ha, Bool.not_true, Bool.false_or, Bool.and_eq_true, decide_eq_true_eq] at he
  have hp : pop3 z = countTri C x y 1 := he.1.1.trans (count_exact1 C x y)
  change 66 ≤ 60*countTri C x y 1 + tabs[3]![z]! + tabs[4]![z]! + tabs[5]![z]! ∧
      tabs[3]![z]! ≤ 66 ∧ tabs[4]![z]! ≤ 66 ∧ tabs[5]![z]! ≤ 66
  exact ⟨hp ▸ he.2, he.1.2⟩
#print axioms star1_fact

theorem edge0_fact (C : V → Bool) (h : Identifying C) (x y : Int) :
    charge C 0 0 x y + charge C 0 1 (x+(0)) (y+(0)) ≤ 0 := by
  let z := bits C x y patch2
  have hz : z < 262144 := by
    have hb := encode_bound (fun v => C (shift x y v)) patch2
    have hs : 2^patch2.length = 262144 := by decide
    rw [hs] at hb
    exact hb
  have ha : allowed z edgeRows[0]! = true := patch_sound2 C h x y
  have he : edge0Pred z = true := allRangePoint 262144 edge0Pred edge0_check z hz
  simp only [edge0Pred, ha, Bool.not_true, Bool.false_or, decide_eq_true_eq] at he
  change tabs[0]![pick (bits C x y patch2) l0]! + tabs[3]![pick (bits C x y patch2) r0]! ≤ 0 at he
  rw [left0,right0] at he
  exact he
#print axioms edge0_fact

theorem edge1_fact (C : V → Bool) (h : Identifying C) (x y : Int) :
    charge C 1 0 x y + charge C 1 1 (x+(-1)) (y+(0)) ≤ 0 := by
  let z := bits C x y patch3
  have hz : z < 262144 := by
    have hb := encode_bound (fun v => C (shift x y v)) patch3
    have hs : 2^patch3.length = 262144 := by decide
    rw [hs] at hb
    exact hb
  have ha : allowed z edgeRows[1]! = true := patch_sound3 C h x y
  have he : edge1Pred z = true := allRangePoint 262144 edge1Pred edge1_check z hz
  simp only [edge1Pred, ha, Bool.not_true, Bool.false_or, decide_eq_true_eq] at he
  change tabs[1]![pick (bits C x y patch3) l1]! + tabs[4]![pick (bits C x y patch3) r1]! ≤ 0 at he
  rw [left1,right1] at he
  exact he
#print axioms edge1_fact

theorem edge2_fact (C : V → Bool) (h : Identifying C) (x y : Int) :
    charge C 2 0 x y + charge C 2 1 (x+(0)) (y+(-1)) ≤ 0 := by
  let z := bits C x y patch4
  have hz : z < 262144 := by
    have hb := encode_bound (fun v => C (shift x y v)) patch4
    have hs : 2^patch4.length = 262144 := by decide
    rw [hs] at hb
    exact hb
  have ha : allowed z edgeRows[2]! = true := patch_sound4 C h x y
  have he : edge2Pred z = true := allRangePoint 262144 edge2Pred edge2_check z hz
  simp only [edge2Pred, ha, Bool.not_true, Bool.false_or, decide_eq_true_eq] at he
  change tabs[2]![pick (bits C x y patch4) l2]! + tabs[5]![pick (bits C x y patch4) r2]! ≤ 0 at he
  rw [left2,right2] at he
  exact he
#print axioms edge2_fact

end RhombIntegrated

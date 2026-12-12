import RhombDagStar0R067
import RhombDagStar1R067
import RhombDagEdge0R067
import RhombDagEdge1R067
import RhombDagEdge2R067
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace RhombIntegrated
open RhombRows RhombDag

/-- Same six exact charge tables, now checked by explicit Shannon subproofs. -/
def charge (C : V → Bool) (d s : Nat) (x y : Int) : Int :=
  dagCoeff (3*s+d) (if s=0 then up C x y else dn C x y)

theorem star0_fact (C : V → Bool) (h : Identifying C) (x y : Int) :
    66 ≤ 60*countTri C x y 0 + charge C 0 0 x y + charge C 1 0 x y + charge C 2 0 x y ∧
      charge C 0 0 x y ≤ 66 ∧ charge C 1 0 x y ≤ 66 ∧ charge C 2 0 x y ≤ 66 := by
  have he := star0_dag (up C x y) (patch_sound0 C h x y)
  rw [count_exact0] at he
  exact ⟨he,bn335_le (up C x y).testBit,bn653_le (up C x y).testBit,bn917_le (up C x y).testBit⟩

theorem star1_fact (C : V → Bool) (h : Identifying C) (x y : Int) :
    66 ≤ 60*countTri C x y 1 + charge C 0 1 x y + charge C 1 1 x y + charge C 2 1 x y ∧
      charge C 0 1 x y ≤ 66 ∧ charge C 1 1 x y ≤ 66 ∧ charge C 2 1 x y ≤ 66 := by
  have he := star1_dag (dn C x y) (patch_sound1 C h x y)
  rw [count_exact1] at he
  exact ⟨he,bn969_le (dn C x y).testBit,bn1032_le (dn C x y).testBit,bn1094_le (dn C x y).testBit⟩

theorem edge0_fact (C : V → Bool) (h : Identifying C) (x y : Int) :
    charge C 0 0 x y + charge C 0 1 (x+(0)) (y+(0)) ≤ 0 := by
  have he := edge0_dag (bits C x y patch2) (patch_sound2 C h x y)
  rw [left0,right0] at he
  exact he

theorem edge1_fact (C : V → Bool) (h : Identifying C) (x y : Int) :
    charge C 1 0 x y + charge C 1 1 (x+(-1)) (y+(0)) ≤ 0 := by
  have he := edge1_dag (bits C x y patch3) (patch_sound3 C h x y)
  rw [left1,right1] at he
  exact he

theorem edge2_fact (C : V → Bool) (h : Identifying C) (x y : Int) :
    charge C 2 0 x y + charge C 2 1 (x+(0)) (y+(-1)) ≤ 0 := by
  have he := edge2_dag (bits C x y patch4) (patch_sound4 C h x y)
  rw [left2,right2] at he
  exact he

#print axioms star0_fact
#print axioms star1_fact
#print axioms edge0_fact
#print axioms edge1_fact
#print axioms edge2_fact
end RhombIntegrated

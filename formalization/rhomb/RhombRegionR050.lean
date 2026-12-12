import RhombFactsR067
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Push
namespace RhombIntegrated
open RhombRows
open scoped BigOperators
abbrev Cell := Int × Int

def east (v : Cell) : Cell := (v.1+1,v.2)
def north (v : Cell) : Cell := (v.1,v.2+1)
theorem east_inj : Function.Injective east := by
  intro a b h
  apply Prod.ext
  · have e := congrArg Prod.fst h
    change a.1+1=b.1+1 at e
    omega
  · have e := congrArg Prod.snd h
    exact e
theorem north_inj : Function.Injective north := by
  intro a b h
  apply Prod.ext
  · have e := congrArg Prod.fst h
    exact e
  · have e := congrArg Prod.snd h
    change a.2+1=b.2+1 at e
    omega

theorem pair_boundary (A : Finset Cell) (f : Cell → Cell) (hf : Function.Injective f)
    (u d : Cell → Int) (hu : ∀ v, u v ≤ 66) (hd : ∀ v, d v ≤ 66)
    (h : ∀ v, u (f v)+d v ≤ 0) :
    (∑ v ∈ A, (u v+d v)) ≤
       66*((A \ (A.filter (fun v => f v ∈ A)).image f).card : Int) +
       66*((A \ A.filter (fun v => f v ∈ A)).card : Int) := by
  classical
  let I := A.filter (fun v => f v ∈ A)
  let J := I.image f
  have hi : I ⊆ A := Finset.filter_subset _ _
  have hj : J ⊆ A := by
    intro v hv
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hv
    exact (Finset.mem_filter.mp hw).2
  have huSplit : (∑ v ∈ A, u v) = (∑ v ∈ J, u v) + (∑ v ∈ A \ J, u v) := by
    rw [add_comm, Finset.sum_sdiff hj]
  have hdSplit : (∑ v ∈ A, d v) = (∑ v ∈ I, d v) + (∑ v ∈ A \ I, d v) := by
    rw [add_comm, Finset.sum_sdiff hi]
  have he : (∑ v ∈ J, u v) + (∑ v ∈ I, d v) ≤ 0 := by
    rw [Finset.sum_image (fun x _ y _ e => hf e), ← Finset.sum_add_distrib]
    calc
      _ ≤ ∑ v ∈ I, (0 : Int) := Finset.sum_le_sum (fun v _ => h v)
      _ = 0 := by simp
  have hU : (∑ v ∈ A \ J, u v) ≤ 66*((A \ J).card : Int) := by
    calc
      _ ≤ ∑ v ∈ A \ J, (66 : Int) := Finset.sum_le_sum (fun v _ => hu v)
      _ = _ := by simp [mul_comm]
  have hD : (∑ v ∈ A \ I, d v) ≤ 66*((A \ I).card : Int) := by
    calc
      _ ≤ ∑ v ∈ A \ I, (66 : Int) := Finset.sum_le_sum (fun v _ => hd v)
      _ = _ := by simp [mul_comm]
  rw [Finset.sum_add_distrib, huSplit, hdSplit]
  change _ ≤ 66*((A \ J).card : Int)+66*((A \ I).card : Int)
  omega

def cutSize (A : Finset Cell) (f : Cell → Cell) : Nat :=
    (A \ (A.filter (fun v => f v ∈ A)).image f).card +
    (A \ A.filter (fun v => f v ∈ A)).card

theorem code_region (C : V → Bool) (h : Identifying C) (A : Finset Cell) :
    132*(A.card : Int) ≤ 60*(∑ v ∈ A, countCell C v.1 v.2) +
      66*((cutSize A east + cutSize A north : Nat) : Int) := by
  let u (k : Nat) (v : Cell) := charge C k 0 v.1 v.2
  let d (k : Nat) (v : Cell) := charge C k 1 v.1 v.2
  have localH : ∀ v : Cell, 132 ≤ 60*countCell C v.1 v.2 +
      (u 0 v+d 0 v)+(u 1 v+d 1 v)+(u 2 v+d 2 v) := by
    intro v
    have a := (star0_fact C h v.1 v.2).1
    have b := (star1_fact C h v.1 v.2).1
    dsimp [u,d,countCell]
    omega
  have e0 : ∀ v : Cell, u 0 v+d 0 v ≤ 0 := by
    intro v
    simpa [u,d] using edge0_fact C h v.1 v.2
  have e1 : ∀ v : Cell, u 1 (east v)+d 1 v ≤ 0 := by
    intro v
    have e := edge1_fact C h (v.1+1) v.2
    have ex : v.1+1+(-1)=v.1 := by omega
    rw [ex] at e
    simpa [u,d,east] using e
  have e2 : ∀ v : Cell, u 2 (north v)+d 2 v ≤ 0 := by
    intro v
    have e := edge2_fact C h v.1 (v.2+1)
    have ey : v.2+1+(-1)=v.2 := by omega
    rw [ey] at e
    simpa [u,d,north] using e
  have s0 : (∑ v ∈ A, (u 0 v+d 0 v)) ≤ 0 := by
    calc
      _ ≤ ∑ v ∈ A, (0 : Int) := Finset.sum_le_sum (fun v _ => e0 v)
      _ = 0 := by simp
  have s1 := pair_boundary A east east_inj (u 1) (d 1)
    (fun v => (star0_fact C h v.1 v.2).2.2.1)
    (fun v => (star1_fact C h v.1 v.2).2.2.1) e1
  have s2 := pair_boundary A north north_inj (u 2) (d 2)
    (fun v => (star0_fact C h v.1 v.2).2.2.2)
    (fun v => (star1_fact C h v.1 v.2).2.2.2) e2
  have total := Finset.sum_le_sum (s := A) (f := fun _ => (132 : Int))
      (g := fun v => 60*countCell C v.1 v.2 +
        (u 0 v+d 0 v)+(u 1 v+d 1 v)+(u 2 v+d 2 v)) (fun v _ => localH v)
  simp only [Finset.sum_const, nsmul_eq_mul, Finset.sum_add_distrib, ← Finset.mul_sum] at total s0 s1 s2
  unfold cutSize
  push_cast
  omega

#print axioms pair_boundary
#print axioms code_region
end RhombIntegrated

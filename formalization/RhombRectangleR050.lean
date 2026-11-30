import R049AllFacts
import RhombBoxR040
namespace RhombIntegrated
open RhombRows
open RhombBox

theorem code_rectangle (C : V → Bool) (h : Identifying C) (a b : Int) (n m : Nat) :
    132*(n:Int)*(m:Int) ≤
      60*box n m (fun i j => countCell C (a+i) (b+j)) + 132*((n:Int)+(m:Int)) := by
  apply rectangle n m
    (fun i j => countCell C (a+i) (b+j))
    (fun i j => charge C 0 0 (a+i) (b+j))
    (fun i j => charge C 1 0 (a+i) (b+j))
    (fun i j => charge C 2 0 (a+i) (b+j))
    (fun i j => charge C 0 1 (a+i) (b+j))
    (fun i j => charge C 1 1 (a+i) (b+j))
    (fun i j => charge C 2 1 (a+i) (b+j))
  · intro i j
    have hu := (star0_fact C h (a+i) (b+j)).1
    have hd := (star1_fact C h (a+i) (b+j)).1
    unfold countCell
    omega
  · intro i j
    simpa using edge0_fact C h (a+i) (b+j)
  · intro i j
    have e := edge1_fact C h (a+(↑(i+1):Int)) (b+j)
    have ex : a+(↑(i+1):Int)+(-1) = a+(i:Int) := by omega
    rw [ex] at e
    simpa using e
  · intro i j
    have e := edge2_fact C h (a+i) (b+(↑(j+1):Int))
    have ey : b+(↑(j+1):Int)+(-1) = b+(j:Int) := by omega
    rw [ey] at e
    simpa using e
  · intro i j
    exact (star0_fact C h (a+i) (b+j)).2.2.1
  · intro i j
    exact (star1_fact C h (a+i) (b+j)).2.2.1
  · intro i j
    exact (star0_fact C h (a+i) (b+j)).2.2.2
  · intro i j
    exact (star1_fact C h (a+i) (b+j)).2.2.2

#print axioms code_rectangle
end RhombIntegrated

import RhombGrowthR050
namespace RhombIntegrated
open RhombRows
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def periodWords : List V := [⟨0,0,0,1⟩,⟨0,0,1,0⟩,⟨0,1,0,1⟩,⟨0,1,1,1⟩,⟨0,2,0,0⟩,⟨0,2,1,2⟩,⟨0,3,0,0⟩,⟨0,3,0,2⟩,⟨0,3,1,2⟩,⟨0,4,0,2⟩,⟨0,4,1,0⟩,⟨1,0,0,1⟩,⟨1,0,1,0⟩,⟨1,1,0,1⟩,⟨1,1,1,1⟩,⟨1,2,0,0⟩,⟨1,2,1,1⟩,⟨1,2,1,2⟩,⟨1,3,0,0⟩,⟨1,3,1,2⟩,⟨1,4,0,2⟩,⟨1,4,1,0⟩]
def upperCode (v : V) : Bool := periodWords.contains ⟨v.x%2,v.y%5,v.s,v.k⟩

theorem period_count : periodWords.Nodup ∧ periodWords.length = 22 := by decide

theorem upper_mod (x y : Int) (u : V) :
    upperCode (shift x y u) = upperCode (shift (x%2) (y%5) u) := by
  have hx : (x + u.x) % 2 = (x % 2 + u.x) % 2 := by omega
  have hy : (y + u.y) % 5 = (y % 5 + u.y) % 5 := by omega
  simp only [upperCode,shift]
  rw [hx,hy]

def target (i j : Fin 5) (s : Fin 2) (k : Fin 3) : V :=
  ⟨(i.val:Int)-2,(j.val:Int)-2,s.val,k.val⟩

theorem upper_dom_local : ∀ (a : Fin 2) (b : Fin 5) (s : Fin 2) (k : Fin 3),
  (hood (origin s k)).any (fun u => upperCode (shift a.val b.val u)) = true := by decide

theorem upper_sep_local : ∀ (a : Fin 2) (b : Fin 5) (s : Fin 2) (k : Fin 3)
    (i j : Fin 5) (t : Fin 2) (l : Fin 3),
  origin s k ≠ target i j t l →
  (diff (origin s k) (target i j t l)).any (fun u => upperCode (shift a.val b.val u)) = true := by
  intro a b s k
  fin_cases a <;> fin_cases b <;> fin_cases s <;> fin_cases k <;> decide

#print axioms period_count
#print axioms upper_mod
#print axioms upper_dom_local
#print axioms upper_sep_local
end RhombIntegrated

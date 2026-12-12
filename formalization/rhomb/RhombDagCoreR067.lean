import RhombTreeCoreR065
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace RhombDag
open RhombCertificate
/-- Each certificate step checks a Shannon split, not a trusted external solver. -/
def choose (active bit : Bool) (lo hi : Int) : Int :=
  if active then (if bit then hi else lo) else lo

theorem merge (f : Int → Int → Int) (sa sb sc bit : Bool)
    (a0 a1 b0 b1 c0 c1 : Int)
    (h0 : f a0 b0 = c0)
    (h1 : f (if sa then a1 else a0) (if sb then b1 else b0) =
      (if sc then c1 else c0)) :
    f (choose sa bit a0 a1) (choose sb bit b0 b1) = choose sc bit c0 c1 := by
  cases bit <;> simp [choose,h0,h1]

theorem mergeIte (b bit sl sh sc : Bool) (l0 l1 h0 h1 c0 c1 : Int)
    (e0 : (if b then h0 else l0) = c0)
    (e1 : (if b then (if sh then h1 else h0) else (if sl then l1 else l0)) =
      (if sc then c1 else c0)) :
    (if b then choose sh bit h0 h1 else choose sl bit l0 l1) =
      choose sc bit c0 c1 := by
  cases bit <;> simp [choose,e0,e1]

theorem mergeHere (bit sl sh sc : Bool) (l0 l1 h0 h1 c0 c1 : Int)
    (e0 : l0=c0)
    (e1 : (if sh then h1 else h0) = (if sc then c1 else c0)) :
    (if bit then choose sh bit h0 h1 else choose sl bit l0 l1) =
      choose sc bit c0 c1 := by
  cases bit <;> simp [choose,e0,e1]

theorem rewriteIte (b : Bool) (l h l' h' r : Int)
    (el : l=l') (eh : h=h') (er : (if b then h' else l')=r) :
    (if b then h else l)=r := by rw [el,eh]; exact er

def add (a b : Int) : Int := a+b
def mul (a b : Int) : Int := a*b
def badEdge (a b : Int) : Int := if 0<a+b then 1 else 0
def badStar (a b : Int) : Int := if a+b<66 then 1 else 0

def projectBits (l : List Nat) (x : Nat → Bool) (i : Nat) : Bool :=
  match l[i]? with
  | none => false
  | some j => x j

theorem testBit_pick_all (z : Nat) (l : List Nat) (i : Nat) :
    (RhombIntegrated.pick z l).testBit i = projectBits l z.testBit i := by
  induction l generalizing i with
  | nil => simp [RhombIntegrated.pick,projectBits]
  | cons a as ih =>
    cases i with
    | zero =>
      rw [Nat.testBit_zero]
      cases h : z.testBit a <;> simp [RhombIntegrated.pick,projectBits,h] <;> omega
    | succ i =>
      rw [Nat.testBit_succ]
      have e : RhombIntegrated.pick z (a::as) / 2 = RhombIntegrated.pick z as := by
        cases h : z.testBit a <;> simp [RhombIntegrated.pick,h] <;> omega
      rw [e,ih]
      rfl

theorem eval_pick (t : Tree Nat) (z : Nat) (l : List Nat) :
    t.eval (RhombIntegrated.pick z l).testBit = t.eval (projectBits l z.testBit) := by
  congr 1
  funext i
  exact testBit_pick_all z l i

#print axioms merge
#print axioms mergeIte
#print axioms mergeHere
#print axioms eval_pick
end RhombDag

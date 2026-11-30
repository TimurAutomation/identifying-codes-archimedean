import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace RhombBox

-- No assumed partition identity: explicitly pair every directed term.
def isum : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | n+1, f => isum n f + f n

theorem sum_add (n : Nat) (f g : Nat → Int) :
    isum n (fun i => f i + g i) = isum n f + isum n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [isum, ih]; omega

theorem sum_mul (n : Nat) (c : Int) (f : Nat → Int) :
    isum n (fun i => c*f i) = c*isum n f := by
  induction n with
  | zero => simp [isum]
  | succ n ih => simp only [isum, ih]; ring

theorem sum_const (n : Nat) (c : Int) : isum n (fun _ => c) = (n:Int)*c := by
  induction n with
  | zero => simp [isum]
  | succ n ih => simp only [isum, ih, Nat.cast_succ]; ring

theorem sum_le (n : Nat) (f g : Nat → Int) (h : ∀ i, i<n → f i ≤ g i) :
    isum n f ≤ isum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have a := ih (fun i hi => h i (by omega))
    have b := h n (by omega)
    simp only [isum]
    omega

theorem shift (n : Nat) (f : Nat → Int) :
    isum n (fun i => f (i+1)) + f 0 = isum n f + f n := by
  induction n with
  | zero => simp [isum]
  | succ n ih => simp only [isum]; omega

theorem adjacent_line (n : Nat) (u d : Nat → Int)
    (hu : ∀ i, u i ≤ 66) (hd : ∀ i, d i ≤ 66)
    (h : ∀ i, u (i+1)+d i ≤ 0) :
    isum n u + isum n d ≤ 132 := by
  cases n with
  | zero => simp [isum]
  | succ n =>
    have he := sum_le n (fun i => u (i+1)+d i) (fun _ => 0) (fun i _ => h i)
    rw [sum_add, sum_const] at he
    have hs := shift n u
    have h0 := hu 0
    have h1 := hd n
    simp only [isum]
    omega

def box (n m : Nat) (f : Nat → Nat → Int) :=
  isum n (fun x => isum m (f x))

theorem box_add (n m : Nat) (f g : Nat → Nat → Int) :
    box n m (fun x y => f x y+g x y) = box n m f+box n m g := by
  unfold box
  have h : (fun x => isum m (fun y => f x y+g x y)) =
      (fun x => isum m (f x)+isum m (g x)) := by
    funext x
    exact sum_add m (f x) (g x)
  rw [h, sum_add]

theorem box_mul (n m : Nat) (c : Int) (f : Nat → Nat → Int) :
    box n m (fun x y => c*f x y) = c*box n m f := by
  unfold box
  have h : (fun x => isum m (fun y => c*f x y)) =
      (fun x => c*isum m (f x)) := by
    funext x
    exact sum_mul m c (f x)
  rw [h, sum_mul]

theorem box_const (n m : Nat) (c : Int) :
    box n m (fun _ _ => c) = (n:Int)*(m:Int)*c := by
  unfold box
  have h : (fun _ : Nat => isum m (fun _ => c)) = (fun _ => (m:Int)*c) := by
    funext x
    exact sum_const m c
  rw [h, sum_const]
  ring

theorem box_le (n m : Nat) (f g : Nat → Nat → Int)
    (h : ∀ x y, f x y ≤ g x y) : box n m f ≤ box n m g :=
  sum_le n _ _ (fun x _ => sum_le m _ _ (fun y _ => h x y))

theorem box_swap (n m : Nat) (f : Nat → Nat → Int) :
    box n m f = box m n (fun y x => f x y) := by
  induction n with
  | zero =>
    simp [box, isum, sum_const]
  | succ n ih =>
    unfold box at *
    simp only [isum]
    rw [ih]
    rw [← sum_add]

theorem boundary_x (n m : Nat) (u d : Nat → Nat → Int)
    (hu : ∀ x y, u x y ≤ 66) (hd : ∀ x y, d x y ≤ 66)
    (h : ∀ x y, u (x+1) y+d x y ≤ 0) :
    box n m (fun x y => u x y+d x y) ≤ 132*(m:Int) := by
  rw [box_swap]
  unfold box
  have he := sum_le m (fun y => isum n (fun x => u x y+d x y)) (fun _ => 132)
    (fun y _ => by
      rw [sum_add]
      exact adjacent_line n (fun x => u x y) (fun x => d x y)
        (fun x => hu x y) (fun x => hd x y) (fun x => h x y))
  rw [sum_const] at he
  simpa only [Int.mul_comm] using he

theorem boundary_y (n m : Nat) (u d : Nat → Nat → Int)
    (hu : ∀ x y, u x y ≤ 66) (hd : ∀ x y, d x y ≤ 66)
    (h : ∀ x y, u x (y+1)+d x y ≤ 0) :
    box n m (fun x y => u x y+d x y) ≤ 132*(n:Int) := by
  unfold box
  have he := sum_le n (fun x => isum m (fun y => u x y+d x y)) (fun _ => 132)
    (fun x _ => by
      rw [sum_add]
      exact adjacent_line m (u x) (d x) (hu x) (hd x) (h x))
  rw [sum_const] at he
  simpa only [Int.mul_comm] using he

-- p counts all six incidences per cell. a,b,c are up potentials;
-- A,B,C are down potentials in the three edge directions.
theorem rectangle (n m : Nat) (p a b c A B C : Nat → Nat → Int)
    (hlocal : ∀ x y, 132 ≤ 60*p x y + (a x y+A x y)+(b x y+B x y)+(c x y+C x y))
    (same : ∀ x y, a x y+A x y ≤ 0)
    (hx : ∀ x y, b (x+1) y+B x y ≤ 0)
    (hy : ∀ x y, c x (y+1)+C x y ≤ 0)
    (hb : ∀ x y, b x y ≤ 66) (hB : ∀ x y, B x y ≤ 66)
    (hc : ∀ x y, c x y ≤ 66) (hC : ∀ x y, C x y ≤ 66) :
    132*(n:Int)*(m:Int) ≤ 60*box n m p + 132*((n:Int)+(m:Int)) := by
  have h0 := box_le n m (fun _ _ => 132) (fun x y =>
    60*p x y + (a x y+A x y)+(b x y+B x y)+(c x y+C x y)) hlocal
  rw [box_const, box_add, box_add, box_add, box_mul] at h0
  have h1 := box_le n m (fun x y => a x y+A x y) (fun _ _ => 0) same
  rw [box_const] at h1
  have h2 := boundary_x n m b B hb hB hx
  have h3 := boundary_y n m c C hc hC hy
  ring_nf at h0 h1 ⊢
  omega

-- Explicit epsilon version: for every positive k, square bound gives density >= 11/30 - 11/(15n) for n>0.
theorem square_bound (n : Nat) (p a b c A B C : Nat → Nat → Int)
    (hlocal : ∀ x y, 132 ≤ 60*p x y + (a x y+A x y)+(b x y+B x y)+(c x y+C x y))
    (same : ∀ x y, a x y+A x y ≤ 0)
    (hx : ∀ x y, b (x+1) y+B x y ≤ 0)
    (hy : ∀ x y, c x (y+1)+C x y ≤ 0)
    (hb : ∀ x y, b x y ≤ 66) (hB : ∀ x y, B x y ≤ 66)
    (hc : ∀ x y, c x y ≤ 66) (hC : ∀ x y, C x y ≤ 66) :
    11*(n:Int)^2 - 22*(n:Int) ≤ 5*box n n p := by
  have h := rectangle n n p a b c A B C hlocal same hx hy hb hB hc hC
  nlinarith

#print axioms rectangle
#print axioms square_bound
end RhombBox

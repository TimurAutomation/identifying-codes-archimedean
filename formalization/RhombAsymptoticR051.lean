import RhombBallRegionR051
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
namespace RhombIntegrated
open RhombRows

theorem cubic_exp (k : Nat) : (k+4)^3 ≤ 64*2^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    have hh : (k+1+4)^3 ≤ 2*(k+4)^3 := by
      nlinarith [Nat.zero_le (k*k*k),Nat.zero_le (k*k)]
    calc
      _ ≤ 2*(k+4)^3 := hh
      _ ≤ 2*(64*2^k) := Nat.mul_le_mul_left 2 ih
      _ = _ := by rw [pow_succ]; ring

theorem slow_growth (f : Nat → Nat) (pos : ∀ n, 0<f n)
    (mono : Monotone f) (bound : ∀ n, f n ≤ 6*(2*n+1)^2)
    (R q : Nat) (hq : 0<q) :
    ∃ r ≥ R, q*(f (r+6)-f r) < f r := by
  by_contra! bad
  have step (n : Nat) (hn : R≤n) : q*f n+f n ≤ q*f (n+6) := by
    have e := bad n hn
    rw [Nat.mul_sub] at e
    have hm := Nat.mul_le_mul_left q (mono (show n≤n+6 by omega))
    omega
  have double (n : Nat) (hn : R≤n) : 2*f n ≤ f (n+6*q) := by
    have it (k : Nat) : q*f n+k*f n ≤ q*f (n+6*k) := by
      induction k with
      | zero => simp
      | succ k ih =>
        have st := step (n+6*k) (by omega)
        have hm := mono (show n≤n+6*k by omega)
        have e : n+6*k+6=n+6*(k+1) := by omega
        rw [e] at st
        rw [Nat.succ_mul]
        omega
    have hh : q*(2*f n) ≤ q*f (n+6*q) := by
      calc
        _ = q*f n+q*f n := by ring
        _ ≤ _ := it q
    exact Nat.le_of_mul_le_mul_left hh hq
  let g (k : Nat) := f (R+6*q*k)
  have gd (k : Nat) : 2*g k ≤ g (k+1) := by
    dsimp [g]
    have e : R+6*q*(k+1)=R+6*q*k+6*q := by ring
    rw [e]
    exact double _ (by omega)
  have gp (k : Nat) : 2^k ≤ g k := by
    induction k with
    | zero =>
      simpa [g] using (Nat.succ_le_of_lt (pos R))
    | succ k ih =>
      rw [pow_succ]
      have h := gd k
      omega
  let D := 2*R+12*q+1
  let K := 384*D^2+1
  have hk : 0<K := by simp [K]
  have lin : 2*(R+6*q*K)+1 ≤ D*K := by
    dsimp [D]
    have e := Nat.mul_le_mul_left (2*R+1) (show 1≤K by omega)
    nlinarith
  have gb : g K ≤ 6*(D*K)^2 := by
    calc
      _ ≤ 6*(2*(R+6*q*K)+1)^2 := bound _
      _ ≤ _ := Nat.mul_le_mul_left 6 (Nat.pow_le_pow_left lin 2)
  have hbad : K^3 ≤ 384*D^2*K^2 := by
    calc
      _ ≤ (K+4)^3 := Nat.pow_le_pow_left (by omega) 3
      _ ≤ 64*2^K := cubic_exp K
      _ ≤ 64*g K := Nat.mul_le_mul_left 64 (gp K)
      _ ≤ 64*(6*(D*K)^2) := Nat.mul_le_mul_left 64 gb
      _ = _ := by ring
  have hbad' : K*K^2 ≤ (384*D^2)*K^2 := by
    convert hbad using 1 <;> ring
  have e := Nat.le_of_mul_le_mul_right hbad' (Nat.pow_pos hk)
  dsimp [K] at e
  omega

theorem ball_pos (c : V) (r : Nat) : 0<(ball c r).card := by
  apply Finset.card_pos.mpr
  refine ⟨c,?_⟩
  have e := ball_mono c 0 r (show c∈ball c 0 by simp [ball])
  simpa using e

-- Exact rational characterization of limsup >= 11/30, for every center.
theorem density_lower_approx (C : V → Bool) (h : Identifying C)
    (c : V) (hc : valid c) (p q R : Nat) (hlt : 30*p < 11*q) :
    ∃ r ≥ R, p*(ball c r).card < q*codeCount C (ball c r) := by
  let f (r : Nat) := (ball c r).card
  have mono : Monotone f := by
    intro a b hab
    have hs : ball c a ⊆ ball c b := by
      have e := ball_mono c a (b-a)
      simpa [Nat.add_sub_of_le hab] using e
    exact Finset.card_le_card hs
  have hq : 0<143*q := by omega
  obtain ⟨r,hr,he⟩ := slow_growth f (ball_pos c) mono (ball_card_bound c hc) R (143*q) hq
  refine ⟨r+6,by omega,?_⟩
  let N := (ball c (r+6)).card
  let M := (ball c r).card
  let cc := codeCount C (ball c (r+6))
  let delta := N-M
  have hb := graph_ball_boundary C h c hc r
  rw [Finset.card_sdiff_of_subset (ball_mono c r 6)] at hb
  have hb' : 11*N ≤ 30*cc+143*delta := by exact_mod_cast hb
  have hsmall : 143*q*delta < N := lt_of_lt_of_le he (mono (by omega : r≤r+6))
  have h1 : 11*q*N ≤ 30*q*cc+143*q*delta := by
    calc
      _ = q*(11*N) := by ring
      _ ≤ q*(30*cc+143*delta) := Nat.mul_le_mul_left q hb'
      _ = _ := by ring
  have h2 : 30*p*N+N ≤ 11*q*N := by
    calc
      _ = (30*p+1)*N := by ring
      _ ≤ _ := Nat.mul_le_mul_right N (show 30*p+1≤11*q by omega)
      _ = _ := by ring
  have e1 : 30*p*N=30*(p*N) := by ring
  have e2 : 30*q*cc=30*(q*cc) := by ring
  rw [e2] at h1
  rw [e1] at h2
  change p*N < q*cc
  omega

#print axioms cubic_exp
#print axioms slow_growth
#print axioms density_lower_approx
end RhombIntegrated

import Std.Tactic
set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace RhombRows
structure V where
  x : Int
  y : Int
  s : Nat
  k : Nat
  deriving DecidableEq, Repr

def valid (v : V) : Prop := v.s < 2 ∧ v.k < 3
instance (v : V) : Decidable (valid v) := inferInstanceAs (Decidable (v.s < 2 ∧ v.k < 3))

def shift (x y : Int) (v : V) : V := ⟨x+v.x,y+v.y,v.s,v.k⟩
def offsets (s k : Nat) : List V :=
  match s,k with
  | 0, 0 => [⟨0, 0, 0, 1⟩, ⟨0, 0, 0, 2⟩, ⟨(-1), 0, 1, 1⟩, ⟨0, (-1), 1, 2⟩]
  | 0, 1 => [⟨0, 0, 0, 0⟩, ⟨0, 0, 0, 2⟩, ⟨0, (-1), 1, 0⟩, ⟨0, 0, 1, 1⟩]
  | 0, 2 => [⟨0, 0, 0, 0⟩, ⟨0, 0, 0, 1⟩, ⟨(-1), 0, 1, 0⟩, ⟨0, 0, 1, 2⟩]
  | 1, 0 => [⟨0, 0, 1, 1⟩, ⟨0, 0, 1, 2⟩, ⟨0, 1, 0, 1⟩, ⟨1, 0, 0, 2⟩]
  | 1, 1 => [⟨0, 0, 1, 0⟩, ⟨0, 0, 1, 2⟩, ⟨0, 0, 0, 1⟩, ⟨1, 0, 0, 0⟩]
  | 1, 2 => [⟨0, 0, 1, 0⟩, ⟨0, 0, 1, 1⟩, ⟨0, 0, 0, 2⟩, ⟨0, 1, 0, 0⟩]
  | _,_ => []

def hood (v : V) : List V := v :: (offsets v.s v.k).map (shift v.x v.y)
def diff (v w : V) : List V :=
  ((hood v).filter (fun u => decide (u ∉ hood w))) ++
  ((hood w).filter (fun u => decide (u ∉ hood v)))

-- Translation-indexed statement of the original neighborhood conditions.
def Identifying (C : V → Bool) : Prop :=
  (∀ (x y : Int) (v : V), valid v → (hood v).any (fun u => C (shift x y u)) = true) ∧
  (∀ (x y : Int) (v w : V), valid v → valid w → v ≠ w →
    (diff v w).any (fun u => C (shift x y u)) = true)

def encode (f : V → Bool) : List V → Nat
  | [] => 0
  | v::vs => (if f v then 1 else 0) + 2*encode f vs

theorem encode_bound (f : V → Bool) (P : List V) : encode f P < 2^P.length := by
  induction P with
  | nil => simp [encode]
  | cons v vs ih =>
    simp only [encode, List.length_cons, Nat.pow_succ]
    cases h : f v <;> simp [h] <;> omega

theorem encode_bit (f : V → Bool) (P : List V) (i : Nat) (v : V)
    (h : P[i]? = some v) : (encode f P).testBit i = f v := by
  induction P generalizing i with
  | nil => simp at h
  | cons a as ih =>
    cases i with
    | zero =>
      simp at h
      subst v
      rw [Nat.testBit_eq_decide_div_mod_eq]
      cases e : f a <;> simp [encode,e] <;> omega
    | succ i =>
      have h' : as[i]? = some v := by simpa using h
      rw [Nat.testBit_succ]
      have e : encode f (a::as) / 2 = encode f as := by
        cases z : f a <;> simp [encode,z] <;> omega
      rw [e]
      exact ih i h'

structure Witness where
  mask : Nat
  v : V
  w : Option V
  deriving DecidableEq

def witnessRow (r : Witness) : List V :=
  match r.w with
  | none => hood r.v
  | some w => diff r.v w

def witnessOK (P : List V) (r : Witness) : Bool :=
  decide (valid r.v) &&
  ((match r.w with
    | none => true
    | some w => decide (valid w ∧ r.v ≠ w)) &&
    (witnessRow r).all (fun v => (List.range P.length).any
      (fun i => decide (P[i]? = some v) && r.mask.testBit i)))

theorem witness_sound (P : List V) (r : Witness) (hc : witnessOK P r = true)
    (C : V → Bool) (h : Identifying C) (x y : Int) :
    (encode (fun v => C (shift x y v)) P &&& r.mask) ≠ 0 := by
  simp only [witnessOK, Bool.and_eq_true] at hc
  have hv : valid r.v := of_decide_eq_true hc.1
  have hh : (witnessRow r).any (fun u => C (shift x y u)) = true := by
    cases he : r.w with
    | none => simpa [witnessRow,he] using h.1 x y r.v hv
    | some w =>
      have hw : valid w ∧ r.v ≠ w := by
        have ht := hc.2.1
        rw [he] at ht
        exact of_decide_eq_true ht
      simpa [witnessRow,he] using h.2 x y r.v w hv hw.1 hw.2
  obtain ⟨v,hm,hvcode⟩ := List.any_eq_true.mp hh
  have hm' := List.all_eq_true.mp hc.2.2 v hm
  obtain ⟨i,_,hi⟩ := List.any_eq_true.mp hm'
  have hi' : decide (P[i]? = some v) = true ∧ r.mask.testBit i = true := by
    simpa only [Bool.and_eq_true] using hi
  have hget : P[i]? = some v := of_decide_eq_true hi'.1
  have hbit := encode_bit (fun v => C (shift x y v)) P i v hget
  have e : (encode (fun v => C (shift x y v)) P &&& r.mask).testBit i = true := by
    rw [Nat.testBit_and, hbit]
    change (C (shift x y v) && r.mask.testBit i) = true
    simp [hvcode, hi'.2]
  intro hz
  rw [hz] at e
  simp at e

theorem masks_sound (P : List V) (W : List Witness)
    (hc : W.all (witnessOK P) = true) (C : V → Bool) (h : Identifying C) (x y : Int) :
    (W.map Witness.mask).all (fun r => (encode (fun v => C (shift x y v)) P &&& r) != 0) = true := by
  apply List.all_eq_true.mpr
  intro r hr
  obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hr
  have hn := witness_sound P w (List.all_eq_true.mp hc w hw) C h x y
  simp [hn]

def patch0 : List V := [⟨0, 0, 0, 0⟩, ⟨0, 0, 0, 1⟩, ⟨0, 0, 0, 2⟩, ⟨0, 0, 1, 0⟩, ⟨0, 0, 1, 1⟩, ⟨0, 0, 1, 2⟩, ⟨(-1), 0, 1, 0⟩, ⟨(-1), 0, 1, 1⟩, ⟨(-1), 0, 1, 2⟩, ⟨0, (-1), 1, 0⟩, ⟨0, (-1), 1, 1⟩, ⟨0, (-1), 1, 2⟩]
def witnesses0 : List Witness := [
  ⟨103, ⟨0, 0, 0, 2⟩, none⟩,
  ⟨535, ⟨0, 0, 0, 1⟩, none⟩,
  ⟨624, ⟨0, 0, 0, 2⟩, some ⟨0, 0, 0, 1⟩⟩,
  ⟨2183, ⟨0, 0, 0, 0⟩, none⟩,
  ⟨2272, ⟨0, 0, 0, 2⟩, some ⟨0, 0, 0, 0⟩⟩,
  ⟨2704, ⟨0, 0, 0, 1⟩, some ⟨0, 0, 0, 0⟩⟩]
theorem witness_check0 : witnesses0.all (witnessOK patch0) = true := by decide
theorem patch_sound0 (C : V → Bool) (h : Identifying C) (x y : Int) :
    ([103, 535, 624, 2183, 2272, 2704] : List Nat).all (fun r => (encode (fun v => C (shift x y v)) patch0 &&& r) != 0) = true := by
  exact masks_sound patch0 witnesses0 witness_check0 C h x y
#print axioms patch_sound0

def patch1 : List V := [⟨0, 0, 1, 0⟩, ⟨0, 0, 1, 1⟩, ⟨0, 0, 1, 2⟩, ⟨0, 0, 0, 0⟩, ⟨0, 0, 0, 1⟩, ⟨0, 0, 0, 2⟩, ⟨1, 0, 0, 0⟩, ⟨1, 0, 0, 1⟩, ⟨1, 0, 0, 2⟩, ⟨0, 1, 0, 0⟩, ⟨0, 1, 0, 1⟩, ⟨0, 1, 0, 2⟩]
def witnesses1 : List Witness := [
  ⟨87, ⟨0, 0, 1, 1⟩, none⟩,
  ⟨551, ⟨0, 0, 1, 2⟩, none⟩,
  ⟨624, ⟨0, 0, 1, 2⟩, some ⟨0, 0, 1, 1⟩⟩,
  ⟨1287, ⟨0, 0, 1, 0⟩, none⟩,
  ⟨1360, ⟨0, 0, 1, 1⟩, some ⟨0, 0, 1, 0⟩⟩,
  ⟨1824, ⟨0, 0, 1, 2⟩, some ⟨0, 0, 1, 0⟩⟩]
theorem witness_check1 : witnesses1.all (witnessOK patch1) = true := by decide
theorem patch_sound1 (C : V → Bool) (h : Identifying C) (x y : Int) :
    ([87, 551, 624, 1287, 1360, 1824] : List Nat).all (fun r => (encode (fun v => C (shift x y v)) patch1 &&& r) != 0) = true := by
  exact masks_sound patch1 witnesses1 witness_check1 C h x y
#print axioms patch_sound1

def patch2 : List V := [⟨(-1), 0, 1, 0⟩, ⟨(-1), 0, 1, 1⟩, ⟨(-1), 0, 1, 2⟩, ⟨0, (-1), 1, 0⟩, ⟨0, (-1), 1, 1⟩, ⟨0, (-1), 1, 2⟩, ⟨0, 0, 0, 0⟩, ⟨0, 0, 0, 1⟩, ⟨0, 0, 0, 2⟩, ⟨0, 0, 1, 0⟩, ⟨0, 0, 1, 1⟩, ⟨0, 0, 1, 2⟩, ⟨0, 1, 0, 0⟩, ⟨0, 1, 0, 1⟩, ⟨0, 1, 0, 2⟩, ⟨1, 0, 0, 0⟩, ⟨1, 0, 0, 1⟩, ⟨1, 0, 0, 2⟩]
def witnesses2 : List Witness := [
  ⟨482, ⟨0, 0, 0, 0⟩, none⟩,
  ⟨1066, ⟨0, 0, 0, 1⟩, some ⟨0, 0, 0, 0⟩⟩,
  ⟨1480, ⟨0, 0, 0, 1⟩, none⟩,
  ⟨2083, ⟨0, 0, 0, 0⟩, some ⟨0, 0, 0, 2⟩⟩,
  ⟨2497, ⟨0, 0, 0, 2⟩, none⟩,
  ⟨3081, ⟨0, 0, 0, 1⟩, some ⟨0, 0, 0, 2⟩⟩,
  ⟨5825, ⟨0, 0, 1, 2⟩, some ⟨0, 0, 0, 2⟩⟩,
  ⟨6856, ⟨0, 0, 1, 2⟩, some ⟨0, 0, 0, 1⟩⟩,
  ⟨7906, ⟨0, 0, 1, 2⟩, some ⟨0, 0, 0, 0⟩⟩,
  ⟨7936, ⟨0, 0, 1, 2⟩, none⟩,
  ⟨34625, ⟨0, 0, 1, 1⟩, some ⟨0, 0, 0, 2⟩⟩,
  ⟨35656, ⟨0, 0, 1, 1⟩, some ⟨0, 0, 0, 1⟩⟩,
  ⟨36480, ⟨0, 0, 1, 1⟩, none⟩,
  ⟨36706, ⟨0, 0, 1, 1⟩, some ⟨0, 0, 0, 0⟩⟩,
  ⟨37248, ⟨0, 0, 1, 2⟩, some ⟨0, 0, 1, 1⟩⟩,
  ⟨141249, ⟨0, 0, 1, 0⟩, some ⟨0, 0, 0, 2⟩⟩,
  ⟨142280, ⟨0, 0, 1, 0⟩, some ⟨0, 0, 0, 1⟩⟩,
  ⟨142848, ⟨0, 0, 1, 0⟩, none⟩,
  ⟨143616, ⟨0, 0, 1, 0⟩, some ⟨0, 0, 1, 2⟩⟩,
  ⟨172160, ⟨0, 0, 1, 0⟩, some ⟨0, 0, 1, 1⟩⟩]
theorem witness_check2 : witnesses2.all (witnessOK patch2) = true := by decide
theorem patch_sound2 (C : V → Bool) (h : Identifying C) (x y : Int) :
    ([482, 1066, 1480, 2083, 2497, 3081, 5825, 6856, 7906, 7936, 34625, 35656, 36480, 36706, 37248, 141249, 142280, 142848, 143616, 172160] : List Nat).all (fun r => (encode (fun v => C (shift x y v)) patch2 &&& r) != 0) = true := by
  exact masks_sound patch2 witnesses2 witness_check2 C h x y
#print axioms patch_sound2

def patch3 : List V := [⟨(-1), 0, 0, 0⟩, ⟨(-1), 0, 0, 1⟩, ⟨(-1), 0, 0, 2⟩, ⟨(-1), 0, 1, 0⟩, ⟨(-1), 0, 1, 1⟩, ⟨(-1), 0, 1, 2⟩, ⟨(-1), 1, 0, 0⟩, ⟨(-1), 1, 0, 1⟩, ⟨(-1), 1, 0, 2⟩, ⟨0, (-1), 1, 0⟩, ⟨0, (-1), 1, 1⟩, ⟨0, (-1), 1, 2⟩, ⟨0, 0, 0, 0⟩, ⟨0, 0, 0, 1⟩, ⟨0, 0, 0, 2⟩, ⟨0, 0, 1, 0⟩, ⟨0, 0, 1, 1⟩, ⟨0, 0, 1, 2⟩]
def witnesses3 : List Witness := [
  ⟨124, ⟨(-1), 0, 1, 2⟩, none⟩,
  ⟨4154, ⟨(-1), 0, 1, 1⟩, none⟩,
  ⟨4166, ⟨(-1), 0, 1, 2⟩, some ⟨(-1), 0, 1, 1⟩⟩,
  ⟨14504, ⟨0, 0, 0, 0⟩, some ⟨(-1), 0, 1, 0⟩⟩,
  ⟨16568, ⟨(-1), 0, 1, 0⟩, none⟩,
  ⟨16580, ⟨(-1), 0, 1, 0⟩, some ⟨(-1), 0, 1, 2⟩⟩,
  ⟨20610, ⟨(-1), 0, 1, 0⟩, some ⟨(-1), 0, 1, 1⟩⟩,
  ⟨26666, ⟨0, 0, 0, 0⟩, some ⟨(-1), 0, 1, 1⟩⟩,
  ⟨30736, ⟨0, 0, 0, 0⟩, none⟩,
  ⟨30828, ⟨0, 0, 0, 0⟩, some ⟨(-1), 0, 1, 2⟩⟩,
  ⟨68112, ⟨0, 0, 0, 1⟩, some ⟨0, 0, 0, 0⟩⟩,
  ⟨78520, ⟨0, 0, 0, 1⟩, some ⟨(-1), 0, 1, 0⟩⟩,
  ⟨90682, ⟨0, 0, 0, 1⟩, some ⟨(-1), 0, 1, 1⟩⟩,
  ⟨94720, ⟨0, 0, 0, 1⟩, none⟩,
  ⟨133144, ⟨0, 0, 0, 0⟩, some ⟨0, 0, 0, 2⟩⟩,
  ⟨143536, ⟨0, 0, 0, 2⟩, some ⟨(-1), 0, 1, 0⟩⟩,
  ⟨155698, ⟨0, 0, 0, 2⟩, some ⟨(-1), 0, 1, 1⟩⟩,
  ⟨159752, ⟨0, 0, 0, 2⟩, none⟩,
  ⟨159860, ⟨0, 0, 0, 2⟩, some ⟨(-1), 0, 1, 2⟩⟩,
  ⟨197128, ⟨0, 0, 0, 1⟩, some ⟨0, 0, 0, 2⟩⟩]
theorem witness_check3 : witnesses3.all (witnessOK patch3) = true := by decide
theorem patch_sound3 (C : V → Bool) (h : Identifying C) (x y : Int) :
    ([124, 4154, 4166, 14504, 16568, 16580, 20610, 26666, 30736, 30828, 68112, 78520, 90682, 94720, 133144, 143536, 155698, 159752, 159860, 197128] : List Nat).all (fun r => (encode (fun v => C (shift x y v)) patch3 &&& r) != 0) = true := by
  exact masks_sound patch3 witnesses3 witness_check3 C h x y
#print axioms patch_sound3

def patch4 : List V := [⟨(-1), 0, 1, 0⟩, ⟨(-1), 0, 1, 1⟩, ⟨(-1), 0, 1, 2⟩, ⟨0, (-1), 0, 0⟩, ⟨0, (-1), 0, 1⟩, ⟨0, (-1), 0, 2⟩, ⟨0, (-1), 1, 0⟩, ⟨0, (-1), 1, 1⟩, ⟨0, (-1), 1, 2⟩, ⟨0, 0, 0, 0⟩, ⟨0, 0, 0, 1⟩, ⟨0, 0, 0, 2⟩, ⟨0, 0, 1, 0⟩, ⟨0, 0, 1, 1⟩, ⟨0, 0, 1, 2⟩, ⟨1, (-1), 0, 0⟩, ⟨1, (-1), 0, 1⟩, ⟨1, (-1), 0, 2⟩]
def witnesses4 : List Witness := [
  ⟨992, ⟨0, (-1), 1, 2⟩, none⟩,
  ⟨3298, ⟨0, (-1), 1, 2⟩, some ⟨0, 0, 0, 0⟩⟩,
  ⟨3842, ⟨0, 0, 0, 0⟩, none⟩,
  ⟨8514, ⟨0, 0, 0, 1⟩, some ⟨0, 0, 0, 0⟩⟩,
  ⟨11680, ⟨0, 0, 0, 1⟩, some ⟨0, (-1), 1, 2⟩⟩,
  ⟨11840, ⟨0, 0, 0, 1⟩, none⟩,
  ⟨16643, ⟨0, 0, 0, 0⟩, some ⟨0, 0, 0, 2⟩⟩,
  ⟨19937, ⟨0, (-1), 1, 2⟩, some ⟨0, 0, 0, 2⟩⟩,
  ⟨19969, ⟨0, 0, 0, 2⟩, none⟩,
  ⟨24641, ⟨0, 0, 0, 1⟩, some ⟨0, 0, 0, 2⟩⟩,
  ⟨33232, ⟨0, (-1), 1, 1⟩, none⟩,
  ⟨33328, ⟨0, (-1), 1, 2⟩, some ⟨0, (-1), 1, 1⟩⟩,
  ⟨36562, ⟨0, (-1), 1, 1⟩, some ⟨0, 0, 0, 0⟩⟩,
  ⟨44944, ⟨0, 0, 0, 1⟩, some ⟨0, (-1), 1, 1⟩⟩,
  ⟨132544, ⟨0, (-1), 1, 0⟩, none⟩,
  ⟨132640, ⟨0, (-1), 1, 0⟩, some ⟨0, (-1), 1, 2⟩⟩,
  ⟨133826, ⟨0, (-1), 1, 0⟩, some ⟨0, 0, 0, 0⟩⟩,
  ⟨142208, ⟨0, 0, 0, 1⟩, some ⟨0, (-1), 1, 0⟩⟩,
  ⟨150465, ⟨0, (-1), 1, 0⟩, some ⟨0, 0, 0, 2⟩⟩,
  ⟨164880, ⟨0, (-1), 1, 0⟩, some ⟨0, (-1), 1, 1⟩⟩]
theorem witness_check4 : witnesses4.all (witnessOK patch4) = true := by decide
theorem patch_sound4 (C : V → Bool) (h : Identifying C) (x y : Int) :
    ([992, 3298, 3842, 8514, 11680, 11840, 16643, 19937, 19969, 24641, 33232, 33328, 36562, 44944, 132544, 132640, 133826, 142208, 150465, 164880] : List Nat).all (fun r => (encode (fun v => C (shift x y v)) patch4 &&& r) != 0) = true := by
  exact masks_sound patch4 witnesses4 witness_check4 C h x y
#print axioms patch_sound4

#print axioms encode_bit
end RhombRows

namespace RhombIntegrated
open RhombRows

def pick (x : Nat) : List Nat → Nat
  | [] => 0
  | i::is => (if x.testBit i then 1 else 0) + 2*pick x is

theorem pick_encode (f : V → Bool) (P : List V) (L : List Nat)
    (h : ∀ i ∈ L, ∃ v, P[i]? = some v) :
    pick (encode f P) L = encode f (L.filterMap (fun i => P[i]?)) := by
  induction L with
  | nil => rfl
  | cons i is ih =>
    obtain ⟨v,hv⟩ := h i (by simp)
    have ht := ih (fun j hj => h j (by simp [hj]))
    simp only [pick, List.filterMap_cons, hv, encode]
    rw [encode_bit f P i v hv, ht]

theorem encode_map (f : V → Bool) (g : V → V) (P : List V) :
    encode f (P.map g) = encode (fun v => f (g v)) P := by
  induction P with
  | nil => rfl
  | cons v vs ih => simp [encode,ih]

theorem shift_shift (a b c d : Int) (v : V) :
    shift a b (shift c d v) = shift (a+c) (b+d) v := by
  cases v
  simp [shift, Int.add_assoc]

def bits (C : V → Bool) (x y : Int) (P : List V) :=
    encode (fun v => C (shift x y v)) P

def up (C : V → Bool) (x y : Int) := bits C x y patch0
def dn (C : V → Bool) (x y : Int) := bits C x y patch1
def countTri (C : V → Bool) (x y : Int) (s : Nat) : Int :=
  (if C ⟨x,y,s,0⟩ then 1 else 0) +
  (if C ⟨x,y,s,1⟩ then 1 else 0) +
  (if C ⟨x,y,s,2⟩ then 1 else 0)

def countCell (C : V → Bool) (x y : Int) : Int := countTri C x y 0 + countTri C x y 1

def countBits (z : Nat) : Int :=
  (if z.testBit 0 then 1 else 0) + (if z.testBit 1 then 1 else 0) + (if z.testBit 2 then 1 else 0)


def l0 : List Nat := [6,7,8,9,10,11,0,1,2,3,4,5]
def r0 : List Nat := [9,10,11,6,7,8,15,16,17,12,13,14]
theorem left0 (C : V → Bool) (x y : Int) :
    pick (bits C x y patch2) l0 = up C x y := by
  unfold bits up
  rw [pick_encode]
  · rfl
  · intro i hi
    simp [l0] at hi
    rcases hi with h | h | h | h | h | h | h | h | h | h | h | h <;> subst i <;> exact ⟨_, rfl⟩

theorem right0 (C : V → Bool) (x y : Int) :
    pick (bits C x y patch2) r0 = dn C (x+(0)) (y+(0)) := by
  unfold bits dn
  rw [pick_encode]
  · have e : r0.filterMap (fun i => patch2[i]?) = patch1.map (RhombRows.shift (0) (0)) := by decide
    rw [e, encode_map]
    congr 1
    funext v
    rw [shift_shift]
  · intro i hi
    simp [r0] at hi
    rcases hi with h | h | h | h | h | h | h | h | h | h | h | h <;> subst i <;> exact ⟨_, rfl⟩

#print axioms left0
#print axioms right0

def l1 : List Nat := [12,13,14,15,16,17,3,4,5,9,10,11]
def r1 : List Nat := [3,4,5,0,1,2,12,13,14,6,7,8]
theorem left1 (C : V → Bool) (x y : Int) :
    pick (bits C x y patch3) l1 = up C x y := by
  unfold bits up
  rw [pick_encode]
  · rfl
  · intro i hi
    simp [l1] at hi
    rcases hi with h | h | h | h | h | h | h | h | h | h | h | h <;> subst i <;> exact ⟨_, rfl⟩

theorem right1 (C : V → Bool) (x y : Int) :
    pick (bits C x y patch3) r1 = dn C (x+(-1)) (y+(0)) := by
  unfold bits dn
  rw [pick_encode]
  · have e : r1.filterMap (fun i => patch3[i]?) = patch1.map (RhombRows.shift (-1) (0)) := by decide
    rw [e, encode_map]
    congr 1
    funext v
    rw [shift_shift]
  · intro i hi
    simp [r1] at hi
    rcases hi with h | h | h | h | h | h | h | h | h | h | h | h <;> subst i <;> exact ⟨_, rfl⟩

#print axioms left1
#print axioms right1

def l2 : List Nat := [9,10,11,12,13,14,0,1,2,6,7,8]
def r2 : List Nat := [6,7,8,3,4,5,15,16,17,9,10,11]
theorem left2 (C : V → Bool) (x y : Int) :
    pick (bits C x y patch4) l2 = up C x y := by
  unfold bits up
  rw [pick_encode]
  · rfl
  · intro i hi
    simp [l2] at hi
    rcases hi with h | h | h | h | h | h | h | h | h | h | h | h <;> subst i <;> exact ⟨_, rfl⟩

theorem right2 (C : V → Bool) (x y : Int) :
    pick (bits C x y patch4) r2 = dn C (x+(0)) (y+(-1)) := by
  unfold bits dn
  rw [pick_encode]
  · have e : r2.filterMap (fun i => patch4[i]?) = patch1.map (RhombRows.shift (0) (-1)) := by decide
    rw [e, encode_map]
    congr 1
    funext v
    rw [shift_shift]
  · intro i hi
    simp [r2] at hi
    rcases hi with h | h | h | h | h | h | h | h | h | h | h | h <;> subst i <;> exact ⟨_, rfl⟩

#print axioms left2
#print axioms right2

theorem count_exact0 (C : V → Bool) (x y : Int) :
    countBits (up C x y) = countTri C x y 0 := by
  unfold countBits countTri up bits
  rw [encode_bit _ patch0 0 ⟨0,0,0,0⟩ (by decide), encode_bit _ patch0 1 ⟨0,0,0,1⟩ (by decide), encode_bit _ patch0 2 ⟨0,0,0,2⟩ (by decide)]
  simp [RhombRows.shift]
#print axioms count_exact0

theorem count_exact1 (C : V → Bool) (x y : Int) :
    countBits (dn C x y) = countTri C x y 1 := by
  unfold countBits countTri dn bits
  rw [encode_bit _ patch1 0 ⟨0,0,1,0⟩ (by decide), encode_bit _ patch1 1 ⟨0,0,1,1⟩ (by decide), encode_bit _ patch1 2 ⟨0,0,1,2⟩ (by decide)]
  simp [RhombRows.shift]
#print axioms count_exact1

end RhombIntegrated


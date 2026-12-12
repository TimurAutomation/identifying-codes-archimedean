import RhombGeometryR048
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace RhombCertificate

/-- Finite decision trees over Boolean variables, with integral terminals.
    All subsequent computation is transparent to the kernel. -/
inductive Tree (α : Type) where
  | leaf : Int → Tree α
  | node : α → Tree α → Tree α → Tree α
  deriving Inhabited

def Tree.eval (x : α → Bool) : Tree α → Int
  | .leaf n => n
  | .node i l r => if x i then r.eval x else l.eval x

def Tree.mapVar (f : α → β) : Tree α → Tree β
  | .leaf n => .leaf n
  | .node i l r => .node (f i) (l.mapVar f) (r.mapVar f)

theorem Tree.eval_mapVar (t : Tree α) (f : α → β) (x : β → Bool) :
    (t.mapVar f).eval x = t.eval (fun i => x (f i)) := by
  induction t with
  | leaf n => rfl
  | node i l r hl hr => simp [mapVar, eval, hl, hr]

def Tree.neg : Tree α → Tree α
  | .leaf n => .leaf (-n)
  | .node i l r => .node i l.neg r.neg

theorem Tree.eval_neg (t : Tree α) (x : α → Bool) :
    t.neg.eval x = -(t.eval x) := by
  induction t with
  | leaf n => rfl
  | node i l r hl hr =>
    simp [neg,eval,hl,hr]
    cases x i <;> rfl

def Tree.upper : Tree α → Int
  | .leaf n => n
  | .node _ l r => max l.upper r.upper

theorem Tree.eval_le_upper (t : Tree α) (x : α → Bool) :
    t.eval x ≤ t.upper := by
  induction t with
  | leaf n => exact Int.le_refl _
  | node i l r hl hr =>
    simp only [eval,upper]
    split
    · exact Int.le_trans hr (Int.le_max_right _ _)
    · exact Int.le_trans hl (Int.le_max_left _ _)

/-- Restriction is correct even for an unordered decision tree. -/
def Tree.restrict (i : Nat) (b : Bool) : Tree Nat → Tree Nat
  | .leaf n => .leaf n
  | .node j l r =>
    if i = j then (if b then r else l)
    else .node j (l.restrict i b) (r.restrict i b)

theorem Tree.eval_restrict (t : Tree Nat) (x : Nat → Bool) (i : Nat) (b : Bool)
    (h : x i = b) : (t.restrict i b).eval x = t.eval x := by
  induction t with
  | leaf n => rfl
  | node j l r hl hr =>
    by_cases e : i = j
    · subst j
      simp only [restrict, if_pos rfl, eval, h]
      cases b <;> rfl
    · simp [restrict,e,eval,hl,hr]

def total (x : Nat → Bool) (ts : List (Tree Nat)) : Int :=
  (ts.map (Tree.eval x)).sum

def ceiling (ts : List (Tree Nat)) : Int :=
  (ts.map Tree.upper).sum

theorem total_le_ceiling (x : Nat → Bool) (ts : List (Tree Nat)) :
    total x ts ≤ ceiling ts := by
  induction ts with
  | nil => exact Int.le_refl _
  | cons t ts ih =>
    simp only [total,ceiling,List.map_cons,List.sum_cons] at *
    have h := t.eval_le_upper x
    omega

theorem total_restrict (x : Nat → Bool) (ts : List (Tree Nat))
    (i : Nat) (b : Bool) (h : x i = b) :
    total x (ts.map (Tree.restrict i b)) = total x ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    simp only [List.map_cons,total,List.sum_cons] at *
    rw [Tree.eval_restrict t x i b h]
    omega

/-- Sound pruning: a necessary constraint with nonpositive ceiling is impossible;
    otherwise the sum of the individual ceilings bounds the target.
    If neither test succeeds, cover both assignments of the next bit.
    Fuel exhaustion is false, never accepted. -/
def check : Nat → List (Tree Nat) → List (Tree Nat) → Int → Bool
  | 0, cs, ts, k =>
    cs.any (fun c => decide (c.upper ≤ 0)) || decide (ceiling ts ≤ k)
  | n+1, cs, ts, k =>
    cs.any (fun c => decide (c.upper ≤ 0)) || decide (ceiling ts ≤ k) ||
      (check n (cs.map (Tree.restrict n false)) (ts.map (Tree.restrict n false)) k &&
       check n (cs.map (Tree.restrict n true)) (ts.map (Tree.restrict n true)) k)

theorem no_excluded (cs : List (Tree Nat)) (x : Nat → Bool)
    (hc : ∀ c ∈ cs, 0 < c.eval x) :
    cs.any (fun c => decide (c.upper ≤ 0)) = false := by
  cases h : cs.any (fun c => decide (c.upper ≤ 0))
  · rfl
  · obtain ⟨c,hm,he⟩ := List.any_eq_true.mp h
    have hu := of_decide_eq_true he
    have hv := hc c hm
    have hh := c.eval_le_upper x
    omega

theorem check_sound (n : Nat) (cs ts : List (Tree Nat)) (k : Int)
    (h : check n cs ts k = true) (x : Nat → Bool)
    (hc : ∀ c ∈ cs, 0 < c.eval x) : total x ts ≤ k := by
  induction n generalizing cs ts with
  | zero =>
    simp only [check, no_excluded cs x hc, Bool.false_or, decide_eq_true_eq] at h
    exact Int.le_trans (total_le_ceiling x ts) h
  | succ n ih =>
    simp only [check, no_excluded cs x hc, Bool.false_or, Bool.or_eq_true,
      Bool.and_eq_true, decide_eq_true_eq] at h
    rcases h with hu | ⟨hl,hr⟩
    · exact Int.le_trans (total_le_ceiling x ts) hu
    · have hrest (b : Bool) (hb : x n = b) :
          ∀ c ∈ cs.map (Tree.restrict n b), 0 < c.eval x := by
        intro c hm
        obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hm
        rw [Tree.eval_restrict t x n b hb]
        exact hc t ht
      cases hb : x n
      · have he := ih _ _ hl (hrest false hb)
        rwa [total_restrict x ts n false hb] at he
      · have he := ih _ _ hr (hrest true hb)
        rwa [total_restrict x ts n true hb] at he

/-- A mask is hit iff some selected input bit belongs to it.
    Only the necessary direction is used in the certificate. -/
def maskTree : Nat → Nat → Tree Nat
  | 0, _ => .leaf 0
  | n+1, r =>
    if r.testBit n then .node n (maskTree n r) (.leaf 1)
    else maskTree n r

theorem maskTree_pos (n r : Nat) (x : Nat → Bool)
    (i : Nat) (hi : i < n) (hr : r.testBit i = true) (hx : x i = true) :
    0 < (maskTree n r).eval x := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : i = n
    · subst i
      simp [maskTree,hr,Tree.eval,hx]
    · have hin : i<n := by omega
      have hh := ih hin
      cases e : r.testBit n
      · simpa [maskTree,e] using hh
      · simp only [maskTree,e,if_true,Tree.eval]
        cases x n <;> simp [hh]

theorem mask_nonzero_pos (n z r : Nat) (hr : r < 2^n)
    (h : z &&& r ≠ 0) : 0 < (maskTree n r).eval z.testBit := by
  obtain ⟨i,hi⟩ := Nat.exists_testBit_of_ne_zero h
  rw [Nat.testBit_and, Bool.and_eq_true] at hi
  have hin : i < n := by
    by_cases hn : i < n
    · exact hn
    · exfalso
      have hle : n ≤ i := by omega
      have hp : 2^n ≤ 2^i := Nat.pow_le_pow_right (by decide) hle
      have hf := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hr hp)
      rw [hf] at hi
      simp at hi
  exact maskTree_pos n r z.testBit i hin hi.2 hi.1

def maskTrees (n : Nat) (rs : List Nat) : List (Tree Nat) :=
  rs.map (maskTree n)

theorem maskTrees_pos (n z : Nat) (rs : List Nat)
    (hb : ∀ r ∈ rs, r < 2^n)
    (h : rs.all (fun r => (z &&& r) != 0) = true) :
    ∀ c ∈ maskTrees n rs, 0 < c.eval z.testBit := by
  intro c hc
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hc
  have he := List.all_eq_true.mp h r hr
  have hn : z &&& r ≠ 0 := by simpa using he
  exact mask_nonzero_pos n z r (hb r hr) hn

theorem testBit_pick (z : Nat) (is : List Nat) (i : Nat) (hi : i < is.length) :
    (RhombIntegrated.pick z is).testBit i = z.testBit is[i] := by
  induction is generalizing i with
  | nil => simp at hi
  | cons a as ih =>
    cases i with
    | zero =>
      rw [Nat.testBit_zero]
      cases h : z.testBit a <;> simp [RhombIntegrated.pick,h] <;> omega
    | succ i =>
      have h' : i<as.length := by simpa using hi
      rw [Nat.testBit_succ]
      have e : RhombIntegrated.pick z (a::as) / 2 = RhombIntegrated.pick z as := by
        cases h : z.testBit a <;> simp [RhombIntegrated.pick,h] <;> omega
      rw [e]
      exact ih i h'

#print axioms check_sound
#print axioms maskTrees_pos
#print axioms testBit_pick

end RhombCertificate

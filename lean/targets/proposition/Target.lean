import Mathlib

/- Game definitions adapted from TrureTuring's ManabeRestrictedAmalgamationNim.lean
   at 127a4c4469f9961df7d842b65d95551a569210a7. -/

/-- The minimum natural number missing from the set of option values. -/
noncomputable def ManabeRestrictedAmalgamationNim.mex (values : Set ℕ) : ℕ :=
  sInf {g : ℕ | g ∉ values}

/-- The union of the six sets of options in Definition 5. -/
def ManabeRestrictedAmalgamationNim.move (x y z : ℕ) : Set (ℕ × ℕ × ℕ) :=
  {q | (∃ u, u < x ∧ q = (u, y, z)) ∨
    (∃ v, v < y ∧ q = (x, v, z)) ∨
    (∃ w, w < z ∧ q = (x, y, w)) ∨
    (2 ≤ x ∧ 2 ≤ y ∧ (q = (x + y, 0, z) ∨ q = (0, x + y, z))) ∨
    (2 ≤ y ∧ 2 ≤ z ∧ (q = (x, y + z, 0) ∨ q = (x, 0, y + z))) ∨
    (2 ≤ x ∧ 2 ≤ z ∧ (q = (x + z, y, 0) ∨ q = (0, y, x + z)))}

/-- The total number of stones plus the number of nonempty piles. -/
def ManabeRestrictedAmalgamationNim.size (x y z : ℕ) : ℕ :=
  x + y + z + (if x = 0 then 0 else 1) + (if y = 0 then 0 else 1) + (if z = 0 then 0 else 1)

open ManabeRestrictedAmalgamationNim (mex move size)

/-- The Grundy number is the mex of the option values. Each legal move lowers the measure. -/
noncomputable def ManabeRestrictedAmalgamationNim.grundy (x y z : ℕ) : ℕ :=
  mex {g | ∃ q ∈ move x y z,
    g = if size q.1 q.2.1 q.2.2 < size x y z then
      ManabeRestrictedAmalgamationNim.grundy q.1 q.2.1 q.2.2 else 0}
termination_by size x y z

open ManabeRestrictedAmalgamationNim (grundy)

/-- Manabe's Conjecture 1, parts (i) and (ii). -/
def wishpool_target_prop : Prop :=
  ∀ x y z n : ℕ,
    (grundy x y z = 2 * n → x ^^^ y ^^^ z = 2 * n ∨ x ^^^ y ^^^ z = 2 * n + 1) ∧
    (grundy x y z = 2 * n + 1 → x ^^^ y ^^^ z = 2 * n ∨ x ^^^ y ^^^ z = 2 * n + 1)

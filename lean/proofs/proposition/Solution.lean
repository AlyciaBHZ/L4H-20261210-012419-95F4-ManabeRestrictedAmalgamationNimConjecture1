-- trureturing-ref: 127a4c4469f9961df7d842b65d95551a569210a7
import Target
import D5.S0.Certificates.Games.ManabeRestrictedAmalgamationNim

open ManabeRestrictedAmalgamationNim (grundy mex move size)

local notation "upstreamGrundy" =>
  D5.S0.Certificates.Games.ManabeRestrictedAmalgamationNim.grundy

private theorem grundy_eq_upstream (x y z : ℕ) :
    grundy x y z = upstreamGrundy x y z := by
  induction hSize : size x y z using Nat.strong_induction_on generalizing x y z with
  | h m ih =>
    have optionValue_eq (q : ℕ × ℕ × ℕ) :
        (if size q.1 q.2.1 q.2.2 < size x y z then
          grundy q.1 q.2.1 q.2.2 else 0) =
        (if size q.1 q.2.1 q.2.2 < size x y z then
          upstreamGrundy q.1 q.2.1 q.2.2 else 0) := by
      by_cases hq : size q.1 q.2.1 q.2.2 < size x y z
      · simpa only [if_pos hq] using
          ih (size q.1 q.2.1 q.2.2) (hSize ▸ hq) q.1 q.2.1 q.2.2 rfl
      · simp only [if_neg hq]
    rw [grundy, upstreamGrundy]
    change
      mex {g | ∃ q ∈ move x y z,
        g = if size q.1 q.2.1 q.2.2 < size x y z then
          grundy q.1 q.2.1 q.2.2 else 0} =
      mex {g | ∃ q ∈ move x y z,
        g = if size q.1 q.2.1 q.2.2 < size x y z then
          upstreamGrundy q.1 q.2.1 q.2.2 else 0}
    apply congrArg mex
    apply Set.ext
    intro g
    simp only [Set.mem_setOf_eq, optionValue_eq]

theorem wishpool_solution : wishpool_target_prop := by
  intro x y z n
  rw [grundy_eq_upstream x y z]
  exact D5.S0.Certificates.Games.ManabeRestrictedAmalgamationNim.result x y z n

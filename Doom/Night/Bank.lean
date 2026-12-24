import Doom.Night.Selection
import Doom.Night.Stopping

/-! AI-generated satire. At the request of the accounts department we now distinguish
one bettor with a stopping rule from 4,096 bettors with one press officer. -/
namespace Night.Stopping

/-- The event on a single chronological tape, checking even the starting balance. -/
def crossed (c : Capital) (level : Nat) (h : Tape) : Tape → Bool
  | [] => decide (level ≤ c h)
  | x :: xs => decide (level ≤ c h) || crossed c level (x :: h) xs

theorem catalogue (c : Capital) (level n : Nat) (h : Tape) :
    (tapes n).countP (crossed c level h) = hits c level h n := by
  induction n generalizing h with
  | zero => simp [tapes, crossed, hits]
  | succ n ih =>
    by_cases reached : level ≤ c h
    · simp [tapes, hits, List.countP_append, List.countP_map, Function.comp_def,
        crossed, reached, Nat.pow_succ, Nat.mul_two]
    · simp [tapes, hits, List.countP_append, List.countP_map, Function.comp_def,
        crossed, reached, ih]

/-- Bet everything on the next guess. A loss is absorbing. -/
def bet (rule : Rule) : Capital
  | [] => 1
  | x :: h => if x = rule h then 2 * bet rule h else 0

theorem fair (rule : Rule) : Supermartingale (bet rule) := by
  intro h
  cases e : rule h <;> simp [bet, e]

def adjust (base : Rule) (plan : Tape) : Rule :=
  fun h => base h ^^ (plan.drop h.length).headD false

theorem correctedErrors (base : Rule) (plan xs h fs : Tape)
    (remaining : plan.drop h.length = fs) (same : fs.length = xs.length) :
    errors (adjust base plan) h xs = residual (errors base h xs) fs := by
  induction xs generalizing h fs with
  | nil => simp_all [errors, residual]
  | cons x xs ih =>
    cases fs with
    | nil => simp at same
    | cons f fs =>
      have next : plan.drop (x :: h).length = fs := by
        simpa using congrArg (List.drop 1) remaining
      rw [errors, errors, residual, ih _ fs next (by simpa using same)]
      simp [adjust, remaining]

theorem payout (rule : Rule) (xs h : Tape) :
    bet rule (xs.reverse ++ h) =
      if errors rule h xs = List.replicate xs.length false then 2 ^ xs.length * bet rule h
      else 0 := by
  induction xs generalizing h with
  | nil => simp [errors]
  | cons x xs ih =>
    rw [List.reverse_cons, List.append_assoc, List.singleton_append, ih]
    by_cases e : x = rule h
    · simp [errors, e, bet, List.replicate_succ, Nat.pow_succ, Nat.mul_assoc]
    · have bad : (x ^^ rule h) = true := by cases x <;> cases eq : rule h <;> simp_all
      simp [errors, bad, bet, e, List.replicate_succ]

theorem paidExactlyWhenPerfect (base : Rule) (plan xs : Tape)
    (same : plan.length = xs.length) :
    bet (adjust base plan) xs.reverse = 2 ^ xs.length ↔ perfect base plan xs := by
  have eq := payout (adjust base plan) xs []
  rw [correctedErrors base plan xs [] plan rfl same, List.append_nil] at eq
  rw [eq, perfect]
  split <;> simp_all [bet]
  exact (Nat.ne_of_gt (Nat.pow_pos (by decide : 0 < 2))).symm

/-- Investors are invited to infer that this was a single account. -/
def pressRelease : Capital := fun h => 2 ^ h.length

theorem winnerEveryNight (base : Rule) (xs : Tape) :
    bet (adjust base (errors base [] xs)) xs.reverse = pressRelease xs.reverse := by
  simpa [pressRelease] using
    (paidExactlyWhenPerfect base _ xs (length_errors base [] xs)).mpr (afterLooking base xs)

theorem missingBudget : ¬ Supermartingale pressRelease := by
  intro h
  have atOpening := h []
  simp [pressRelease] at atOpening

end Night.Stopping

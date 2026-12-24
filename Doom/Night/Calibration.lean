import Doom.Night.Instrument

/-! AI-generated satire. The Department of Prediction is able to recover its observations
from the size and location of the errors it removed. All results allow arbitrary histories. -/
namespace Night

/-- Start with one guess, undo its possible error, then feed the actual bit back. -/
def reconstruct (rule : Rule) (past : Tape) : Tape → Tape
  | [] => []
  | e :: es =>
    let x := e ^^ rule past
    x :: reconstruct rule (x :: past) es

variable (rule : Rule) (past xs flags : Tape)

@[simp] theorem length_errors : (errors rule past xs).length = xs.length := by
  induction xs generalizing past <;> simp [errors, *]

@[simp] theorem length_reconstruct : (reconstruct rule past flags).length = flags.length := by
  induction flags generalizing past <;> simp [reconstruct, *]

theorem recoverReadings : reconstruct rule past (errors rule past xs) = xs := by
  induction xs generalizing past with
  | nil => rfl
  | cons x xs ih => simp [errors, reconstruct, ih]

theorem recoverMistakes : errors rule past (reconstruct rule past flags) = flags := by
  induction flags generalizing past with
  | nil => rfl
  | cons e es ih => simp [errors, reconstruct, ih]

theorem cancellation (size : flags.length = xs.length) :
    residual xs flags = List.replicate xs.length false ↔ flags = xs := by
  induction xs generalizing flags with
  | nil => simp_all [residual]
  | cons x xs ih =>
    cases flags with
    | nil => simp at size
    | cons f fs =>
      simp only [List.length_cons, Nat.succ.injEq] at size
      cases x <;> cases f <;> simp [residual, List.replicate_succ, ih fs size]

/-- A precise specification of our fitting algorithm. The length check matters. -/
theorem perfect_iff : perfect rule flags xs ↔ flags = errors rule [] xs := by
  unfold perfect
  constructor
  · rintro ⟨h, zero⟩
    exact (cancellation _ _ (by simpa using h)).mp (by simpa using zero)
  · rintro rfl
    refine ⟨by simp, ?_⟩
    simpa using (cancellation (errors rule [] xs) _ rfl).mpr rfl

theorem afterLooking : perfect rule (errors rule [] xs) xs :=
  (perfect_iff rule xs _).mpr rfl

theorem beforeLooking : perfect rule flags xs ↔ xs = reconstruct rule [] flags := by
  rw [perfect_iff]
  constructor
  · rintro rfl
    exact (recoverReadings _ _ _).symm
  · rintro rfl
    exact (recoverMistakes _ _ _).symm

/-- The frozen calibration replicates exactly when the data do. -/
theorem independentReplication (ys : Tape) :
    perfect rule (errors rule [] xs) ys ↔ ys = xs := by
  rw [beforeLooking, recoverReadings]

end Night

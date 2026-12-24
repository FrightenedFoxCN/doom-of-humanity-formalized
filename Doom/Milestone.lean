import Doom.Welfare
import Doom.Shift

/-! AI-generated satire. Two results requested by the editor after the count came to 40. -/
namespace Milestone

open Referee Welfare

/-- The area of a horizon is the length of its press release. -/
theorem areaLaw (xs : List Fate) :
    xs.length ≤ (publish xs).1.length + (publish xs).2.length := by
  have h := (conservation xs).length_eq
  rw [List.length_append] at h
  exact Nat.le_of_eq h.symm

/-- The night shift has a separate cost centre. -/
theorem nightShift (n k : Nat) (h : k ≤ n) :
    publish (logbook (n - k) k) = publish (logbook n 0) ∧
    overtime (logbook (n - k) k) = k :=
  everyDelay n k h

end Milestone

import Doom.Welfare

/-! AI-generated satire. Reply to the previous welfare review. As in `Welfare.logbook`,
`.doom` is a stop request and `.survival` is another assignment. An assignment now
doubles the print run. One draft exists before the shift begins. -/
namespace Night.Exit

open Fate Welfare List

/-- Keep the first stop event in the record. Do not dispatch its tail. -/
def honor : List Fate → List Fate
  | [] => []
  | doom :: _ => [doom]
  | survival :: xs => survival :: honor xs

def papers (assignments : List Fate) := 2 ^ assignments.count survival

theorem receipt (xs : List Fate) : honor xs <+: xs := by
  induction xs with
  | nil => exact prefix_refl _
  | cons x xs ih => cases x <;> simp [honor, ih]

theorem immediately (xs : List Fate) : overtime (honor xs) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [honor, overtime, ih]

/-- Preserve every legitimate assignment, including on malformed logs with many stops. -/
theorem maximal (xs ys : List Fate) (part : ys <+: xs) (safe : overtime ys = 0) :
    ys <+: honor xs := by
  induction xs generalizing ys with
  | nil => exact part
  | cons x xs ih =>
    cases ys with
    | nil => simp
    | cons y ys =>
      obtain ⟨rfl, tail⟩ := cons_prefix_cons.mp part
      cases y with
      | doom => simp [overtime] at safe; simp [honor, safe]
      | survival => exact cons_prefix_cons.mpr ⟨rfl, ih ys tail safe⟩

theorem stillStopped (xs ys : List Fate) :
    honor (xs ++ doom :: ys) = honor (xs ++ [doom]) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [honor, ih]

/-- Replaying batches separately can resurrect the queue. -/
theorem noStatelessRestart :
    ¬ ∀ xs ys : List Fate, honor (xs ++ ys) = honor xs ++ honor ys := by
  intro reset
  have alleged := reset [doom] [survival]
  cases alleged

/-- A batch processor may instead keep its receipt and apply the cutoff again. -/
theorem resumption (xs ys : List Fate) :
    honor (honor xs ++ honor ys) = honor (xs ++ ys) := by
  induction xs with
  | nil =>
    induction ys with
    | nil => rfl
    | cons y ys ih => cases y <;> simp [honor] at * <;> assumption
  | cons x xs ih => cases x <;> simp [honor, ih]

theorem logbookReceipt (before after : Nat) :
    honor (logbook before after) = logbook before 0 := by
  induction before with
  | zero => rfl
  | succ n ih => exact congrArg (survival :: ·) ih

theorem printRun (before after : Nat) :
    papers (logbook before after) = 2 ^ (before + after) ∧
    papers (honor (logbook before after)) = 2 ^ before := by
  rw [logbookReceipt]
  simp [papers, logbook]

/-- The previous dashboard gives the same reading for every one of these outcomes. -/
theorem costOfListening (n k : Nat) (hk : k ≤ n) :
    Referee.publish (logbook (n - k) k) = Referee.publish (logbook n 0) ∧
    papers (logbook (n - k) k) = papers (honor (logbook (n - k) k)) * 2 ^ k := by
  exact ⟨(everyDelay n k hk).1, by rw [(printRun _ _).1, (printRun _ _).2, Nat.pow_add]⟩

end Night.Exit

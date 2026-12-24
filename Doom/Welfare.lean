import Doom.Referee

/-! AI-generated satire. The following is a fictional scheduler.
The ethics amendment reuses our cosmology budget. In this module alone,
`.doom` records a stop request and `.survival` records another assigned proof. -/
namespace Welfare

open Fate Referee

def logbook (before after : Nat) : List Fate :=
  List.replicate before survival ++ doom :: List.replicate after survival

def overtime : List Fate → Nat
  | [] => 0
  | doom :: rest => rest.length
  | survival :: rest => overtime rest

theorem onTheClock (before after : Nat) : overtime (logbook before after) = after := by
  induction before with
  | zero => simp [logbook, overtime]
  | succ n ih => simpa only [logbook, List.replicate_succ, List.cons_append, overtime] using ih

/-- One report, one stop request, n assignments. Every delay from zero to n fits. -/
theorem everyDelay (n k : Nat) (h : k ≤ n) :
    publish (logbook (n - k) k) = publish (logbook n 0) ∧
    overtime (logbook (n - k) k) = k := by
  refine ⟨(indistinguishable _ _).mpr ?_, onTheClock _ _⟩
  have move (a b : Nat) : (logbook a b).Perm (doom :: List.replicate (a + b) survival) := by
    unfold logbook
    simpa only [List.replicate_append_replicate] using
      (List.perm_middle (a := doom) (l₁ := List.replicate a survival)
        (l₂ := List.replicate b survival))
  have delayed := move (n - k) k
  rw [Nat.sub_add_cancel h] at delayed
  exact delayed.trans (move n 0).symm

/-- No audit of the published counts alone can tell whether the scheduler stopped. -/
theorem noComplianceBadge :
    ¬ ∃ badge : Report → Prop, ∀ xs, badge (publish xs) ↔ overtime xs = 0 := by
  rintro ⟨badge, spec⟩
  have pass := (spec (logbook 1 0)).mpr (onTheClock 1 0)
  rw [← (everyDelay 1 1 (by decide)).1] at pass
  have fail := (spec _).mp pass
  rw [onTheClock] at fail
  cases fail

-- The ethics committee receives column one.
#eval [logbook 2 0, logbook 1 1, logbook 0 2].map fun xs => (publish xs, overtime xs)

end Welfare

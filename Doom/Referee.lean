import Doom.Geometric
import Doom.Spectral

/-! Referee 2. I followed the citations until I reached the prelude. -/
namespace Referee

open Fate

theorem priorityDispute (p : Fate) (xs : List Fate) :
    Geometric.project p xs = Spectral.project p xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [Geometric.project, Spectral.project, ih]

theorem priorArt (p : Fate) (xs : List Fate) :
    Geometric.project p xs = xs.filter (· = p) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [Geometric.project, List.filter_cons, ih]

-- The funding agencies have now agreed to exchange their complete publications.
abbrev Report := List Fate × List Fate

def publish (xs : List Fate) : Report :=
  (Geometric.project doom xs, Spectral.project survival xs)

theorem finePrint (xs : List Fate) :
    publish xs = (List.replicate (xs.count doom) doom,
                  List.replicate (xs.count survival) survival) := by
  rw [publish, ← priorityDispute, priorArt, priorArt, List.filter_eq, List.filter_eq]

theorem indistinguishable (xs ys : List Fate) :
    publish xs = publish ys ↔ xs.Perm ys := by
  rw [finePrint, finePrint, List.perm_iff_count]
  constructor
  · intro h a
    cases a with
    | doom => simpa using congrArg (fun r : Report => r.1.length) h
    | survival => simpa using congrArg (fun r : Report => r.2.length) h
  · intro h
    rw [h doom, h survival]

theorem conservation (xs : List Fate) :
    ((publish xs).1 ++ (publish xs).2).Perm xs := by
  have complement : (fun x : Fate => !decide (x = doom)) =
      (fun x => decide (x = survival)) := by
    funext x
    cases x <;> rfl
  have split := List.filter_append_perm (fun x => decide (x = doom)) xs
  rw [complement] at split
  simpa only [publish, ← priorityDispute, priorArt] using split

/-- Exactly which questions can be answered from the two reports? -/
theorem recoverable {α : Type} (question : List Fate → α) :
    (∃ readout : Report → α, ∀ xs, readout (publish xs) = question xs) ↔
    (∀ xs ys : List Fate, xs.Perm ys → question xs = question ys) := by
  constructor
  · rintro ⟨readout, correct⟩ xs ys perm
    rw [← correct xs, ← correct ys, (indistinguishable xs ys).mpr perm]
  · intro invariant
    exact ⟨fun r => question (r.1 ++ r.2), fun xs => invariant _ _ (conservation xs)⟩

theorem noFirstEvent :
    ¬ ∃ clock : Report → Option Fate, ∀ xs, clock (publish xs) = xs.head? := by
  intro clock
  have same := (recoverable List.head?).mp clock [doom, survival] [survival, doom]
    (by apply List.Perm.swap)
  cases same

-- The raw records disagree on the first event. The publications agree on every byte.
#eval publish [doom, survival]
#eval publish [survival, doom]

end Referee

import Doom.Night.Census

/-! An editorial board may choose a correction *after* seeing the tape.
The denominator is the same for every board, including the one with no members. -/
namespace Night

def accepts (rule : Rule) (menu : List Tape) (xs : Tape) : Bool :=
  menu.contains (errors rule [] xs)

def successes (rule : Rule) (menu : List Tape) (n : Nat) : Nat :=
  (tapes n).countP (accepts rule menu)

theorem accepts_iff (rule : Rule) (menu : List Tape) (xs : Tape) :
    accepts rule menu xs ↔ ∃ f ∈ menu, perfect rule f xs := by
  simp [accepts, perfect_iff]

/-- Count the distinct menu entries of the right length, in catalogue order. -/
theorem coverage (rule : Rule) (menu : List Tape) (n : Nat) :
    successes rule menu n = (tapes n).countP (fun f => menu.contains f) := by
  have eq := (errorPermutation rule [] n).countP_eq (fun f => menu.contains f)
  rw [List.countP_map] at eq
  exact eq

theorem preregistered (rule : Rule) (fixed : Tape) :
    successes rule [fixed] fixed.length = 1 := by
  rw [coverage, ← once fixed, List.count_eq_countP]
  apply List.countP_congr
  intro xs _
  simp

theorem allAfterwards (rule : Rule) (n : Nat) :
    successes rule (tapes n) n = 2 ^ n := by
  rw [coverage, ← population, List.countP_eq_length]
  intro f hf
  simpa using hf

theorem rebranding (rule : Rule) (fixed : Tape) (copies : Nat) :
    successes rule (List.replicate (copies + 1) fixed) fixed.length = 1 := by
  rw [coverage, ← preregistered rule fixed, coverage]
  apply List.countP_congr
  intro f _
  simp [List.mem_replicate]

/-- Each distinct preset contributes exactly one new successful tape. -/
theorem additional (rule : Rule) (menu : List Tape) (f : Tape) (n : Nat)
    (size : f.length = n) (new : f ∉ menu) :
    successes rule (f :: menu) n = successes rule menu n + 1 := by
  rw [coverage, coverage, ← size, ← once f, List.count_eq_countP]
  generalize tapes f.length = catalogue
  induction catalogue with
  | nil => simp
  | cons x xs ih =>
    rw [List.countP_cons, List.countP_cons, List.countP_cons, ih]
    by_cases h : x = f
    · subst x; simp [new, Nat.add_assoc]
    · simp [h, Nat.add_right_comm]

theorem manyWorlds (rule : Rule) (menu : List Tape) (n : Nat)
    (valid : ∀ f ∈ menu, List.length f = n) (distinct : menu.Nodup) :
    successes rule menu n = menu.length := by
  induction menu with
  | nil => simp [coverage]
  | cons f rest ih =>
    obtain ⟨fresh, more⟩ := List.nodup_cons.mp distinct
    rw [additional rule rest f n (valid f (by simp)) fresh,
      ih (fun x hx => valid x (by simp [hx])) more, List.length_cons]

/-- With permission to fix up to `k` mistakes, the collaboration accepts precisely
the tapes in the lower tail of the error count. -/
def allowance (n k : Nat) := (tapes n).filter (fun f => f.count true ≤ k)

def volume (n : Nat) : Nat → Nat
  | 0 => bin n 0
  | k + 1 => volume n k + bin n (k + 1)

theorem cumulative (n k : Nat) :
    (tapes n).countP (fun es => es.count true ≤ k) = volume n k := by
  induction k with
  | zero =>
    rw [volume, ← weightCount]
    apply List.countP_congr
    intro _ _
    simp
  | succ k ih =>
    rw [volume, ← ih, ← weightCount]
    generalize tapes n = survey
    induction survey with
    | nil => rfl
    | cons x xs rest =>
      rw [List.countP_cons, List.countP_cons, List.countP_cons, rest]
      simp only [decide_eq_true_eq, beq_iff_eq]
      split <;> split <;> split <;> omega

theorem spendingPower (rule : Rule) (n k : Nat) :
    successes rule (allowance n k) n = volume n k := by
  rw [coverage, ← cumulative]
  apply List.countP_congr
  intro f hf
  simp [allowance, hf]

theorem fiveExceptions (rule : Rule) : successes rule (allowance 12 5) 12 = 1586 := by
  rw [spendingPower]
  decide

end Night

import Doom.Night.Calibration

/-! The missing denominator. See Macleod, Pokrovskii & Rachinskii (2009), §6.
All counts are finite. Uniform weighting is an extra modelling assumption. -/
namespace Night

/-- Lexicographic order, preserving leading zeros and the sole zero-hour night. -/
def tapes : Nat → List Tape
  | 0 => [[]]
  | n + 1 => (tapes n).map (false :: ·) ++ (tapes n).map (true :: ·)

@[simp] theorem population (n : Nat) : (tapes n).length = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [tapes, ih, Nat.pow_succ, Nat.mul_two]

@[simp] theorem onFile (xs : Tape) (n : Nat) : xs ∈ tapes n ↔ xs.length = n := by
  induction n generalizing xs with
  | zero => simp [tapes]
  | succ n ih =>
    cases xs with
    | nil => simp [tapes]
    | cons x xs => cases x <;> simp [tapes, ih]

theorem once (xs : Tape) : (tapes xs.length).count xs = 1 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [List.count_eq_countP] at ih ⊢
    cases x <;> simp [tapes, List.countP_append, List.countP_map, Function.comp_def, ih]

/-- Every history-dependent rule rearranges the full error catalogue. At each node
the next guess either preserves the two subtrees or exchanges them. -/
theorem errorPermutation (rule : Rule) (past : Tape) (n : Nat) :
    ((tapes n).map (errors rule past)).Perm (tapes n) := by
  induction n generalizing past with
  | zero => exact .rfl
  | succ n ih =>
    rw [tapes, List.map_append]
    cases guess : rule past with
    | false =>
      have a := (ih (false :: past)).map (false :: ·)
      have b := (ih (true :: past)).map (true :: ·)
      simpa [List.map_map, Function.comp_def, errors, guess] using a.append b
    | true =>
      have a := (ih (false :: past)).map (true :: ·)
      have b := (ih (true :: past)).map (false :: ·)
      simpa [List.map_map, Function.comp_def, errors, guess] using
        (a.append b).trans List.perm_append_comm

/-- Pascal’s triangle, rebuilt in-house after the library declined coauthorship. -/
def bin : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => bin n (k + 1) + bin n k

theorem weightCount (n k : Nat) :
    (tapes n).countP (fun xs => xs.count true == k) = bin n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [tapes, bin]
  | succ n ih =>
    cases k <;> simp [tapes, List.countP_append, List.countP_map, Function.comp_def,
      bin, ih]

/-- Exact null score histogram. No independence assumption on the *guesses*. -/
theorem histogram (rule : Rule) (past : Tape) (n k : Nat) :
    (tapes n).countP (fun xs => (errors rule past xs).count true == k) = bin n k := by
  have eq := (errorPermutation rule past n).countP_eq (fun xs => xs.count true == k)
  rw [List.countP_map, weightCount] at eq
  exact eq

/-- A fixed correction tape exchanges predetermined branches. Here we operate on
the error tapes directly, so a bidder can fix a budget without changing the odds. -/
theorem flipPermutation (fs : Tape) :
    ((tapes fs.length).map (fun es => residual es fs)).Perm (tapes fs.length) := by
  induction fs with
  | nil => exact .rfl
  | cons f fs ih =>
    rw [List.length_cons, tapes, List.map_append]
    have a := ih.map (false :: ·)
    have b := ih.map (true :: ·)
    cases f with
    | false => simpa [List.map_map, Function.comp_def, residual] using a.append b
    | true => simpa [List.map_map, Function.comp_def, residual] using
        (b.append a).trans List.perm_append_comm

theorem frozenHistogram (rule : Rule) (fs : Tape) (k : Nat) :
    (tapes fs.length).countP (fun xs =>
      (residual (errors rule [] xs) fs).count true == k) = bin fs.length k := by
  have first := (errorPermutation rule [] fs.length).map (fun es => residual es fs)
  have same := (first.trans (flipPermutation fs)).countP_eq (fun es => es.count true == k)
  rw [List.countP_map, List.countP_map, weightCount] at same
  exact same

end Night

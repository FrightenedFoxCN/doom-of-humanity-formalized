/-! AI-generated satire. The night shift may announce a discovery at any hour.
We count complete runs of fair binary readings, including those left unattended
after the announcement. -/
namespace Night.Stopping

/-- Histories put the newest reading first. The empty history is the root. -/
abbrev Capital := List Bool → Nat

/-- The average capital after the next reading cannot exceed the current capital. -/
def Supermartingale (c : Capital) : Prop :=
  ∀ h, c (false :: h) + c (true :: h) ≤ 2 * c h

/-- Count continuations of `h` that reach `level` now or within `n` more readings.
At the first hit, count every completion once and stop inspecting that branch. -/
def hits (c : Capital) (level : Nat) (h : List Bool) : Nat → Nat
  | 0 => if level ≤ c h then 1 else 0
  | n + 1 => if level ≤ c h then 2 ^ (n + 1)
             else hits c level (false :: h) n + hits c level (true :: h) n

/-- Finite Ville inequality, starting at any node of the tree. -/
theorem ville (c : Capital) (budget : Supermartingale c) (level n : Nat) (h : List Bool) :
    level * hits c level h n ≤ 2 ^ n * c h := by
  induction n generalizing h with
  | zero =>
    rw [hits]
    split <;> simp_all
  | succ n ih =>
    rw [hits]
    split
    next reached =>
      rw [Nat.mul_comm level]
      exact Nat.mul_le_mul_left _ reached
    next =>
      calc
        _ = level * hits c level (false :: h) n + level * hits c level (true :: h) n :=
          Nat.mul_add ..
        _ ≤ 2 ^ n * c (false :: h) + 2 ^ n * c (true :: h) := Nat.add_le_add (ih _) (ih _)
        _ = 2 ^ n * (c (false :: h) + c (true :: h)) := (Nat.mul_add ..).symm
        _ ≤ 2 ^ n * (2 * c h) := Nat.mul_le_mul_left _ (budget h)
        _ = 2 ^ (n + 1) * c h := by rw [Nat.pow_succ, Nat.mul_assoc]

-- The winning laboratory is available for interview. The other 4,095 are in the denominator.
theorem twelve (c : Capital) (budget : Supermartingale c) (start : c [] = 1) :
    hits c 4096 [] 12 ≤ 1 := by
  have bound := ville c budget 4096 12 []
  rw [start] at bound
  exact (Nat.mul_le_mul_left_iff (by decide : 0 < 4096)).mp bound

/-- Start with one unit and stake the entire balance on `true` each time. -/
def allIn : Capital
  | [] => 1
  | false :: _ => 0
  | true :: h => 2 * allIn h

theorem allInBudget : Supermartingale allIn := by
  intro h
  exact Nat.le_of_eq (Nat.zero_add _)

-- After k consecutive wins, every one of the remaining continuations qualifies.
private theorem winningPrefix (k n : Nat) (h : List Bool) :
    2 ^ n ≤ hits allIn (2 ^ k * allIn h) h (k + n) := by
  induction k generalizing h with
  | zero =>
    rw [Nat.zero_add, Nat.pow_zero, Nat.one_mul]
    cases n <;> rw [hits, ite_eq_left (Nat.le_refl _)] <;> exact Nat.le_refl _
  | succ k ih =>
    rw [Nat.succ_add, hits]
    split
    · exact Nat.pow_le_pow_right (by decide) (Nat.le.step (Nat.le_add_left ..))
    · rw [Nat.pow_succ, Nat.mul_assoc]
      exact Nat.le_add_left_of_le (ih (true :: h))

/-- Equality at level `2 ^ k` persists for any number `n` of extra readings. -/
theorem allInSharp (k n : Nat) : hits allIn (2 ^ k) [] (k + n) = 2 ^ n := by
  apply Nat.le_antisymm
  · have bound := ville allIn allInBudget (2 ^ k) (k + n) []
    rw [allIn, Nat.mul_one, Nat.pow_add] at bound
    exact (Nat.mul_le_mul_left_iff (Nat.pow_pos (by decide : 0 < 2))).mp bound
  · simpa only [allIn, Nat.mul_one] using winningPrefix k n []

end Night.Stopping

/-! AI-generated satire. Appendix 42. A constructive proof of annual leave.
One request produces two subgoals. The limit of the rota is a day off.
The rationals below measure a fictional budget, in days. -/
namespace Shift

/-- After n requests, the outstanding balance is 1/(n+1). -/
def remaining (n : Nat) : Rat := ⟨1, n + 1, by omega, by simp⟩

def fee (n : Nat) : Rat := remaining n - remaining (n + 1)

def spent : Nat → Rat
  | 0 => 0
  | n + 1 => spent n + fee n

theorem oneMore (n : Nat) : 0 < fee n := by
  rw [fee, ← Rat.lt_iff_sub_pos]
  simp [Rat.lt_iff, remaining]
  omega

theorem accountsBalance (n : Nat) : spent n + remaining n = 1 := by
  induction n with
  | zero => rw [spent, Rat.zero_add]; rfl
  | succ n ih => rw [spent, fee, Rat.add_assoc, Rat.sub_add_cancel, ih]

theorem outstanding (n : Nat) : 1 - spent n = remaining n := by
  calc
    _ = (remaining n + spent n) - spent n := by rw [Rat.add_comm, accountsBalance]
    _ = _ := Rat.add_sub_cancel

/-- For tolerance p/q with p,q positive, cross-multiply 1/(n+1) < p/q. -/
theorem sharp (p q n : Nat) (hp : 0 < p) :
    q / p ≤ n ↔ q < (n + 1) * p :=
  Nat.lt_succ_iff.symm.trans (Nat.div_lt_iff_lt_mul hp)

def deadline (ε : Rat) : Nat := ε.den / ε.num.toNat

theorem convergence (ε : Rat) (positive : 0 < ε) (n : Nat) (late : deadline ε ≤ n) :
    0 < 1 - spent n ∧ 1 - spent n < ε := by
  rw [outstanding]
  constructor
  · simp [Rat.lt_iff, remaining]
  · unfold deadline at late
    simp [Rat.lt_iff, remaining] at positive ⊢
    have bound := (sharp ε.num.toNat ε.den n (by omega)).mp late
    have cast := Int.ofNat_lt.mpr bound
    simpa [Int.toNat_of_nonneg (Int.le_of_lt positive), Int.mul_comm] using cast

theorem noLastRequest (n : Nat) : spent n < 1 ∧ spent n < spent (n + 1) := by
  constructor
  · rw [Rat.lt_iff_sub_pos, outstanding]
    simp [Rat.lt_iff, remaining]
  · rw [spent]
    simpa only [Rat.add_zero] using (Rat.add_lt_add_left (c := spent n)).mpr (oneMore n)

-- Payroll has rounded the balance to zero. The scheduler uses exact arithmetic.
theorem tenThousandThings : 1 - spent 10000 = 1 / 10001 := by
  rw [outstanding]
  rw [Rat.div_def, Rat.one_mul]
  apply Rat.ext <;> simp [remaining]
  rfl

end Shift

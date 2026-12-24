import Doom.Night.Run
import Doom.Night.Census

/-! AI-generated satire. A period found in the analysis pipeline.
The error map is the binary reflected Gray transform. See OEIS A007886. -/
namespace Night.Recurrence

def readBit (xs : Tape) (i : Nat) : Bool := xs[i]?.getD false

/-- Publish the errors of the errors until the original data reappear. -/
def revise : Nat → Tape → Tape
  | 0, xs => xs
  | n + 1, xs => Run.baseline (revise n xs)

@[simp] theorem width (n : Nat) (xs : Tape) : (revise n xs).length = xs.length := by
  induction n <;> simp [revise, Run.baseline, *]

theorem rounds (m n : Nat) (xs : Tape) : revise (m + n) xs = revise n (revise m xs) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.add_succ, revise, ih, revise]

theorem firstDifference (xs h : Tape) (i : Nat) (hi : i < xs.length) :
    readBit (errors persistence h xs) i =
      (readBit xs i ^^ if 1 ≤ i then readBit xs (i - 1) else persistence h) := by
  induction xs generalizing h i with
  | nil => simp at hi
  | cons x xs ih =>
    cases i with
    | zero => rfl
    | succ i =>
      rw [errors]
      change readBit (errors persistence (x :: h) xs) i = _
      rw [ih (x :: h) i (by simpa using hi)]
      cases i <;> rfl

/-- Over two symbols, squaring a difference doubles the distance between its terms. -/
theorem doubling (k : Nat) (xs : Tape) (i : Nat) (hi : i < xs.length) :
    readBit (revise (2 ^ k) xs) i =
      (readBit xs i ^^ if 2 ^ k ≤ i then readBit xs (i - 2 ^ k) else false) := by
  induction k generalizing xs i with
  | zero => exact firstDifference xs [] i hi
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_two, rounds, ih _ i (by simpa using hi), ih _ _ hi]
    by_cases near : 2 ^ k ≤ i
    · have earlier := Nat.lt_of_le_of_lt (Nat.sub_le i (2 ^ k)) hi
      rw [ite_eq_left near, ite_eq_left near, ih xs (i - 2 ^ k) earlier]
      by_cases far : 2 ^ k + 2 ^ k ≤ i
      · rw [ite_eq_left far, ite_eq_left (show 2 ^ k ≤ i - 2 ^ k by omega), Nat.sub_sub]
        simp
      · simp [far, show ¬ 2 ^ k ≤ i - 2 ^ k by omega]
    · simp [near, show ¬ 2 ^ k + 2 ^ k ≤ i by omega]

/-- The transform returns after 2^k steps precisely when the nonzero suffix fits. -/
theorem returns (k : Nat) (xs : Tape) :
    revise (2 ^ k) xs = xs ↔ ∀ j, j + 2 ^ k < xs.length → readBit xs j = false := by
  constructor
  · intro h j hj
    have atJ := doubling k xs (j + 2 ^ k) hj
    rw [h, ite_eq_left (by omega), Nat.add_sub_cancel] at atJ
    cases b : readBit xs j <;> cases c : readBit xs (j + 2 ^ k) <;> simp_all
  · intro h
    apply List.ext_getElem (width _ _)
    intro i h₁ h₂
    have hbit := doubling k xs i h₂
    have eq : readBit (revise (2 ^ k) xs) i = readBit xs i := by
      rw [hbit]
      split
      · rw [h (i - 2 ^ k) (by omega)]; simp
      · simp
    simpa only [readBit, List.getElem?_eq_getElem h₁, List.getElem?_eq_getElem h₂,
      Option.getD_some] using eq

/-- Periods survive taking multiples, and hence taking remainders. -/
theorem multiple {xs : Tape} {m : Nat} (hm : revise m xs = xs) (k : Nat) :
    revise (m * k) xs = xs := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Nat.mul_succ, rounds, ih, hm]

theorem common {xs : Tape} (m n : Nat) (hm : revise m xs = xs) (hn : revise n xs = xs) :
    revise (m.gcd n) xs = xs := by
  induction m, n using Nat.gcd.induction with
  | H0 n => simpa using hn
  | H1 m n _ ih =>
    rw [Nat.gcd_rec]
    apply ih _ hm
    conv at hn => lhs; arg 1; rw [← Nat.div_add_mod n m]
    rwa [rounds, multiple hm] at hn

/-- A proper divisor of 2^(k+1) divides 2^k. An odd cofactor would be coprime
to the whole power and would force the divisor to be the whole number. -/
theorem half {d k : Nat} (hd : d ∣ 2 ^ (k+1)) (proper : d ≠ 2 ^ (k+1)) : d ∣ 2 ^ k := by
  obtain ⟨q, hq⟩ := hd
  by_cases even : 2 ∣ q
  · obtain ⟨b, rfl⟩ := even
    refine ⟨b, ?_⟩
    apply Nat.mul_right_cancel (by decide : 0 < 2)
    rw [← Nat.pow_succ, hq, Nat.mul_comm 2 b, Nat.mul_assoc]
  · have cop : Nat.Coprime 2 q := by
      unfold Nat.Coprime
      rw [Nat.gcd_rec, show q % 2 = 1 by omega, Nat.gcd_one_left]
    have back : 2 ^ (k+1) ∣ d := (cop.pow_left (k+1)).dvd_of_dvd_mul_right ⟨1, by simp [hq]⟩
    exact False.elim (proper (Nat.dvd_antisymm ⟨q, hq⟩ back))

/-- A return at a power of two, and a failure one octave lower, settle all periods. -/
theorem exactPeriod {xs : Tape} {k : Nat} (yes : revise (2 ^ (k+1)) xs = xs)
    (no : revise (2 ^ k) xs ≠ xs) (p : Nat) :
    revise p xs = xs ↔ 2 ^ (k+1) ∣ p := by
  constructor
  · intro hp
    have fixes := common (2 ^ (k+1)) p yes hp
    have h : (2 ^ (k+1)).gcd p = 2 ^ (k+1) := by
      apply Decidable.byContradiction
      intro smaller
      obtain ⟨q, hq⟩ := half (Nat.gcd_dvd_left _ _) smaller
      exact no (hq.symm ▸ multiple fixes q)
    exact h ▸ Nat.gcd_dvd_right (2 ^ (k+1)) p
  · rintro ⟨k, rfl⟩
    exact multiple yes k

theorem sixteen (xs : Tape) (len : xs.length = 12) (j : Nat)
    (early : j < 4) (lamp : readBit xs j = true) (p : Nat) :
    revise p xs = xs ↔ 16 ∣ p := by
  apply exactPeriod (k := 3)
  · exact (returns 4 xs).mpr (by intro i hi; omega)
  · intro h
    have dark := (returns 3 xs).mp h j (by omega)
    simp [lamp] at dark

theorem twoIndependentConfirmations (p : Nat) :
    (revise p Run.discovery = Run.discovery ↔ 16 ∣ p) ∧
    (revise p Run.replication = Run.replication ↔ 16 ∣ p) :=
  ⟨sixteen _ (by decide) 0 (by decide) (by decide) p,
   sixteen _ (by decide) 3 (by decide) (by decide) p⟩

/-- A short period requires darkness in the leading positions. -/
def quiet : Nat → Tape → Bool
  | 0, _ => true
  | _ + 1, [] => true
  | n + 1, x :: xs => !x && quiet n xs

theorem quiet_iff (n : Nat) (xs : Tape) :
    quiet n xs ↔ ∀ j, j < n → readBit xs j = false := by
  induction n generalizing xs with
  | zero => simp [quiet]
  | succ n ih =>
    cases xs with
    | nil => simp [quiet, readBit]
    | cons x xs =>
      simp only [quiet, Bool.and_eq_true, Bool.not_eq_true', ih]
      constructor
      · rintro ⟨head, tail⟩ (_ | j) hj
        · exact head
        · exact tail j (by omega)
      · intro h
        exact ⟨h 0 (by omega), fun j hj => h (j + 1) (by omega)⟩

theorem quietCount (n m : Nat) : (tapes n).countP (quiet m) = 2 ^ (n - m) := by
  induction n generalizing m with
  | zero => cases m <;> simp [tapes, quiet]
  | succ n ih =>
    cases m with
    | zero => simp [show quiet 0 = (fun _ => true) from rfl]
    | succ m =>
      rw [tapes, List.countP_append, List.countP_map, List.countP_map]
      simp [Function.comp_def, quiet, ih]

/-- Fixed points of the iterate, including tapes with a shorter period. -/
theorem fixedCount (n k : Nat) :
    (tapes n).countP (fun xs => revise (2 ^ k) xs == xs) = 2 ^ min n (2 ^ k) := by
  rw [← Nat.sub_sub_eq_min, ← quietCount]
  apply List.countP_congr
  intro xs hx
  rw [beq_iff_eq, returns, quiet_iff, (onFile _ _).mp hx]
  simp only [Nat.lt_sub_iff_add_lt]

theorem periodTest (xs : Tape) (len : xs.length = 12) :
    revise 8 xs ≠ xs ↔ ∀ p, revise p xs = xs ↔ 16 ∣ p := by
  constructor
  · intro no
    have yes := (returns 4 xs).mpr (by intro j hj; omega)
    exact exactPeriod (k := 3) yes no
  · intro h short
    have impossible := (h 8).mp short
    omega

theorem movingCount (n k : Nat) :
    (tapes n).countP (fun xs => !(revise (2 ^ k) xs == xs)) = 2 ^ n - 2 ^ min n (2 ^ k) := by
  have counts := List.length_eq_countP_add_countP (l := tapes n) (fun xs => revise (2 ^ k) xs == xs)
  rw [population, fixedCount] at counts
  rw [Nat.sub_eq_of_eq_add' counts]
  apply List.countP_congr
  intro xs _
  simp

theorem almostAll : (tapes 12).countP (fun xs => !(revise 8 xs == xs)) = 3840 := by
  have count := movingCount 12 3
  rw [show (2 : Nat) ^ 3 = 8 from rfl] at count
  exact count

end Night.Recurrence

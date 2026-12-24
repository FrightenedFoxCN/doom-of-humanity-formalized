import Doom

/-! AI-generated satire. First observation of the geometric vacuum. -/
namespace Geometric

def project (p : Fate) : List Fate → List Fate
  | [] => []
  | x :: xs => if x = p then x :: project p xs else project p xs

variable (p : Fate) (xs ys : List Fate)

theorem bigBang : project p [] = [] := rfl

theorem firstLight : project p [p] = [p] := by simp [project]

theorem darkSector (x : Fate) (h : x ≠ p) : project p [x] = [] := by
  simp [project, h]

theorem superposition : project p (xs ++ ys) = project p xs ++ project p ys := by
  induction xs with
  | nil => rfl
  | cons x xs ih => by_cases h : x = p <;> simp [project, h, ih]

theorem fieldEquation (x : Fate) : x ∈ project p xs ↔ x ∈ xs ∧ x = p := by
  induction xs with
  | nil => simp [project]
  | cons y ys ih =>
    by_cases h : y = p <;> simp [project, h, ih] <;> grind

theorem universalAgreement : Fits p (project p xs) := by
  intro x hx
  exact ((fieldEquation p xs x).mp hx).2.symm

theorem equilibrium : project p xs = xs ↔ Fits p xs := by
  constructor
  · intro h
    exact h ▸ universalAgreement p xs
  · induction xs with
    | nil => intro _; rfl
    | cons x xs ih =>
      intro fit
      have hx := (fit x (by simp)).symm
      have tail : Fits p xs := fun y hy => fit y (by simp [hy])
      rw [project, ite_eq_left hx, ih tail]

theorem eternalInflation : project p (project p xs) = project p xs :=
  (equilibrium p _).mpr (universalAgreement p xs)

-- A distinct prediction for each funding agency.
theorem extinction : Fits .doom (project .doom xs) := universalAgreement _ _
theorem survival : Fits .survival (project .survival xs) := universalAgreement _ _

end Geometric

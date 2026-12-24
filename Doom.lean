-- An AI wrote this satire of AI-generated physics. The empty dataset is intentional.
inductive Fate where
  | doom
  | survival
  deriving DecidableEq, Repr

def Fits (prediction : Fate) (data : List Fate) : Prop :=
  ∀ result ∈ data, prediction = result

def observations : List Fate := []

theorem doomOfHumanity : Fits .doom observations := by
  simp [Fits, observations]

theorem survivalOfHumanity : Fits .survival observations := by
  simp [Fits, observations]

-- The first data point is a breaking change.
theorem conditionsForConsensus (data : List Fate) :
    (Fits .doom data ∧ Fits .survival data) ↔ data = [] := by
  constructor
  · intro ⟨doom, survival⟩
    cases data with
    | nil => rfl
    | cons result rest =>
      have observed : result ∈ result :: rest := by simp
      have impossible := (doom result observed).trans (survival result observed).symm
      cases impossible
  · intro empty
    simp [empty, Fits]

#print axioms doomOfHumanity
#print axioms survivalOfHumanity
#print axioms conditionsForConsensus

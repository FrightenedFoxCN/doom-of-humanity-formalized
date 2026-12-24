import Doom.Night.Run

/-! Peer review by falsification. If the most marketable sentence in the paper
ever gets past the kernel, this test turns red. -/
open Night Night.Run

/--
error: Tactic `decide` proved that the proposition
  replication = discovery
is false
-/
#guard_msgs in
example : perfect persistence calibration replication := by
  rw [frozen, baseline, independentReplication]
  decide

example : ¬ perfect persistence calibration replication := smallPrint

-- A zero-length plan must not win by scoring zero hours.
example : ¬ perfect persistence [] discovery := by
  rw [perfect_iff]
  decide

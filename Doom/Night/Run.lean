import Doom.Night.Calibration

/-! The two instruments are actual commits in this repository. The sky is fictional. -/
namespace Night.Run

def lamps (s : String) : Tape := s.toList.map (· == '1')

def discovery := lamps "111101100111"   -- f6752b5
def replication := lamps "000111111101" -- 1fdb8f8
def calibration := lamps "100011010100"

#guard (include_str "../../night/frozen.txt").trimAscii.toString == display calibration
#guard display discovery == "111101100111"
#guard display replication == "000111111101"

/-- The data desk insists on counting hits as positive results. -/
def hits (xs : Tape) := xs.count false

def baseline (xs : Tape) := errors persistence [] xs
def corrected (xs : Tape) := residual (baseline xs) calibration

theorem frozen : calibration = baseline discovery := by decide

theorem headline : perfect persistence calibration discovery := by
  rw [frozen]
  exact afterLooking _ _

theorem smallPrint : ¬ perfect persistence calibration replication := by
  rw [frozen, baseline, independentReplication]
  decide

theorem fourScores :
    (hits (baseline discovery), hits (corrected discovery),
     hits (baseline replication), hits (corrected replication)) = (7, 12, 9, 4) := by
  decide

theorem suppressedData : reconstruct persistence [] calibration = discovery := by
  rw [frozen, baseline, recoverReadings]

end Night.Run

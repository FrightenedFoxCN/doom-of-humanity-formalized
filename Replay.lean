import Doom.Night.Bank
import Doom.Night.Run
import Doom.Night.Recurrence

/-! AI-generated satire. No file writes, wall-clock waits or network requests. -/
open Night Night.Run

def payoutFor (xs : Tape) : Nat :=
  Stopping.bet (Stopping.adjust persistence calibration) xs.reverse

def row (xs : Tape) : String :=
  String.intercalate "," [display xs, display (baseline xs), display (corrected xs),
    toString (hits (baseline xs)), toString (hits (corrected xs)), toString (payoutFor xs)]

def readout (label : String) (xs : Tape) : IO Unit := do
  IO.println s!"{label}  {display xs}    {hits (baseline xs)}/12 → {hits (corrected xs)}/12    balance {payoutFor xs}"

def report : IO Unit := do
  IO.println "OVERNIGHT OBSERVATORY    /    AI-generated satire    /    synthetic readings"
  IO.println s!"Frozen corrections   {display calibration}"
  readout "A · fit     " discovery
  readout "B · holdout " replication
  IO.println s!"Reconstructed A      {display (reconstruct persistence [] calibration)}"
  IO.println ""
  let survey := tapes 12
  let fixed := survey.countP fun xs => hits (corrected xs) == 12
  let winners := survey.countP fun xs => (baseline xs).count true ≤ 5
  let flexible := survey.countP fun xs =>
    hits (residual (baseline xs) (baseline xs)) == 12
  IO.println s!"Perfect tapes out of {survey.length} under the uniform comparison"
  IO.println s!"One frozen correction plan            {fixed}"
  IO.println s!"Choose up to five flips after seeing  {winners}"
  IO.println s!"Choose any flips after seeing         {flexible}"
  IO.println ""
  let one := Stopping.hits (Stopping.bet (Stopping.adjust persistence calibration)) 4096 [] 12
  let many := Stopping.hits Stopping.pressRelease 4096 [] 12
  IO.println s!"Tapes reaching 4096    one account {one}    publicity office {many}"
  let movements := survey.countP (fun xs => Recurrence.revise 8 xs != xs)
  IO.println s!"Tapes with least period 16 under repeated analysis    {movements}"
  IO.println "Replication failed. Production continued."

def main (args : List String) : IO UInt32 := do
  match args with
  | [] => report
  | ["--orbit"] =>
    IO.println "revision,discovery,replication"
    for i in [:17] do
      let a := display (Recurrence.revise i discovery)
      let b := display (Recurrence.revise i replication)
      IO.println s!"{i},{a},{b}"
  | ["--csv"] =>
    IO.println "tape,baseline_errors,frozen_errors,baseline_hits,frozen_hits,balance"
    for xs in tapes 12 do IO.println (row xs)
  | [input] =>
    unless input.length == 12 && input.toList.all (fun c => c == '0' || c == '1') do
      IO.eprintln "Supply twelve binary digits, --orbit or --csv."
      return 2
    let xs := lamps input
    readout "Your tape   " xs
    IO.println s!"Corrections required for a fresh 12/12    {display (baseline xs)}"
  | _ =>
    IO.eprintln "Usage: lake env lean --run Replay.lean [--csv | --orbit | 001100110011]"
    return 2
  return 0

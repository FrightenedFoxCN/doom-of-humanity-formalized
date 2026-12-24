import Lean
import Doom.Night.Run
import Doom.Night.Census
import Doom.Night.Exit

/-! AI-generated satire. This optional print run issues one theorem per possible tape
up to the stop request. Every theorem says the same thing about run A. Only the
address on the envelope depends on the observation. -/
open Lean Night

namespace Press

def address (xs : Tape) : Name :=
  if xs.isEmpty then `Proceedings.draft else .str `Proceedings ("paper_" ++ display xs)

def stopAfter : IO Nat := do
  let some input ← IO.getEnv "NIGHT_STOP_AFTER" | return 12
  if let some h := input.toNat? then
    if h ≤ 12 then return h
  throw (IO.userError "NIGHT_STOP_AFTER must be an integer from 0 to 12")

end Press

set_option maxHeartbeats 6000000 in
run_cmd do
  let stop ← Press.stopAfter
  let queue := Welfare.logbook stop (12 - stop)
  let receipt := Exit.honor queue
  let hours := receipt.count Fate.survival
  let edition := (tapes hours).map Press.address
  unless hours == stop && Welfare.overtime receipt == 0 do
    throwError "The scheduler has resumed after a stop request."
  Elab.Command.liftCoreM do
    let source ← getConstInfo ``Night.Run.headline
    for name in edition do
      -- The ordinary kernel checks every new theorem declaration.
      addDecl (.thmDecl { name, levelParams := [], type := source.type,
                          value := mkConst source.name })

  -- Due diligence. Count the names by reading the declarations back from Lean.
  let mut names : Std.HashSet Name := {}
  let mut statements : Std.HashSet Expr := {}
  let mut bodies : Std.HashSet Expr := {}
  let permitted := #[``propext, ``Classical.choice, ``Quot.sound]
  for name in edition do
    let .thmInfo paper ← getConstInfo name | throwError "Missing publication {name}"
    names := names.insert name
    statements := statements.insert paper.type
    bodies := bodies.insert paper.value
    for ax in ← collectAxioms name do
      unless permitted.contains ax do throwError "{name} relies on {ax}"
  unless names.size == Exit.papers receipt && statements.size == 1 && bodies.size == 1 do
    throwError "An original result may have entered the proceedings."
  logInfo m!"Hours authorized {hours}/12. Rounds cancelled {12 - hours}."
  let labelCount := if names.size == 1 then "theorem name" else "theorem names"
  logInfo m!"{names.size} {labelCount} / {statements.size} statement / {bodies.size} proof body"
  let label := Press.address (Run.replication.take hours)
  let .thmInfo sample ← getConstInfo label | throwError "Missing holdout paper"
  logInfo m!"theorem {label} : {sample.type} := {sample.value}"

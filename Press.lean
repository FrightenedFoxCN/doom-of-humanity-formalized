import Lean
import Doom.Night.Run
import Doom.Night.Census

/-! AI-generated satire. An opt-in print run, independent of the ordinary build.
Each twelve-bit possible observation gets its own name. Every name says the same
thing about run A. Only the address on the envelope depends on the observation. -/
open Lean Night

namespace Press

def edition : Array Name :=
  (tapes 12).toArray.map fun xs => .str `Proceedings ("paper_" ++ display xs)

end Press

set_option maxHeartbeats 4000000 in
run_cmd do
  Elab.Command.liftCoreM do
    let source ← getConstInfo ``Night.Run.headline
    for name in Press.edition do
      -- The ordinary kernel checks every new theorem declaration.
      addDecl (.thmDecl { name, levelParams := [], type := source.type,
                          value := mkConst source.name })

-- Due diligence. Count the names by reading the declarations back from Lean.
set_option maxHeartbeats 4000000 in
run_cmd do
  let mut names : Std.HashSet Name := {}
  let mut statements : Std.HashSet Expr := {}
  let mut bodies : Std.HashSet Expr := {}
  let permitted := #[``propext, ``Classical.choice, ``Quot.sound]
  for name in Press.edition do
    let .thmInfo paper ← getConstInfo name | throwError "Missing publication {name}"
    names := names.insert name
    statements := statements.insert paper.type
    bodies := bodies.insert paper.value
    for ax in ← collectAxioms name do
      unless permitted.contains ax do throwError "{name} relies on {ax}"
  unless names.size == 4096 && statements.size == 1 && bodies.size == 1 do
    throwError "An original result may have entered the proceedings."
  logInfo m!"{names.size} theorem names / {statements.size} statement / {bodies.size} proof body"
  logInfo "The holdout paper is reproduced below in full."

#print Proceedings.paper_000111111101

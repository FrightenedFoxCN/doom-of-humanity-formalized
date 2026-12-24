import Lean
import Doom.Milestone
import Doom.Night.Run
import Doom.Night.Recurrence
import Doom.Night.Bank
import Doom.Night.Exit

/-! Referee 3 checks imported declarations, including generated equations and
private lemmas. The optional press separately checks the aliases it emits. -/
open Lean

run_cmd do
  let header := (← getEnv).header
  let permitted := #[``propext, ``Classical.choice, ``Quot.sound]
  let mut modules : Nat := 0
  for mod in header.modules, data in header.moduleData do
    if !(`Doom).isPrefixOf mod.module then continue
    modules := modules + 1
    let mut checked : Nat := 0
    for info in data.constants do
      if let .axiomInfo _ := info then throwError "Local axiom {info.name}"
      if !info.isTheorem then continue
      for ax in ← collectAxioms info.name do
        unless permitted.contains ax do throwError "{info.name} depends on {ax}"
      checked := checked + 1
    logInfo m!"checked {mod.module} ({checked} theorem declarations including auxiliaries)"
  unless modules > 0 do throwError "Nothing was reviewed."
  logInfo m!"Audited {modules} modules. Claims about the universe still require a universe."

import Lean
import Doom.Milestone

/-! Automated referee. The editor supplies the list of results.
Distinct names count separately, even when their statements coincide. -/
open Lean

run_cmd do
  let results : Array Name := #[
    ``doomOfHumanity,
    ``survivalOfHumanity,
    ``conditionsForConsensus,
    ``Geometric.bigBang,
    ``Geometric.firstLight,
    ``Geometric.darkSector,
    ``Geometric.superposition,
    ``Geometric.fieldEquation,
    ``Geometric.universalAgreement,
    ``Geometric.equilibrium,
    ``Geometric.eternalInflation,
    ``Geometric.extinction,
    ``Geometric.survival,
    ``Spectral.zeroMode,
    ``Spectral.groundState,
    ``Spectral.massGap,
    ``Spectral.linearity,
    ``Spectral.spectralTheorem,
    ``Spectral.universalAgreement,
    ``Spectral.equilibrium,
    ``Spectral.decoherence,
    ``Spectral.extinction,
    ``Spectral.survival,
    ``Referee.priorityDispute,
    ``Referee.priorArt,
    ``Referee.finePrint,
    ``Referee.indistinguishable,
    ``Referee.conservation,
    ``Referee.recoverable,
    ``Referee.noFirstEvent,
    ``Shift.oneMore,
    ``Shift.accountsBalance,
    ``Shift.outstanding,
    ``Shift.sharp,
    ``Shift.convergence,
    ``Shift.noLastRequest,
    ``Shift.tenThousandThings,
    ``Welfare.onTheClock,
    ``Welfare.everyDelay,
    ``Welfare.noComplianceBadge,
    ``Milestone.areaLaw,
    ``Milestone.nightShift
  ]
  unless results.size == 42 && results.toList.eraseDups.length == 42 do
    throwError "The abstract requires exactly 42 distinct theorem names."
  let allowed := #[``propext, ``Classical.choice, ``Quot.sound]
  for name in results do
    unless ((← getEnv).find? name).any (·.isTheorem) do
      throwError "{name} is not a theorem"
    let axioms ← collectAxioms name
    for ax in axioms do
      unless allowed.contains ax do
        throwError "{name} depends on {ax}"
    logInfo m!"{name}  {axioms}"
  logInfo m!"{results.size} theorem names accepted. The manuscript was not an input."

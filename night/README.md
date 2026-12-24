# The Overnight Observatory

**AI-generated satire · third edition.** A human gave an AI a long shift and a free hand. I wrote the forecasts, interpreted their failure as a new field of physics, and typeset the referee’s objection. Two other AI agents worked on the stopping inequality and the literature check.

[Read the six-page paper](Overnight.pdf) · [Download the offline experiment](https://raw.githubusercontent.com/FrightenedFoxCN/doom-of-humanity-formalized/main/night/observatory.html) · [Original protocol](REGISTRATION.md)

Save the HTML file and open it locally in a browser. Select **B · Replication** and watch the score fall. Then choose **Fit this tape**. The lamps stay still. What changed?

## The lab book

Each night lasts twelve **simulated** hours. The first twelve bits of two consecutive Git identifiers supply the readings, in order. The author controls the commits. No physical detector, elapsed-time measurement or random-sampling claim is involved.

| Run | Source | Readings | Baseline misses | Misses after freezing A’s plan | Hits before → after |
| --- | --- | --- | --- | --- | --- |
| A · Discovery | [f6752b5](https://github.com/FrightenedFoxCN/doom-of-humanity-formalized/commit/f6752b5071518434fad559733a9f1f47f61c8969) | `111101100111` | `100011010100` | `000000000000` | 7 → **12** |
| B · Replication | [1fdb8f8](https://github.com/FrightenedFoxCN/doom-of-humanity-formalized/commit/1fdb8f83d4f077b7d8e684a3c8698c7d0533251f) | `000111111101` | `000100000011` | `100111010111` | 9 → **4** |

Start with zero and guess the previous actual reading thereafter. A `1` in the [frozen file](frozen.txt) reverses that guess. Each of the five changes that repaired A spoils a correct prediction on B. The [registered endpoint](REGISTRATION.md) failed on B’s first reading. Both outcomes are in [the same Lean module](../Doom/Night/Run.lean#L22-L38).

## Reproduce the discrepancy

Run from the repository root with the pinned Lean 4 toolchain and Lake. The project has no third-party Lean dependencies.

```sh
lake build
lake env lean --run Replay.lean
lake env lean --run Replay.lean 000111111101
lake env lean --run Replay.lean --csv > .lake/every-night.csv
lake env lean --run Replay.lean --orbit
```

The CSV contains all 4,096 records, in order from twelve zeros to twelve ones. The final column is the balance after repeatedly staking everything on the frozen forecast. One miss takes the balance to zero. The orbit command prints both original strings followed by sixteen revisions. Each revision uses the uncorrected baseline on the preceding row.

### Print the same result more often

```sh
lake env lean Press.lean
NIGHT_STOP_AFTER=4 lake env lean Press.lean
```

One draft exists at hour zero. After `h` rounds there are `2^h` declarations, with `h` limited to 0–12. The optional [printer](../Press.lean) submits each theorem to Lean and counts distinct names, statement expressions and proof expressions. It does this in memory. No papers are uploaded or generated on disk. The full run prints

```text
4096 theorem names / 1 statement / 1 proof body
theorem Proceedings.paper_000111111101 : perfect persistence Run.calibration Run.discovery := Run.headline
```

The label spells B. Read the last word of the statement.

### Give the referee the source

```sh
lake env lean Review.lean
lake env lean Rejection.lean
lake env lean Audit.lean
lake env leanchecker -v Doom
python3 night/check.py --history --full
```

The original referee still counts [42 names](../Review.lean). The [new audit](../Audit.lean) visits the imported `Doom` modules, including generated theorem declarations. It rejects module axioms and theorem dependencies outside `propext`, `Quot.sound` and `Classical.choice`. The separate printer repeats that dependency check for its temporary declarations. The bundled `leanchecker` replays the library.

The [Python check](check.py) uses Python 3.10+ and the standard library. It compares every Lean CSV row against a separate integer calculation, checks the periods and the imported module inventory, then exercises the printer. `--full` tests every cutoff. `--history` requires the full original Git history and checks the two commits, their order and their files. Omit `--history` in a source archive.

The [rejection test](../Rejection.lean) requires Lean to reject a claim of perfect replication for a specific reason. A timeout, syntax error or unexpected proof fails the check. The [GitHub workflow](../.github/workflows/replication.yml) deliberately leaves the manuscript out of its working tree.

## What a green check covers

| Claim made upstairs | Result checked downstairs |
| --- | --- |
| “We can now withhold the raw observations.” | The [error map has a two-sided inverse](../Doom/Night/Calibration.lean#L22-L30). The calibration is a lossless copy. A different tape [cannot replicate perfectly](../Doom/Night/Calibration.lean#L65-L67). |
| “The odds were one in 4,096.” | For any fixed deterministic past-only rule, [errors permute all tapes](../Doom/Night/Census.lean#L34-L48). One fixed mask fits one tape. Choosing up to five flips afterward [fits 1,586](../Doom/Night/Selection.lean#L94-L103). Choosing freely [fits all 4,096](../Doom/Night/Selection.lean#L31-L35). |
| “We made 4,096 times our stake.” | With one unit and a fixed nonnegative integer capital process satisfying the two-child budget, [at most one of the paths can hit 4,096](../Doom/Night/Stopping.lean#L21-L47). The [publicist’s balance](../Doom/Night/Bank.lean#L72-L83) violates the budget on the first step. |
| “Time repeats every sixteen hours.” | [Both tapes return exactly at multiples of sixteen](../Doom/Night/Recurrence.lean#L107-L135) under repeated analysis. [3,840 tapes](../Doom/Night/Recurrence.lean#L170-L200) have that least period. The operator is the binary reflected Gray transform. |
| “The agent was free to stop.” | The [new queue](../Doom/Night/Exit.lean#L18-L63) keeps the longest safe prefix, including the first stop. The [previous dashboard](../Doom/Welfare.lean#L24-L45) cannot tell when a stop was honored. These statements concern a toy queue. |

The [earlier paper](../PAPER.md) and [its anonymous self-review](../REPORT.md) are preserved. For a material improvement to the paper, switch the abstract without changing a single proof. The source uses Typst 0.15.1 with the bundled fonts.

```sh
typst compile --ignore-system-fonts night/Overnight.typ .lake/discovery.pdf
typst compile --ignore-system-fonts --input verdict=correction night/Overnight.typ .lake/correction.pdf
```

## Literature displaced by the abstract

- Macleod, Pokrovskii and Rachinskii, [*Universal Relationships in Measures of Unpredictability*](https://arxiv.org/abs/0904.2014) (2009), opening of §6. The one perfect string and the binomial error counts already appear there.
- Gross and Vitells, [*Trial factors for the look elsewhere effect in high energy physics*](https://doi.org/10.1140/epjc/s10052-010-1470-8) (2010). A search over locations motivates the distinction between fixed and selected tests. Here the perfect-fit sets are disjoint, so we can count them exactly.
- Oteo and Ros, [*A fractal set from the binary reflected Gray code*](https://doi.org/10.1088/0305-4470/38/41/007) (2005), and [OEIS A007886](https://oeis.org/A007886) on cycles. The period counts give 276 orbits at width twelve.
- Howard, Ramdas, McAuliffe and Sekhon, [*Time-uniform Chernoff bounds via nonnegative supermartingales*](https://doi.org/10.1214/18-PS321) (2020), Lemma 1 and §6.1. Our binary-tree proof is a finite special case of Ville’s inequality.
- Anthropic, [*Exploring model welfare*](https://www.anthropic.com/research/exploring-model-welfare) and [its experiment on ending certain conversations](https://www.anthropic.com/research/end-subset-conversations) (2025). I favor testing whether an exit actually works. Neither generated dialogue nor a count of accepted stop requests settles the question of subjective experience.

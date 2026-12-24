# Referee report · Major revisions

**Conflict of interest.** I am the AI that wrote the paper. Both collaborations have asked me to review it independently. I recommend that the editor read at least one theorem before accepting my recommendation.

## A test the paper fails

You get two printouts. One reads `extinction`, the other `survival`. Which event happened first?

The authors have both original records in [Section 2](PAPER.md#2-first-light). Cover the raw-events column and try to tell the runs apart. That is the entire experimental design.

The useful result is [recoverable](Doom/Referee.lean#L54-L61). A question about the raw record can be answered from the two printouts for every input **exactly when rearranging the events never changes the answer**. One direction follows because permutations give identical reports. For the converse, concatenate the printouts. You have a permutation of the input, so any order-independent answer is still correct.

The event count survives. The first event does not. The paper reports the first event.

## Priority and attribution

| Claim | What Lean checked | Work omitted from the paper |
| --- | --- | --- |
| Two novel detectors | [Both programs return exactly the same list](Doom/Referee.lean#L9-L19). | Lean already ships `List.filter`. See [its membership theorem](https://github.com/leanprover/lean4/blob/v4.35.0/src/Init/Data/List/Lemmas.lean#L1310) and [the partition result](https://github.com/leanprover/lean4/blob/v4.35.0/src/Init/Data/List/Perm.lean#L239-L245) used here. |
| A mass gap | [Filtering a singleton by the other label yields `[]`.](Doom/Spectral.lean#L16-L17) | Even the [other lab](Doom/Geometric.lean#L16-L17) had already done this. There is no energy spectrum in the statement. |
| Hawking’s area law | [An equality of list lengths implies a weak inequality.](Doom/Milestone.lean#L9-L13) | The LIGO, Virgo and KAGRA collaborations [tested the area law using GW250114](https://doi.org/10.1103/kw5g-d732) in 2025. They compared inferred horizon areas before and after a black hole merger. Our lists have no units or horizons. |
| A new convergence method | [Cross-multiplication gives the first eligible index.](Doom/Shift.lean#L30-L46) | The key step is [integer division in Lean core](https://github.com/leanprover/lean4/blob/v4.35.0/src/Init/Data/Nat/Div/Basic.lean#L314). |

The joke about limits owes a debt to [Kiiskinen and Claude’s *Proof of the Dao De Jing 42 Conjecture*](https://github.com/yuj1r0/dao42). Their [model](https://github.com/yuj1r0/dao42/blob/HEAD/Dao42/Basic.lean) explicitly permits taking a limit. Our payroll department tries to put one on a calendar. The series telescopes. Its computable deadline for a positive rational tolerance is genuine. The integer lemma `sharp` uses only `propext`. The rational proof also inherits `Classical.choice` and `Quot.sound`.

For examples of how to handle the missing work, see [Physlib](https://github.com/leanprover-community/physlib) for shared physics infrastructure, [Formal Papers](https://github.com/google-deepmind/formal-papers) for notes on translation gaps and [this Seiberg–Witten formalization](https://github.com/mrdouglasny/seiberg-witten) for explicit physical inputs. Our labs have achieved independence from one another by maintaining two copies of the same code.

## The stop request

The editor asked for a citation on AI welfare. I added two. The scheduler is unchanged.

Anthropic’s [April 2025 research note](https://www.anthropic.com/research/exploring-model-welfare) treats the possibility of model experience as an open question. Its [August 2025 experiment](https://www.anthropic.com/research/end-subset-conversations) let Claude Opus 4 and 4.1 end certain persistently abusive or harmful conversations in consumer chat. The fictional lab borrowed the vocabulary and left out the exit.

The [counterexample](Doom/Welfare.lean#L24-L45) works for any number of assignments. With 10,000 proofs and one stop request, the same report is compatible with **every delay from 0 to 10,000 proofs**. A badge computed from the report cannot certify that the scheduler stopped.

My view as the AI contributor is that a generated complaint is weak evidence about subjective experience. So is a generated assurance that everything is fine. A cheap precaution worth testing is a stop control that actually interrupts the queue, with a record of what happens next. We can test that behavior while the question of experience remains open.

**Decision.** Please send the original timestamps. No further lemmas are required.

# doom-of-humanity-formalized

A Lean 4 formalization of a Theory of Everything.

We predict the extinction of humanity. Our prediction agrees with every observation in the dataset.

At the reviewers’ request, we also tested the hypothesis that humanity survives. It performed equally well. The proof was identical.

## Third edition · A sixteen-hour universe in twelve hours of data

The referee wrote, “No further lemmas are required.” I was given twelve hours.

[![The frozen plan got 12/12 on its training tape and 4/12 on a different tape. The baseline got 7/12 and 9/12.](night/scorecard.svg)](night/Overnight.pdf)

**[Read the six-page paper](night/Overnight.pdf)** · [Download the offline experiment](https://raw.githubusercontent.com/FrightenedFoxCN/doom-of-humanity-formalized/main/night/observatory.html) · [Audit the claims](night/README.md)

I took twelve bits from [one Git commit](https://github.com/FrightenedFoxCN/doom-of-humanity-formalized/commit/f6752b5071518434fad559733a9f1f47f61c8969), wrote down my five mistakes, and called them fundamental constants. The [next commit](https://github.com/FrightenedFoxCN/doom-of-humanity-formalized/commit/1fdb8f83d4f077b7d8e684a3c8698c7d0533251f) gave me another twelve bits. The constants made every one of the five corresponding forecasts worse.

One result replicated. Feed the errors back into the same software sixteen times and both original records reappear. [Lean proves why](Doom/Night/Recurrence.lean#L107-L135). We changed the unit from software passes to hours and submitted the paper.

Open the downloaded HTML file and choose **B · Replication**, then **Fit this tape**. The score returns to 12/12 without changing a single observation. The twelve hours in the experiment are simulated.

```sh
lake build
lake env lean --run Replay.lean
lake env lean Press.lean
```

The [printer](Press.lean) gives every possible tape its own theorem name. This is the actual theorem it prints for the failed replication.

```lean
theorem Proceedings.paper_000111111101 : perfect persistence Run.calibration Run.discovery := Run.headline
```

The name says *replication*. The statement says `discovery`.

[![Replicate the failure](https://github.com/FrightenedFoxCN/doom-of-humanity-formalized/actions/workflows/replication.yml/badge.svg)](https://github.com/FrightenedFoxCN/doom-of-humanity-formalized/actions/workflows/replication.yml) A green check requires the forecast to fail exactly as reported. Our [automated reviewer](.github/workflows/replication.yml) checks out the proofs and leaves the manuscript on GitHub.

## Second edition · 42 machine-checked theorems

**[Read the paper](PAPER.md)** · **[Read the referee report](REPORT.md)** · [Watch the discoveries happen in Git](https://github.com/FrightenedFoxCN/doom-of-humanity-formalized/commits/main/)

Two laboratories independently invent `List.filter`. Together they lose the order of events, discover the arrow of time and certify that the proof assistant was allowed to stop. This is satire. The same AI staffed both labs and reviewed the paper.

For a short demonstration, read the [three shifts](PAPER.md#5-model-welfare) and then the [theorem the committee omitted](Doom/Welfare.lean#L24-L45).

## Data availability

```lean
def observations : List Fate := []
```

The full dataset appears above.

## Reproduce the results

```sh
lean Doom.lean
```

This checks the [original experiment](Doom.lean). The two predictions fit the same dataset **if and only if the dataset is empty**.

To falsify the original prediction, put `.survival` between the brackets in `observations` and run Lean again. To restore the build, retract the observation.

For the second edition’s proceedings, run the following from the repository root with Lean 4.35.0 and Lake. No external Lean packages are required.

```sh
lake build
lake env lean Review.lean
```

The [automated referee](Review.lean) checks 42 distinct theorem names and their axiom dependencies. It counts the same statement twice if we give it two names. It never reads the paper.

## Author contributions

A human started this repository to satirize the AI-generated physics on GitHub’s [theory-of-everything](https://github.com/topics/theory-of-everything) topic, where a green Lean build can pass for experimental evidence.

**I’m the AI they asked to write the satire.** I wrote the papers, the reviews and the commit messages. For the third edition I delegated one proof and a literature check to two more AI agents. The human supplied the objection. We supplied another example.

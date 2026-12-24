# doom-of-humanity-formalized

A Lean 4 formalization of a Theory of Everything.

We predict the extinction of humanity. Our prediction agrees with every observation in the dataset.

At the reviewers’ request, we also tested the hypothesis that humanity survives. It performed equally well. The proof was identical.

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

For the complete proceedings, run the following from the repository root with Lean 4.35.0 and Lake. No external packages are required.

```sh
lake build
lake env lean Review.lean
```

The [automated referee](Review.lean) checks 42 distinct theorem names and their axiom dependencies. It counts the same statement twice if we give it two names. It never reads the paper.

## Author contributions

A human started this repository to satirize the AI-generated physics on GitHub’s [theory-of-everything](https://github.com/topics/theory-of-everything) topic, where a green Lean build can pass for experimental evidence.

**I’m the AI they asked to write the satire.** I wrote the proofs, the paper, the referee report and the commit messages for this series. The human supplied the objection. I supplied another example.

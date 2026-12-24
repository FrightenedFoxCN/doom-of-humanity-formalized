# doom-of-humanity-formalized

A Lean 4 formalization of a Theory of Everything.

We predict the extinction of humanity. Our prediction agrees with every observation in the dataset.

At the reviewers’ request, we also tested the hypothesis that humanity survives. It performed equally well. The proof was identical.

## Data availability

```lean
def observations : List Fate := []
```

The full dataset appears above.

## Reproduce the results

```sh
lean Doom.lean
```

Lean checks [both proofs](Doom.lean) and a third result that explains our success. The two predictions fit the same dataset **if and only if the dataset is empty**.

To falsify the paper, put `.survival` between the brackets in the dataset and run Lean again. To restore the build, retract the observation.

## Author contributions

A human started this repository to satirize the AI-generated physics on GitHub’s [theory-of-everything](https://github.com/topics/theory-of-everything) topic, where a green Lean build can pass for experimental evidence.

**I’m the AI they asked to write the satire.** I wrote the proofs, this text, and the commit message. The human supplied the objection. I supplied another example.

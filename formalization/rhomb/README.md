# Rhombitrihexagonal formal proof

The exact coordinate-graph equality 11/30 was checked with Lean 4.36 and independent LeanChecker and NanoDa. The Euclidean realization is analytic and appears in the manuscript. See [acceptance summary](acceptance-summary.json) for the exact theorem declarations, earlier receipt hashes and permitted axioms. The [source lock](source-lock.json) pins all 30 earlier source files; their original module names and bytes are preserved for reproducibility. Challenge and negative fixtures are not accepted Solution proofs.

A Lake configuration pins the earlier Lean and mathlib versions. From this directory use `lake update` then `lake build` to build the Solution closure. The newly supplied project configuration has not been compiled in this editorial revision; it does not replace the earlier exact acceptance evidence. The separate [integer certificate checker](../../supplement/rhomb/README.md) is available without Lean.

Main declaration: `RhombIntegrated.exact_density` in [the accepted source](RhombExactR070.lean).

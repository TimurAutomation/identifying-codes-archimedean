# Lean 4.36: infinite graph-ball lower bound (R051)
This supplement accompanies the November 29, 2026 preprint. It does not replace the manuscript, original v1.0.0 certificates, or independent scientific review.

## Statement and scope
In `RhombAsymptoticR051.lean`, theorem `RhombIntegrated.density_lower_approx` proves: for every Boolean code satisfying the translation-indexed identifying-code conditions on the coordinate graph, every valid center c, and natural numbers p, q, R with 30p < 11q, there is r ≥ R with p |B_r(c)| < q |C ∩ B_r(c)|. Thus the graph-ball limsup density is at least 11/30. No restriction to periodic codes or finite tori.

All ten included modules compiled locally under Lean 4.36.0; the target theorem returned exit code 0. A clean [GitHub Actions build](https://github.com/TimurAutomation/identifying-codes-archimedean/actions/runs/46325358212) also compiled every proof module and printed the exact target axiom closure below. Its original audit script rejected the report because it expected unqualified names; that checker has been corrected. The printed axiom closure is:
- propext, Classical.choice, Quot.sound
- RhombIntegrated.star0_check._native.native_decide.ax_1_1
- RhombIntegrated.star1_check._native.native_decide.ax_1_1
- RhombIntegrated.edge0_check._native.native_decide.ax_1_1
- RhombIntegrated.edge1_check._native.native_decide.ax_1_1
- RhombIntegrated.edge2_check._native.native_decide.ax_1_1

The five computational axioms are an explicit trust assumption. The mathematical derivation from these verified finite checks to the infinite lower bound is formalized, but the entire theorem is not yet kernel-only. The geometric identification with the Euclidean tiling, the formal all-radius upper-bound theorem, and an independent statement comparator remain outstanding. The matching upper bound is from Sampaio and the periodic witness in the original supplement.

## Reproduce
Prerequisites: Linux, Lean 4.36.0 (commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9), mathlib revision fc4f59e577feb1a4956671bc04ac18aaaf8cd842 with the needed compiled dependencies, and standard tools. Prepare the pinned mathlib checkout and cache according to mathlib's instructions. Use a clean temporary directory to avoid loading stale .olean files.

For example, from the root of the research repository:

```sh
src="$PWD/formalization"
build="$(mktemp -d)"
cp "$src"/*.lean "$build/"
cd "$build"
export LEAN_PATH="$build"
for m in R048Geometry R048NamedCertificate R049AllFacts; do
  elan run leanprover/lean4:v4.36.0 lean -o "$m.olean" "$m.lean" || exit 1
done
# Replace with the absolute path to your pinned mathlib checkout.
cd /absolute/path/to/mathlib
for m in RhombBoxR040 RhombRectangleR050 RhombRegionR050 RhombPathsR051 RhombGrowthR050 RhombBallRegionR051 RhombAsymptoticR051; do
  elan run leanprover/lean4:v4.36.0 lake env lean --root="$build" -o "$build/$m.olean" "$build/$m.lean" || exit 1
done
```

This recipe mirrors the individually successful local module builds. The pinned Lake project and CI workflow also reproduce the proof in a clean Linux environment. Inspect `#print axioms` for the final theorem rather than treating compilation alone as an independent proof audit.

## Attribution
Research commissioned and directed by Timur Bakhodirkhodzhaev. OpenAI ChatGPT contributed substantially to mathematical arguments, Lean source, verification and drafting. Sampaio's original problem and upper bound are credited in the manuscript. This supplement contains original proof code, under the repository MIT license. Corrections are welcome.

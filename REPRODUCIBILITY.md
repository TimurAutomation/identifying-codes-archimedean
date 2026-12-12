# Reproducibility

## Rhombitrihexagonal grid

The complete local checker is available directly in Git:

```sh
python -B supplement/rhomb/verify.py
```

It verifies the necessary hitting rows, 24,576 integer table entries, 6,480 star masks, 496,944 adjacent masks, 8,940 nearby ordered pairs and the finite metric statements. See [formal verification](formalization/rhomb/README.md) for the frozen accepted Lean source lock. Earlier formal acceptance is preserved; no new Lean or Comparator run is claimed.

## Other grids and complete proof dependencies

Obtain [identifying-codes-supplement-public.zip](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/download/v2/identifying-codes-supplement-public.zip) from the matching release. Before extraction verify its bytes and object dependencies:

```sh
python -B verify-artifacts.py identifying-codes-supplement-public.zip
```

Then extract it to a new directory. Its README lists the per-grid proof dependencies and original references. In the extracted `terminal` directory use `python -B verify.py --group snub --output snub-result.json` (or `rhomb`, `truncated`, `hex`, `all`). For Snub-square the complete complement induction additionally uses the `snub-complement` checker. Earlier finite steps are available from `finite-certificates/verify.py --list`. These earlier recipes are essential where the manuscript invokes their inequalities; a terminal check alone is not the complete proof.

Requirements: Python 3.14, NumPy, SciPy and rustc on PATH where needed. External reference archives by Kawakami and Tsujimura are obtained independently with exact manifest checksums; their original archives are not redistributed. All earlier evidence is retained. Not every predecessor recipe has been rerun from a clean environment.

## Hexagonal structural results

The [structural archive](supplement/hex-structural.zip) is a lossless compressed copy of the exact source data and checkers; extract and use its README. Five independent replays passed, including 128 defect compensation cases. The [extended mathematical section](supplement/hex-structural-details.tex) uses the manuscript notation and shared averaging lemma. It retains the full scoped results and limitations. The large incomplete search bank is not a proof premise for the conditional bound.

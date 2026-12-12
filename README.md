# Exact density and improved bounds for identifying codes in Archimedean grids

Timur Bakhodirkhodzhaev ([ORCID](https://orcid.org/0009-0009-0068-8582)). Version 2.0.0. [DOI](https://doi.org/10.5281/zenodo.24652309).

[Article (PDF)](paper.pdf) | [LaTeX source](paper.tex) | [Proof materials](supplement/README.md) | [Reproducibility](REPRODUCIBILITY.md) | [Scientific portal](https://timurautomation.github.io/mathematical-proofs/)

## Mathematical results

| Grid | Lower bound | Upper bound | Mathematical conclusion |
|---|---:|---:|---|
| [Rhombitrihexagonal](supplement/rhomb/README.md) | 11/30 | 11/30 | Exact density |
| [Snub-square](supplement/snub-square/README.md) | 9/28 | 9/28 | Exact density |
| [Truncated trihexagonal](supplement/truncated-trihexagonal/README.md) | 288502855693674088742826697/670348224000000000000000000 | 83/192 | Improved interval |
| [Hexagonal](supplement/hexagonal/README.md) | 1385170529343169/3304113120000000 | 53/126 | Improved interval |

The lower bounds apply to arbitrary ordinary radius-one identifying codes, not only periodic codes. The first two bounds are equal to the respective attainable upper bounds. The two remaining unrestricted intervals are open.

The Hexagonal section also proves a conditional lower bound of 3493537111/8311818240 (42.030961%) for codes containing one of the specified base masks in every tile. This is not an unrestricted lower bound. Further finite-edit reductions and compensation arguments are in the [detailed supplement](supplement/hex-structural-details.tex).

## Evidence and how to verify

- Rhombitrihexagonal: full mathematical proof, [stand-alone integer certificate](supplement/rhomb/README.md), and [accepted Lean and Comparator sources](formalization/rhomb/README.md). The Euclidean realization is analytic.
- Snub-square: exact rational computer-assisted proof, with complete physical complement checks and a periodic witness. No complete Lean acceptance is claimed.
- Truncated trihexagonal and Hexagonal: exact computer-assisted lower-bound certificates; no claim of matching unrestricted upper and lower bounds.
- All four grids: the [complete certificate archive](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/download/v2/identifying-codes-supplement-public.zip) accompanies the matching release and DOI. See [reproducibility](REPRODUCIBILITY.md). Large proof arrays are not duplicated as loose Git files.

The [previous release](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/tag/v1.0.0) remains in the same repository and its historical sources remain accessible at the [predecessor commit](https://github.com/TimurAutomation/identifying-codes-archimedean/tree/2f358e09c24d79ef5107532e25eb300a4276f45a).

Original manuscript and eligible original data: CC BY 4.0. Original software: MIT. See [NOTICE](NOTICE.md).

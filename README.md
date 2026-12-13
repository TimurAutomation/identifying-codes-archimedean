# Identifying codes in Archimedean grids: exact densities, bounds and structure

Timur Bakhodirkhodzhaev ([ORCID](https://orcid.org/0009-0009-0068-8582)) · 13 December 2026 · [DOI](https://doi.org/10.5281/zenodo.24652309)

[Read the article (PDF)](reading-edition/Article.en.pdf) · [LaTeX source](reading-edition/Article.en.tex) · [Archived version DOI](https://doi.org/10.5281/zenodo.24652309)

Editorial reading copy: the mathematical text, references and evidence are unchanged; the DOI identifies the original archived files.

[PDF article](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/download/v3/Article.en.pdf) · [LaTeX source](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/download/v3/Article.en.tex) · [Source archive](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/download/v3/Article-Source.zip) · [Proof materials](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/download/v3/Proof-Material.zip)

[GitHub release V3](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/tag/v3) · [Zenodo record](https://zenodo.org/records/24652309) · [Scientific portal](https://timurautomation.github.io/mathematical-proofs/identifying-codes/) · [Reproduction and verification](REPRODUCIBILITY.md)

## Abstract

We give computer-assisted lower bounds for ordinary radius-one identifying codes in four infinite Archimedean grids. The bounds match known periodic upper constructions for the rhombitrihexagonal and snub-square grids, yielding exact minimum densities $11/30$ and $9/28$, respectively. For the truncated trihexagonal grid we strengthen the lower bound to $\frac{288502855693674088742826697}{670348224000000000000000000}$, and for the hexagonal grid to $\frac{1385170529343169}{3304113120000000}$. The latter two exact densities remain open. For the hexagonal grid we also prove a stronger density bound for a specified class of codes and an exact finite-edit reduction. Local hitting constraints, conserved overlap charges, complete finite complement bounds and averaging on infinite graphs are used without assuming periodicity of the unknown code.

**Keywords:** identifying codes, Archimedean grids, graph theory, combinatorics, rhombitrihexagonal grid, snub-square grid, truncated trihexagonal grid, hexagonal grid, minimum density, periodic codes, discharging, local constraints, finite certificates, invariant measures, computer-assisted proofs, Lean formalization.

## Main results

### 1. Theorem 1 — Exact density on the rhombitrihexagonal grid

[Statement and proof in the article (p. 4)](https://zenodo.org/records/24652309/preview/Article.en.pdf?include_deleted=0#page=4).

On the rhombitrihexagonal grid $3.4.6.4$, every identifying code $C$ satisfies, for every vertex $c$,

$$
 \liminf_{r\to\infty}
 \frac{|C\cap B_r(c)|}{|B_r(c)|}\ge \frac{11}{30}.
$$

There exists a periodic identifying code for which the ratio converges to $11/30$ at every center. Thus, the minimum identifying-code density is $11/30$.

**Earlier bounds.** 1/3 to 11/30 ([Sampaio](https://arxiv.org/abs/2610.32192v4)). First release: 11/30 to 11/30.

**Contribution.** A finite integer charge certificate, geometric realization and graph-ball averaging prove the matching lower bound. The coordinate-graph equality has prior Lean and Comparator acceptance.

### 2. Theorem 2 — Exact density on the snub-square grid

[Statement and proof in the article (p. 7)](https://zenodo.org/records/24652309/preview/Article.en.pdf?include_deleted=0#page=7).

Every ordinary radius-one identifying code on the snub-square grid satisfies $\liminf_{r\to\infty}d_r(C,o)\ge9/28$ at every center $o$. A periodic identifying code attains $9/28$, so $\rho^*(3^2.4.3.4)=9/28$.

**Earlier bounds.** 17544999/55000000 to 9/28 ([Sniper, lower bound](https://github.com/FlareZ123/sniper/tree/8096023abb9c4a16cdd8285f475efa9d9d013691/problems/snub-square-identifying-density); [Sampaio, upper bound](https://arxiv.org/abs/2610.32192v4)). First release: 3183418181817/10000000000000 to 9/28.

**Contribution.** A rational price certificate and complete adverse-completion induction prove the matching lower bound; a 56-vertex periodic cell attains it.

### 3. Theorem 3 — Improved bounds on the truncated trihexagonal grid

[Statement and proof in the article (p. 9)](https://zenodo.org/records/24652309/preview/Article.en.pdf?include_deleted=0#page=9).

For every ordinary radius-one identifying code on the truncated trihexagonal grid, at every center, the lower limit of its graph-ball density is at least $\frac{288502855693674088742826697}{670348224000000000000000000}$. Together with Kawakami's periodic construction,

$$
 \frac{288502855693674088742826697}{670348224000000000000000000}\le\rho^*(4.6.12)\le83/192.
$$

The exact minimum density remains open.

**Earlier bounds.** 107803/250560 to 83/192 ([Kawakami](https://doi.org/10.5281/zenodo.24712762)). First release: 3560438128069/8276688000000 to 45/104.

**Contribution.** Exact local rank, face-charge and high-complement certificates give a radius-five covering inequality. The upper endpoint is the cited construction; equality remains open.

### 4. Theorem 4 — Improved bounds and structure on the hexagonal grid

[Statement and proof in the article (p. 13)](https://zenodo.org/records/24652309/preview/Article.en.pdf?include_deleted=0#page=13).

For every ordinary radius-one identifying code on the hexagonal grid, at every center, the lower limit of its graph-ball density is at least $\frac{1385170529343169}{3304113120000000}$. The known periodic construction gives

$$
 \frac{1385170529343169}{3304113120000000}\le\rho^*(6^3)\le53/126.
$$

For the restricted class of codes containing one of the specified minimum base masks in every tile, the lower limit is at least $3493537111/8311818240$. The exact finite-edit reduction in Section 6.1 characterizes strict improvement over the periodic reference by the existence of a population-decreasing finite edit. Neither the conditional estimate nor the reduction establishes unrestricted equality.

**Earlier bounds.** 1427623/3410330 to 53/126 ([Tsujimura, lower bound](https://doi.org/10.5281/zenodo.24136377); [Salo–Törmä, upper bound](https://doi.org/10.3233/FI-242186)). First release: 41094989009/98155651209 to 53/126.

**Contribution.** Stationary overlap currents prove the unrestricted lower bound. The conditional bound 3493537111/8311818240 concerns only the specified base-mask class; the finite-edit reduction and resource compensation do not settle unrestricted equality.

## Reproducibility

See [Reproduction and verification](REPRODUCIBILITY.md) for the four distinct verification routes. Download the exact [proof-material archive](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/download/v3/Proof-Material.zip) from the current release, or use the [Zenodo archival record](https://doi.org/10.5281/zenodo.24652309).

## Version history

[V1](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/tag/v1.0.0) · [V2](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/tag/v2). [V3](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/tag/v3) is the current edition. Both earlier GitHub editions are preserved.

## Rights

[Licensing](LICENSING.md).

This work was carried out with substantial assistance from GPT-6.2.

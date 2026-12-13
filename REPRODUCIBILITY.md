# Reproduction and verification

The article contains four scientific results. The corresponding proof materials use different verification routes. Download [Proof-Material.zip](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/download/v3/Proof-Material.zip) from [GitHub V3](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/tag/v3) or the [Zenodo record](https://doi.org/10.5281/zenodo.24652309). Its exact SHA-256, size and member count are in [PROOF-ASSET.json](PROOF-ASSET.json). Verify the archive identity and file inventory using `python -B verify-artifacts.py Proof-Material.zip`, and extract to a fresh directory. Python 3.14, NumPy, SciPy and Rust are required where indicated. Read the mathematical arguments in [Article.en.pdf](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/download/v3/Article.en.pdf) together with the certificates. The [editable source](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/download/v3/Article.en.tex) and [source archive](https://github.com/TimurAutomation/identifying-codes-archimedean/releases/download/v3/Article-Source.zip) belong to the same edition.

## Rhombitrihexagonal grid — exact density

Run `python -B rhomb-reader/verify.py` from the extracted archive. This is the integer certificate for the local inequalities and the periodic witness. The frozen accepted Lean source lock is in [formalization/rhomb](formalization/rhomb); no new formal acceptance is asserted.

## Snub-square grid — exact density

The initial sublevel and calibrated base certificates are finite-certificates recipes 19–23. The ten nested box transitions are in snub-complement; run its verifier to check complete adverse literal completions. The final rational price test and periodic witness are in terminal/snub. Use the complete chain, not only the last check.

## Truncated trihexagonal grid — improved lower bound

The finite-certificates manifest supplies the canonical geometry, strict local guards, complete ring enumeration, face-charge and overlap budgets, high-complement inequalities, and final radius-five cover. See the archive README for the dependency order. terminal/truncated verifies the final certificate.

## Hexagonal grid — unrestricted bounds and structural results

The earlier stationary, replacement and inverse-completion checks are in finite-certificates, and the final lower-bound checker is in terminal/hex. The independent structural results use the five recorded exact checkers in hex-structural. The conditional density theorem is not a general equality result.

The original reference data are obtained separately via [Kawakami](https://doi.org/10.5281/zenodo.24712762) and [Tsujimura](https://doi.org/10.5281/zenodo.24136377); their exact checksums are recorded in the manifests. The proof material is not a claim that every earlier normalized replay has been rerun. No new mathematical checks were initiated in this editorial revision.

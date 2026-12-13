# Hexagonal grid (6³)

**Improved unrestricted interval:** 1385170529343169/3304113120000000 to 53/126. Equality remains open. See Section 6 of the [article](../../Article.en.pdf).

**Conditional lower bound:** 3493537111/8311818240, for codes containing one of the specified minimum base masks in every tile. This is not a universal bound.

After extracting the complete certificate archive, use the finite-certificate verifier with the original Tsujimura reference archive as specified by its manifest. The relevant earlier recipes are 15–18, 24–26 and 37.

```sh
python -B finite-certificates/verify.py --list
python -B terminal/verify.py --group hex --output hex-result.json
```

For the additional structural results, extract the [structural certificate archive](../hex-structural.zip) and follow its README. The [extended mathematical supplement](../hex-structural-details.tex) gives their precise scope and proofs. See the [common instructions](../../REPRODUCIBILITY.md). No complete Lean acceptance is claimed.

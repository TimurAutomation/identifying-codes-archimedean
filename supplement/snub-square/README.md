# Snub-square grid (3².4.3.4)

**Exact density: 9/28.** Every ordinary radius-one identifying code has lower limiting graph-ball density at least 9/28 at every center. A periodic code attains this bound. See Section 4 of the [article](../../Article.en.pdf).

## Certificate verification

Use the complete certificate archive attached to the matching GitHub release. After extraction, run these from its root:

```sh
python -B finite-certificates/verify.py --steps 19 20 21 22 23 --output snub-base-result.json
python -B snub-complement/verify.py --output snub-complement-result.json
python -B terminal/verify.py --group snub --output snub-result.json
```

The first stage verifies the base inequalities and initial sublevel, the second checks all ten complete complement transitions, and the last checks the exact rational correction on 122,255 retained words and the periodic witness. See the [common instructions](../../REPRODUCIBILITY.md) for dependencies and archive integrity. This is a computer-assisted mathematical proof, not a claim of complete Lean acceptance.

# Truncated trihexagonal grid (4.6.12)

**Improved interval, equality open.** The exact lower bound is 288502855693674088742826697/670348224000000000000000000 and the upper bound is 83/192. See Section 5 of the [article](../../Article.en.pdf). The lower bound applies to arbitrary ordinary radius-one identifying codes.

After extracting the complete certificate archive, run its finite-certificate verifier with the original Kawakami reference archive as specified by its manifest. The recipe order is 27, 36, 1, 2, 28, 29, 30, 31, 3, 33, 4–13, 32, 34, 38, 39, 40, 14, 41.

```sh
python -B finite-certificates/verify.py --list
python -B terminal/verify.py --group truncated --output truncated-result.json
```

The terminal checker is not a substitute for the earlier finite prerequisites. The [common instructions](../../REPRODUCIBILITY.md) describe the necessary original-source access and dependencies. No complete Lean acceptance is claimed.

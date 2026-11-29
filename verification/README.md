# Verification records for the v1.0.0 preprint

This directory records the evidence supporting the original release, independently of the number of files in the repository.

- `v1.0.0-tree-audit.json`: exact file inventory of the original public commit, computed from Git objects and the certificate manifest; all 200 files matched their local copies and every manifest digest. Two deliberate missing/extra-file mutations were rejected.
- `check-receipts.json`: 22 original computational check receipts with timestamps, input counts and original source/log digests, plus replay results when available. These are not human peer-review reports.
- `original-check-outputs/`: exact original verifier logs and output JSONs from the frozen check receipts (not historical optimizer search logs).
- `final-replay.json`: 23/23 final portable verification checks (22 manifest entries plus the standalone rhomb check).
- `verify_inventory.py`: reproduce the original Git-tree inventory against the public commit. No prescribed file count.
- `critical_release_check.py`: exact check of the Snub-square geometric embedding, four fractions, repeated input consistency, references and rejection of disabled assertions. Run it in the current repository; it is not an additional proof of the full theorem.

Original manuscript and mathematical claims are unchanged. The external charge archive is intentionally not redistributed. The exact values of three grids are still open; the full result has not been formally verified in Lean or independently peer reviewed.

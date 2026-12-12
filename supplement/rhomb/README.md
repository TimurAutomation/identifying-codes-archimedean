# Rhombitrihexagonal grid: exact density 11/30

The manuscript gives the full geometry, local certificate, infinite graph-ball inequality and attaining code. Run:

```sh
python -B verify.py
```

The exact integer checker needs only Python. It reconstructs the literal flag adjacency, validates the necessary local rows, all six charge tables, the periodic code, and the finite metric assertions used in the proof. The data are the previously checked certificate; this public checker retains its verification function and omits the private source-export procedure. Formal sources and the earlier verification scope are in [formalization/rhomb](../../formalization/rhomb/README.md).

"""Check that the exact advertised theorem has only the disclosed axioms."""
import pathlib
import re
import sys

target = "RhombIntegrated.density_lower_approx"
expected = {"propext", "Classical.choice", "Quot.sound"} | {
    f"RhombIntegrated.{name}_check._native.native_decide.ax_1_1"
    for name in ("star0", "star1", "edge0", "edge1", "edge2")
}
log = pathlib.Path(sys.argv[1]).read_text(encoding="utf-8")
matches = re.findall(r"'" + re.escape(target) + r"' depends on axioms:\s*\[([^\]]*)\]", log)
if len(matches) != 1:
    raise SystemExit("Expected one axiom report for " + target)
actual = {name.strip() for name in matches[0].split(",") if name.strip()}
if actual != expected:
    raise SystemExit(f"Unexpected trust closure. Added: {actual - expected}; missing: {expected - actual}")
print("PASS: exact disclosed axiom closure (five native_decide axioms; not kernel-only)")

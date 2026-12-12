"""Independent replication of aggregate coursework statistics using SciPy."""
import csv
import sys
from statistics import median
import scipy
from scipy.stats import mannwhitneyu, false_discovery_control

def read(path):
    with open(path, encoding="utf-8-sig") as stream:
        return list(csv.DictReader(stream))

rows = read(sys.argv[1])
ref = read("results.csv")
cut = median(float(r["edad"]) for r in rows)
assert len(rows) == len({r["id"] for r in rows}) == 65
assert len(ref) == len({r["variable"] for r in ref}) == 30
assert {r["variable"] for r in ref} == {k for k in rows[0] if k.startswith("AQ_")}
raw = []
for item in ref:
    older, younger = [[float(r[item["variable"]]) for r in rows
                       if (float(r["edad"]) >= cut) == group] for group in (True, False)]
    assert (len(older), len(younger), len(set(older + younger))) == (33, 32, 65)
    p = mannwhitneyu(older, younger, alternative="two-sided", method="exact").pvalue
    raw.append(p)
    effect = sum((a > b) - (a < b) for a in older for b in younger) / (33 * 32)
    for key, value in zip(("below", "at_or_above", "rank_biserial", "p"),
                          (median(younger), median(older), effect, p)):
        assert abs(float(item[key]) - value) < 1e-10, (key, item["variable"])
for item, q in zip(ref, false_discovery_control(raw, method="bh")):
    assert abs(float(item["adjusted_p"]) - q) < 1e-10
print("PASS", scipy.__version__, cut, "150 aggregate values checked")

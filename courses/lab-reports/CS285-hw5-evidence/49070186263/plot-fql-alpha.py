"""Plot the archived FQL cube evaluations."""

import csv
import json
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt


directory = Path(__file__).resolve().parent
results = json.loads((directory / "fql-cube-three-alpha-audit.json").read_bytes())
figure, chart = plt.subplots(figsize=(8.2, 4.6), layout="constrained")
for result, color in zip(results, ("#827698", "#bd5d28", "#246489")):
    with (directory.parent / result["eval_csv"]).open(newline="") as handle:
        rows = list(csv.DictReader(handle))
    steps = [int(row["step"]) / 1000 for row in rows]
    rates = [100 * float(row["eval/success_rate"]) for row in rows]
    chart.plot(steps, rates, "o-", lw=1.8, ms=4, color=color, label=f"α = {result['alpha']}")
chart.axhline(80, color="#555555", ls="--", lw=1, label="Required final rate >80%")
chart.set(title="FQL on cube-single-play, seed 0",
          xlabel="Training steps (thousands)", ylabel="Success rate over 25 episodes (%)",
          xlim=(-12, 1012), ylim=(-3, 103))
chart.spines[["top", "right"]].set_visible(False)
chart.grid(alpha=0.22)
chart.legend(loc="upper center", bbox_to_anchor=(0.5, -0.17), ncol=2, frameon=False)
figure.savefig(directory / "fql-cube-alpha-comparison.png", dpi=175, facecolor="white")

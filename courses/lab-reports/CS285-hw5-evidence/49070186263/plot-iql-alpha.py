"""Plot the three IQL cube curves from saved evaluations."""
import csv
import json
from pathlib import Path

import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter

folder = Path(__file__).resolve().parent
results = json.loads((folder / 'iql-cube-three-alpha-audit.json').read_text())
fig, ax = plt.subplots(figsize=(8, 3.8), layout='constrained')
for result, color in zip(results, ['#0072b2', '#d55e00', '#009e73']):
    path = folder.parent / result['eval_csv']
    with path.open() as raw:
        rows = list(csv.DictReader(raw))
    ax.plot([int(row['step']) for row in rows],
            [100 * float(row['eval/success_rate']) for row in rows],
            marker='o', markersize=4, color=color, label=f"α = {result['alpha']}")

ax.axhline(60, color='#555555', ls='--', label='60% final threshold')
ax.set(xlim=(0, 1000000), ylim=(-3, 105), xlabel='Training steps',
       ylabel='Success rate (%)', title='CS285 HW5 · IQL on cube-single-play')
ax.xaxis.set_major_formatter(FuncFormatter(lambda x, _: f'{x / 1000:.0f}k'))
ax.legend(ncol=4, frameon=False, loc='lower right')
ax.grid(alpha=.18)
fig.savefig(folder / 'iql-cube-alpha-comparison.png', dpi=160)

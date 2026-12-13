"""Plot the saved SAC+BC evaluation and training CSVs."""
import csv
import json
from pathlib import Path

import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.ticker import ScalarFormatter

out = Path(__file__).resolve().parent
results = json.loads((out / 'sacbc-cube-three-alpha-audit.json').read_text())
fig, (success, mse) = plt.subplots(2, 1, figsize=(8, 6), sharex=True,
                                   layout='constrained')
for result, color in zip(results, ['#0072B2', '#D55E00', '#009E73']):
    path = out.parent / result['eval_csv']
    label = f"alpha = {result['alpha']}"
    with path.open() as handle:
        evaluation = list(csv.DictReader(handle))
    with (path.parent / 'train.csv').open() as handle:
        train = list(csv.DictReader(handle))
    success.plot([int(row['step']) for row in evaluation],
                 [100 * float(row['eval/success_rate']) for row in evaluation],
                 label=label, marker='o', markersize=4, color=color)
    mse.plot([int(row['step']) for row in train],
             [float(row['actor/mse']) for row in train], color=color)

success.axhline(75, ls='--', color='#555555', linewidth=1, label='75% final target')
success.legend(ncol=4, frameon=False, loc='upper center', bbox_to_anchor=(.5, 1.17))
success.set(ylim=(-3, 105), ylabel='Success rate (%)')
fig.suptitle('CS285 HW5 · SAC+BC on cube-single-play')
mse.set(xlabel='Training steps (millions)', ylabel='Actor batch MSE', yscale='log')
mse.set_yticks([.04, .05, .1, .2, .4])
mse.yaxis.set_major_formatter(ScalarFormatter())
mse.set_xticks([0, 200000, 400000, 600000, 800000, 1000000],
              ['0', '0.2', '0.4', '0.6', '0.8', '1.0'])
for ax in [success, mse]:
    ax.grid(alpha=.2)
fig.savefig(out / 'sacbc-cube-alpha-comparison.png', dpi=160)

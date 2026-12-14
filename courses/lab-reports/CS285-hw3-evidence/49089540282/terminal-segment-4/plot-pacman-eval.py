"""Plot recorded ten-episode evaluation returns without running the model."""
import csv
from pathlib import Path

import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter

folder = Path(__file__).resolve().parent
with (folder / 'experiment/log.csv').open() as raw:
    points = [(int(row['step']), float(row['Eval_AverageReturn']))
              for row in csv.DictReader(raw) if row['Eval_AverageReturn']]
steps, scores = zip(*points)
peak = max(points, key=lambda point: point[1])
fig, ax = plt.subplots(figsize=(8, 3.8), layout='constrained')
ax.plot(steps, scores, color='#0072b2', label='Mean of 10 evaluation episodes')
ax.axhline(1500, color='#555555', linestyle='--', label='1500 target')
ax.scatter(*peak, color='#d55e00', zorder=3)
ax.annotate(f'{peak[1]:.0f} at {peak[0] // 1000}k', peak,
            xytext=(5, 8), textcoords='offset points', color='#8f3c00')
ax.set(xlim=(0, 1000000), ylim=(0, 2900), xlabel='Training steps',
       ylabel='Average return', title='CS285 HW3 · MsPacman DQN')
ax.xaxis.set_major_formatter(FuncFormatter(lambda x, _: f'{x / 1000:.0f}k'))
ax.grid(alpha=.18)
ax.legend(frameon=False, loc='upper left')
fig.savefig(folder / 'pacman-full-evaluation.png', dpi=160)

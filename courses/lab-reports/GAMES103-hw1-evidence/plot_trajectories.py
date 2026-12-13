"""Plot the original remote CSV output; never rerun the simulation locally."""
import csv
from pathlib import Path
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

root = Path(__file__).parent / '49073378717'
fig, axes = plt.subplots(2, 2, figsize=(11, 7), constrained_layout=True)
for stem, label in [('rigid', 'Rigid impulse'), ('shape-matching', 'Shape matching')]:
    with (root / f'{stem}-trajectory.csv').open(newline='') as stream:
        rows = list(csv.DictReader(stream))
    assert len(rows) == 360
    get = lambda key: [float(row[key]) for row in rows]
    time = get('time')
    axes[0, 0].plot(get('center_x'), get('center_y'), label=label)
    axes[0, 1].plot(time, get('min_vertex_y'), label=label)
    axes[1, 0].plot(time, get('max_vertex_x'), label=label)
    axes[1, 1].plot(time, get('max_pair_distance_error'), label=label)
axes[0, 0].set(xlabel='Center x', ylabel='Center y', title='Center trajectory')
axes[0, 1].axhline(.01, color='black', linestyle='--', label='Floor 0.01')
axes[0, 1].set(xlabel='Time (s)', ylabel='Minimum vertex y', title='Actual floor penetration retained')
axes[1, 0].axhline(2, color='black', linestyle='--', label='Wall 2')
axes[1, 0].set(xlabel='Time (s)', ylabel='Maximum vertex x', title='Actual wall overshoot retained')
axes[1, 1].set(xlabel='Time (s)', ylabel='Distance error', title='32 sampled vertex pairs')
for axis in axes.flat:
    axis.grid(alpha=.2)
    axis.legend(fontsize=8)
fig.suptitle('GAMES103 HW1 - original remote 360-frame CSV (not Unity runtime)')
fig.savefig(root / 'trajectories.png', dpi=150)

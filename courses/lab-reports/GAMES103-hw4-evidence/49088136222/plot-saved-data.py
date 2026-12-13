"""Plot saved remote CSV/JSON only; performs no simulation."""
import csv
import json
from pathlib import Path
import sys
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np

directory = Path(sys.argv[1])
modes = ['free', 'static', 'moving', 'two-way']
data = {mode: np.genfromtxt(directory / f'{mode}-trajectory.csv', delimiter=',', names=True) for mode in modes}
fig, axes = plt.subplots(2, 3, figsize=(15, 8), constrained_layout=True)
fields = [('min_height', 'Minimum water height'), ('max_height', 'Maximum water height'),
          ('sum_height', 'Sum of column heights (volume / 0.01)'),
          ('relative_cg_residual', 'Relative masked CG residual (last substep)'),
          ('cube_y', 'Cube center height'), ('cube_angular_speed', 'Cube angular speed')]
for ax, (field, title) in zip(axes.flat, fields):
    for mode in modes:
        ax.plot(data[mode]['frame'], data[mode][field], label=mode, linewidth=1.2)
    ax.set_title(title)
    ax.set_xlabel('Frame (8 substeps / frame)')
    ax.grid(alpha=.25)
axes[0, 0].legend()
fig.suptitle('GAMES103 HW4: actual remote 100 x 100 trajectories; numerical adapter, not Unity', fontsize=14)
fig.savefig(directory / 'trajectories.png', dpi=150)
plt.close(fig)

states = {mode: json.loads((directory / f'{mode}-final.json').read_text()) for mode in modes}
limit = max(abs(v) for state in states.values() for v in state['heights'])
fig, axes = plt.subplots(2, 2, figsize=(11, 9), constrained_layout=True)


def hull(points):
    points = sorted(set(points))
    def cross(o, a, b):
        return (a[0]-o[0])*(b[1]-o[1])-(a[1]-o[1])*(b[0]-o[0])
    lo, hi = [], []
    for p in points:
        while len(lo) >= 2 and cross(lo[-2], lo[-1], p) <= 0:
            lo.pop()
        lo.append(p)
    for p in reversed(points):
        while len(hi) >= 2 and cross(hi[-2], hi[-1], p) <= 0:
            hi.pop()
        hi.append(p)
    return np.array(lo[:-1]+hi[:-1]+[lo[0]])


for ax, mode in zip(axes.flat, modes):
    state = states[mode]
    heights = np.array(state['heights']).reshape(100, 100)
    im = ax.imshow(heights.T, origin='lower', extent=(-5.05, 4.95, -5.05, 4.95),
                   cmap='RdBu_r', vmin=-limit, vmax=limit, interpolation='nearest')
    if mode != 'free':
        for body, color in zip(state['bodies'], ['black', '#b07800']):
            q = body['rotation']; x, y, z, w = (q[k] for k in 'xyzw')
            r = np.array([[1-2*(y*y+z*z), 2*(x*y-z*w), 2*(x*z+y*w)],
                          [2*(x*y+z*w), 1-2*(x*x+z*z), 2*(y*z-x*w)],
                          [2*(x*z-y*w), 2*(y*z+x*w), 1-2*(x*x+y*y)]])
            position = np.array([body['position'][k] for k in 'xyz'])
            points = [(r @ (np.array([a,b,c])*.5)+position)[[0,2]]
                      for a in [-1,1] for b in [-1,1] for c in [-1,1]]
            polygon = hull([tuple(p) for p in points])
            ax.plot(polygon[:,0], polygon[:,1], color=color, linewidth=1.5)
    ax.set_title(f'{mode}: frame 360, height [{heights.min():.4g}, {heights.max():.4g}]')
    ax.set_xlabel('World x'); ax.set_ylabel('World z')
fig.colorbar(im, ax=list(axes.flat), label='Water height y', shrink=.85)
fig.suptitle('Final remote height fields; outlines are projected boxes, not contact masks', fontsize=13)
fig.savefig(directory / 'final-heights.png', dpi=150)
plt.close(fig)
print('Rendered two figures from saved remote data:', directory)

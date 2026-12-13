"""Render actual remote mesh/CSV artifacts without running any solver locally."""
import csv
import json
from pathlib import Path
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from mpl_toolkits.mplot3d.art3d import Poly3DCollection
import numpy as np

root = Path(__file__).parent / '49076243761'
cases = [(solver, sphere) for solver in ['implicit_model', 'PBD_model'] for sphere in ['original-sphere', 'moving-sphere']]
fig, axes = plt.subplots(2, 2, figsize=(11, 7), constrained_layout=True)
meshes = plt.figure(figsize=(12, 10))
meshes.subplots_adjust(left=.03, right=.97, bottom=.08, top=.92, wspace=.04, hspace=.10)
for index, (solver, sphere) in enumerate(cases):
    name = f'{solver}-{sphere}'
    with (root / f'{name}.csv').open(newline='') as stream:
        rows = list(csv.DictReader(stream))
    assert len(rows) == 360
    values = lambda key: np.array([float(row[key]) for row in rows])
    time = values('time')
    label = ('Implicit' if solver == 'implicit_model' else 'PBD') + ', ' + sphere
    axes[0, 0].plot(time, values('max_edge_relative_error'), label=label)
    axes[0, 1].plot(time, values('max_speed'), label=label)
    axes[1, 0].plot(time, values('min_sphere_distance'), label=label)
    axes[1, 1].plot(time, values('min_y'), label=label)
    data = json.loads((root / f'{name}-final-mesh.json').read_text())
    vertices = np.array(data['vertices'])
    triangles = np.array(data['triangles']).reshape(-1, 3)
    axis = meshes.add_subplot(2, 2, index + 1, projection='3d')
    # Display horizontal x/z and vertical y, without changing the stored data.
    display = vertices[:, [0, 2, 1]]
    axis.add_collection3d(Poly3DCollection(display[triangles], facecolors='#659ad2', edgecolors='#244765', linewidths=.15, alpha=.8))
    center = np.array([float(rows[-1][f'sphere_{key}']) for key in ['x', 'z', 'y']])
    u, v = np.meshgrid(np.linspace(0, 2*np.pi, 30), np.linspace(0, np.pi, 18))
    axis.plot_wireframe(center[0]+2.7*np.cos(u)*np.sin(v), center[1]+2.7*np.sin(u)*np.sin(v), center[2]+2.7*np.cos(v), color='#bf6534', linewidth=.3)
    axis.scatter(*display[[0, 20]].T, color='crimson', s=18)
    all_points = np.vstack([display, center-2.7, center+2.7])
    low, high = all_points.min(axis=0), all_points.max(axis=0)
    axis.set(xlim=(low[0]-.5, high[0]+.5), ylim=(low[1]-.5, high[1]+.5), zlim=(low[2]-.5, high[2]+.5), xlabel='x', ylabel='z', zlabel='y', title=label)
    axis.view_init(elev=22, azim=-58)
    axis.tick_params(labelsize=8)
    axis.xaxis.labelpad = 1
    axis.yaxis.labelpad = 1
    axis.zaxis.labelpad = 1
    axis.set_box_aspect(np.maximum(high-low, 1))
titles = ['Maximum edge relative error (all edges)', 'Maximum particle speed', 'Minimum free vertex / sphere distance', 'Minimum vertex y']
keys = ['Edge relative error', 'Speed', 'Distance', 'y']
for axis, title, key in zip(axes.flat, titles, keys):
    axis.set(xlabel='Time (s)', ylabel=key, title=title)
    axis.legend(fontsize=7)
    axis.grid(alpha=.2)
axes[1, 0].axhline(2.7, linestyle='--', color='black', linewidth=1)
fig.suptitle('GAMES103 HW2 - original remote CSV; actual strain retained')
fig.savefig(root / 'trajectories.png', dpi=150)
meshes.suptitle('Remote final meshes at 11.988 s - numerical output, not Unity rendering')
meshes.savefig(root / 'final-meshes.png', dpi=150)

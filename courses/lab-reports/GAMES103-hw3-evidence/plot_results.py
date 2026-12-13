"""Plot saved remote trajectories and boundary faces; never run FEM locally."""
import csv
import json
from collections import Counter
from pathlib import Path
import sys
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from mpl_toolkits.mplot3d.art3d import Poly3DCollection
import numpy as np

root = Path(__file__).parent / sys.argv[1]
cases = ['direct-drop', 'direct-jump', 'principal-drop', 'principal-jump']
fig, axes = plt.subplots(3, 2, figsize=(11, 10), constrained_layout=True)
mesh_figure = plt.figure(figsize=(12, 10))
mesh_figure.subplots_adjust(left=.03, right=.97, bottom=.08, top=.92, hspace=.12, wspace=.04)
metrics = [('min_y', 'Lowest node y'), ('max_speed', 'Maximum node speed'),
           ('min_J', 'Minimum determinant F'), ('max_J', 'Maximum determinant F'),
           ('elastic_energy', 'Elastic energy'), ('contact_nodes', 'Floor contact nodes')]
for index, name in enumerate(cases):
    with (root / f'{name}.csv').open(newline='') as stream:
        rows = list(csv.DictReader(stream))
    assert len(rows) == 360
    values = lambda key: np.array([float(row[key]) for row in rows])
    for axis, (metric, _) in zip(axes.flat, metrics):
        axis.plot(values('time'), values(metric), label=name)
    data = json.loads((root / f'{name}-final-mesh.json').read_text())
    vertices = np.array(data['vertices'])
    tets = np.array(data['tetrahedra']).reshape(-1, 4)
    faces = Counter(tuple(sorted(tet[list(corners)])) for tet in tets
                    for corners in [(0, 1, 2), (0, 1, 3), (0, 2, 3), (1, 2, 3)])
    boundary = np.array([face for face, count in faces.items() if count == 1])
    display = vertices[:, [0, 2, 1]]
    axis = mesh_figure.add_subplot(2, 2, index + 1, projection='3d')
    axis.add_collection3d(Poly3DCollection(display[boundary], facecolors='#659ad2', edgecolors='#244765', linewidths=.25, alpha=.9))
    low, high = display.min(axis=0), display.max(axis=0)
    xx, zz = np.meshgrid([low[0]-.2, high[0]+.2], [low[1]-.2, high[1]+.2])
    axis.plot_surface(xx, zz, np.full_like(xx, -3), color='#b7b7b7', alpha=.15)
    axis.set(xlim=(low[0]-.3, high[0]+.3), ylim=(low[1]-.3, high[1]+.3), zlim=(-3.2, high[2]+.3),
             xlabel='x', ylabel='z', zlabel='y', title=f'{name} ({len(boundary)} boundary faces)')
    axis.set_box_aspect(np.maximum(high-low, .5))
    axis.view_init(elev=22, azim=-58)
    axis.tick_params(labelsize=8)
    axis.xaxis.labelpad = axis.yaxis.labelpad = axis.zaxis.labelpad = 1
for axis, (_, title) in zip(axes.flat, metrics):
    axis.set(xlabel='Time (s)', title=title)
    axis.grid(alpha=.2)
    axis.legend(fontsize=7)
axes[0, 0].axhline(-3, linestyle='--', linewidth=1, color='black')
axes[1, 0].axhline(0, linestyle='--', linewidth=1, color='black')
fig.suptitle('GAMES103 HW3 - original remote full-house numerical trajectories')
fig.savefig(root / 'trajectories.png', dpi=150)
mesh_figure.suptitle('Remote final house meshes at 10.8 s - boundary faces, not Unity rendering')
mesh_figure.savefig(root / 'final-meshes.png', dpi=150)

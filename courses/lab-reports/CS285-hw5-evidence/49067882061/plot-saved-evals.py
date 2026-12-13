"""Plot existing remote evaluation CSVs; performs no model execution."""
from pathlib import Path
import csv
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

root = Path('D:/develops/git/github/langnote/courses/lab-reports/CS285-hw5-evidence/49067882061')
fig, axes = plt.subplots(1,2,figsize=(12,4.5),constrained_layout=True)
for ax,task,cutoff,threshold in zip(axes,['cube','soccer'],[600000,500000],[60,5]):
    rows = list(csv.DictReader((root / ('iql-'+task) / 'eval.csv').open()))
    x = [int(row['step']) for row in rows]
    y = [100*float(row['eval/success_rate']) for row in rows]
    ax.plot(x,y,marker='o',label='IQL alpha=3, expectile=0.9, seed=0')
    ax.axvline(cutoff,color='gray',linestyle='--',label='Audited saved checkpoint')
    ax.axhline(threshold,color='darkred',linestyle=':',label=f'Official final target >{threshold}%')
    ax.set_xlabel('Original training step');ax.set_ylabel('Success rate (%) over 25 episodes')
    ax.set_title(f'{task}: final {y[-1]:g}%, best {max(y):g}%')
    ax.set_ylim(-2,102);ax.grid(alpha=.25);ax.legend(fontsize=8,loc='lower right' if task=='cube' else 'upper left')
fig.suptitle('CS285 HW5: completed original million-step IQL continuations; single seed')
fig.savefig(root/'iql-success.png',dpi=160)
print('Rendered saved IQL evaluation curves:',root/'iql-success.png')

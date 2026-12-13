"""Plot downloaded original remote PPL values without running the course model."""
import json
from pathlib import Path

import matplotlib
matplotlib.use('Agg')
from matplotlib import pyplot as plt

root=Path(__file__).resolve().parent
summary=json.loads((root/'lab4-quantization-results/summary.json').read_text())
baseline=json.loads((root.parent/'48994892910/lab4-baseline-results/summary.json').read_text())
assert summary['status']=='eight_original_quantization_comparisons_completed'
values={row['experiment']:row['perplexity'] for row in summary['results']}
figure,axes=plt.subplots(1,2,figsize=(12,4.6),gridspec_kw={'width_ratios':[1.6,1]})
labels=['Dense FP32','Plain 3-bit','Salient 1%','Random 1%','Auto 20 ratios']
numbers=[baseline['dense_ppl']]+[values[name] for name in ['plain_3bit','salient_1percent','random_1percent','auto_scale_20ratios']]
bars=axes[0].bar(labels,numbers,color=['#70808c','#b15d51','#477e74','#c68b59','#4b6598'])
axes[0].bar_label(bars,fmt='%.3f',padding=4,fontsize=9)
axes[0].set_ylim(0,142)
axes[0].tick_params(axis='x',labelrotation=20)
axes[0].set_title('Original quantization comparisons')
scales=[1,2,3,4]
numbers=[values[f'scale_{scale}'] for scale in scales]
axes[1].plot(scales,numbers,'o-',color='#4b6598',linewidth=2)
for scale,value in zip(scales,numbers):
    axes[1].annotate(f'{value:.3f}',(scale,value),xytext=(0,9),textcoords='offset points',ha='center',fontsize=9)
axes[1].set(xticks=scales,xlabel='Salient-channel scale factor',ylim=(0,142),title='Original scale-factor ablation')
for axis in axes:
    axis.set_ylabel('WikiText perplexity (lower is better)')
    axis.grid(axis='y',alpha=.2)
    axis.set_axisbelow(True)
figure.suptitle('OPT-1.3B | original 40 x 2048 windows | CPU FP32 pseudo quantization')
figure.text(.5,.015,'Runs 48994892910 / 48997286033. Uniform theoretical bit counts do not measure packed storage or latency.',
             ha='center',fontsize=8)
figure.tight_layout(rect=(0,.045,1,.94))
figure.savefig(root/'perplexity-comparisons.png',dpi=160)
plt.close(figure)

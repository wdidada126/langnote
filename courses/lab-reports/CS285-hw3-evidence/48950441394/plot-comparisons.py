from pathlib import Path
import csv,json,math,sys
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
base=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent
out=base/'comparisons';out.mkdir(exist_ok=True)
def read(name):
 root=base/name;return list(csv.DictReader(next(root.rglob('log.csv')).open()))
def series(rows,key):
 pairs=[(int(r['step']),float(r[key])) for r in rows if r.get(key)]
 assert pairs and all(math.isfinite(v) for _,v in pairs)
 return [x for x,_ in pairs],[y for _,y in pairs]
data={n:read(n) for n in ['hopper','hopper-clip','cheetah','cheetah-auto','pacman']}
summary={}
for n,rows in data.items():
 x,y=series(rows,'Eval_AverageReturn');m=max(y);summary[n]={'max_logged_step':max(int(r['step']) for r in rows),'last_eval_step':x[-1],'eval_count':len(y),'maximum_eval_return':m,'maximum_eval_step':x[y.index(m)],'final_eval_return':y[-1],'last10_eval_mean':sum(y[-10:])/len(y[-10:]),'formal_submission':False}
for kind,names in [('cheetah',['cheetah','cheetah-auto']),('hopper',['hopper','hopper-clip'])]:
 fig,axes=plt.subplots(2,1,figsize=(10,8),sharex=True)
 for n in names:
  x,y=series(data[n],'Eval_AverageReturn');axes[0].plot(x,y,label=n)
 axes[0].set(ylabel='Mean evaluation return',title=kind+' - actual full training, seed 1');axes[0].legend()
 if kind=='cheetah':
  for n in names:
   x,y=series(data[n],'temperature');axes[1].plot(x,y,label=n)
  axes[1].set(ylabel='Temperature alpha',xlabel='Environment steps')
  x,y=series(data['cheetah-auto'],'temperature');summary['cheetah-auto']['temperature']={'first':y[0],'minimum':min(y),'minimum_step':x[y.index(min(y))],'maximum':max(y),'maximum_step':x[y.index(max(y))],'final':y[-1]}
 else:
  for n in names:
   x,y=series(data[n],'q_values');axes[1].plot(x,y,label=n,alpha=.8)
   summary[n]['q_values']={'maximum':max(y),'final':y[-1],'last10_logged_mean':sum(y[-10:])/len(y[-10:])}
  axes[1].set(ylabel='Logged batch mean Q(s,a)',xlabel='Environment steps')
 axes[1].legend();fig.tight_layout();fig.savefig(out/(kind+'-comparison.png'),dpi=150);plt.close(fig)
fig,ax=plt.subplots(figsize=(10,5))
for key,label in [('Train_EpisodeReturn','Training episode return'),('Eval_AverageReturn','Mean evaluation return')]:
 x,y=series(data['pacman'],key);ax.plot(x,y,label=label,alpha=.7)
ax.axhline(1500,color='gray',linestyle='--',label='Reference score 1500');ax.set(xlabel='Environment steps',ylabel='Return',title='MsPacman - partial cancelled run, seed 1; not full budget');ax.legend();fig.tight_layout();fig.savefig(out/'pacman-partial.png',dpi=150);plt.close(fig)
summary['source_run']=48950441394;summary['source_sha']='7409bb58d558e5b4556b01a971ecd25ac3214038';summary['scope']='Curves and statistics from original artifact CSV; no model execution. Pacman is partial.'
(out/'comparison-summary.json').write_text(json.dumps(summary,indent=2)+'\n');print(json.dumps(summary,indent=2))

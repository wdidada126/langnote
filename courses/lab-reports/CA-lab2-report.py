"""Build a reproducible PDF from downloaded Actions artifacts, never execute labs.
Usage: python CA-lab2-report.py <evidence-directory>
"""
import json, pathlib, re, sys, statistics, hashlib
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Image, PageBreak, Table, TableStyle
from reportlab.lib.styles import getSampleStyleSheet
from reportlab.lib import colors
root=pathlib.Path(sys.argv[1]); run=json.loads((root/'run.json').read_text(encoding='utf-8-sig'))
assert run['status']=='completed' and run['conclusion']=='success', 'Require terminal success'
files={p.name:p for p in (root/'artifacts').rglob('*.log')}
width={'CHAR':1,'SHORT':2,'INT32':4,'INT64':8,'FLOAT':4,'DOUBLE':8}
def counts(name,warmup=0):
    text=files[name].read_text(); assert 'PASS' in text,name
    data=[tuple(map(int,m)) for m in re.findall(r'COUNT rep=(\d+) dpu=(\d+) tasklet=(\d+) value=(\d+)',text)]
    return [v for rep,d,t,v in data if rep>=warmup]
axpy={}
for dtype in width:
    for n in range(1,25):
        name=f'axpy-{dtype}-{n}-8MiB.log'
        values=counts(name);assert len(values)==n,name
        assert f'elements={8388608//width[dtype]}' in files[name].read_text()
        axpy[dtype,n]=values
red={}
for version in range(4):
    for n in [1,3,8,16,24]:
        for size in [16384,1048576,16777216]:
            name=f'reduction-{version}-{n}-{size}.log';v=counts(name);assert len(v)==n,name
            red[version,n,size]=max(v)
transfers={}
for mode in ['SERIAL','PARALLEL','BROADCAST']:
    for n in [1,2,4,8,16,32,64]:
        for size in [1,24,48]:
            name=f'transfer-{mode}-{n}-{size}.log';text=files[name].read_text()
            assert 'Outputs are equal' in text,name
            match=re.search(r'AGGREGATE_MBPS to=([\d.]+) from=([\d.]+)',text);assert match,name
            transfers[mode,n,size]=tuple(map(float,match.groups()))
ops={}
for dtype in width:
    for op in range(1,5): ops[dtype,op]=statistics.mean(counts(f'op-{dtype}-{op}.log',1))
summary={'commit':run['headSha'],'run':run['databaseId'],'axpy_large_cases':len(axpy),'reduction_large_cases':len(red),'transfer_cases':len(transfers),'operation_cases':len(ops),'counter_semantics':'shared DPU register interval samples, not exclusive retired instructions per tasklet','physical_hardware_bandwidth_verified':False}
(root/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
fig,axes=plt.subplots(3,1,figsize=(8,9),constrained_layout=True)
for ax,size in zip(axes,[1,24,48]):
    for mode in ['SERIAL','PARALLEL','BROADCAST']:
        for direction in [0,1]:
            if mode=='BROADCAST' and direction==1: continue
            ns=[1,2,4,8,16,32,64]
            ax.plot(ns,[transfers[mode,n,size][direction] for n in ns],marker='o',label=mode+(' H2D' if direction==0 else ' D2H'))
    ax.set_xscale('log',base=2);ax.set_xticks(ns,labels=ns);ax.set_title(f'{size} MiB per DPU: emulated transfer bandwidth');ax.set_ylabel('Aggregate MB/s');ax.grid(alpha=.3);ax.legend(fontsize=7,ncol=3)
axes[-1].set_xlabel('DPUs');fig.savefig(root/'transfer.png',dpi=140);plt.close(fig)
fig,axes=plt.subplots(3,2,figsize=(8,9),constrained_layout=True)
for ax,dtype in zip(axes.flat,width):
    ns=list(range(1,25));ax.plot(ns,[max(axpy[dtype,n]) for n in ns],marker='.',label='maximum interval')
    ax.plot(ns,[statistics.mean(axpy[dtype,n]) for n in ns],label='mean interval')
    ax.set_title(dtype+' AXPY, 8 MiB');ax.set_xlabel('Tasklets');ax.set_ylabel('Counter interval');ax.grid(alpha=.3);ax.legend(fontsize=7)
fig.savefig(root/'axpy.png',dpi=140);plt.close(fig)
fig,axes=plt.subplots(3,1,figsize=(8,9),constrained_layout=True)
labels=['serial final','barrier tree','handshake tree','mutex sum']
for ax,size in zip(axes,[16384,1048576,16777216]):
    for version in range(4):
        ns=[1,3,8,16,24];ax.plot(ns,[red[version,n,size] for n in ns],marker='o',label=labels[version])
    ax.set_title(f'Reduction {size} bytes');ax.set_ylabel('Maximum counter interval');ax.set_xlabel('Tasklets');ax.grid(alpha=.3);ax.legend(fontsize=7)
fig.savefig(root/'reduction.png',dpi=140);plt.close(fig)
fig,ax=plt.subplots(figsize=(8,4),constrained_layout=True)
for op in range(1,5):ax.bar([i+(op-2.5)*.18 for i in range(6)],[ops[dtype,op] for dtype in width],width=.18,label=['add','subtract','multiply','divide'][op-1])
ax.set_xticks(range(6),labels=list(width));ax.set_ylabel('Mean tasklet counter interval');ax.set_title('Operations: 257 total elements, 3 DPUs x 3 tasklets');ax.legend();fig.savefig(root/'operations.png',dpi=140);plt.close(fig)
styles=getSampleStyleSheet();story=[]
def para(t,style='BodyText'):story.extend([Paragraph(t,styles[style]),Spacer(1,9)])
def plot(name):story.append(Image(str(root/name),width=500,height=562))
para('CA Fall 2026 Lab2: UPMEM Programming','Title')
para('SDK simulator experiments and correctness report','Heading2')
para('Source: '+run['headSha']+'; Actions run '+str(run['databaseId'])+'. SDK 2023.1.0 pinned to CMU-SAFARI/UPMEM commit 84a0dcd3f57ded98ea049f2be5d45c71eda96ace. All course compilation and execution occurred in Actions, in Ubuntu 20.04.')
para('Implementation','Heading2')
para('Task1 implements serial and parallel transfers in both directions and host-to-DPU broadcast. Distinct deterministic input patterns and sentinel-filled receive buffers detect missing transfers. Broadcast copies one shared payload to each DPU. Task2 separates logical element counts from 8-byte DMA padding, handles uneven multi-DPU partitions and cached tail blocks, and computes AXPY using strided tasklet work. Task3 adds addition, subtraction, multiplication and division across six types. Task4 implements single-tasklet final accumulation, barrier tree, handshake tree and mutex final accumulation. Trees explicitly handle non-power-of-two tasklet counts.')
para('Verified matrix','Heading2')
para('Task1: 63 capacity cases (3 transfer modes x 7 DPU counts x 3 capacities), with broadcast readback via parallel transfers. Task2: 144 cases (six data types x all tasklet counts 1-24), each with 8 MiB input per DPU; separate uneven three-DPU cases include warmup and repeated launches. Task3: 24 operation/type cases. Task4: 60 capacity cases (four versions x five tasklet counts x three capacities), plus repeated three-DPU boundary cases. Each result is checked against host arithmetic; instruction samples are retained for every tasklet.')
para('Measurement interpretation','Heading2')
para('The SDK performance register is shared across the DPU. Per-tasklet start/stop intervals include instructions issued by other runnable tasklets. The provided helper also quantizes and compensates reads. These charts report interval samples, not exact exclusive per-tasklet instruction attribution. Maximum interval is a workload-span proxy; neither it nor simulator wall time proves physical-hardware speed. Hardware instruction attribution and physical bandwidth remain unverified.')
for n in [1,64]:
    candidates=[(v[0],mode,size) for (mode,k,size),v in transfers.items() if k==n]
    best=max(candidates)
    para(f'Maximum emulated host-to-DPU bandwidth at {n} DPU(s): {best[0]:.2f} MB/s ({best[1]}, {best[2]} MiB per DPU). These values include host memory/API overhead and are not expected UPMEM physical limits.')
story.append(PageBreak());para('Task1: Transfer bandwidth','Title');plot('transfer.png')
story.append(PageBreak());para('Task2: AXPY tasklet scaling','Title');plot('axpy.png')
story.append(PageBreak());para('Task3: Operations and data types','Title');story.append(Image(str(root/'operations.png'),width=500,height=250))
para('Comparisons and boundaries','Heading2')
para('Counter samples depend on operation lowering, element width, per-tasklet work and synchronization. Software floating-point or wide-integer arithmetic may expand into multiple DPU instructions. This small uneven-partition experiment is a functional and interval-counter comparison; it is not an equal-byte throughput benchmark. Assembly inspection is recommended by the handout but is not included in this report. Raw logs make the precise matrix and samples auditable.')
for dtype in width:
    vals={op:ops[dtype,op] for op in range(1,5)}
    para(f'{dtype}: minimum mean interval {min(vals.values()):.0f}; maximum {max(vals.values()):.0f}.')
story.append(PageBreak());para('Task4: Reduction synchronization','Title');plot('reduction.png')
story.append(PageBreak());para('Reduction observations and acceptance limits','Title')
for size in [16384,1048576,16777216]:
    value,version,n=min((v,k,t) for (k,t,b),v in red.items() if b==size)
    para(f'{size} bytes: smallest measured maximum interval is {value} for {labels[version]} with {n} tasklets. This ranks the measured interval proxy, not physical elapsed time.')
para('All reduction variants return the same signed 64-bit host reference sum, including non-power-of-two tasklet counts. Final serial accumulation has a sequential section; barriers require all tasklets to rendezvous at every level; handshake trees synchronize only actual partners; mutex sums serialize updates. Large vectors amortize final synchronization over local MRAM work. The plotted measurements determine which version has the smallest interval for each tested size rather than assuming a universal winner.')
para('Not claimed: physical UPMEM hardware bandwidth, formal state-space verification, private grader results, Moodle delivery, course credit, or the optional RGB/grayscale bonus. Inputs are deterministic bounded arithmetic cases; floating-point NaN, infinity and overflow semantics are not exhaustively validated. All raw artifacts, source SHA and per-file SHA256 are retained alongside this report.')
SimpleDocTemplate(str(root/'report_lab2.pdf'),pagesize=(612,792),leftMargin=40,rightMargin=40,topMargin=36,bottomMargin=36).build(story)
print(json.dumps(summary))

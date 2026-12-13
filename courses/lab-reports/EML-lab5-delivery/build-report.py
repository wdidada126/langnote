"""Build the public self-study PDF from archived, verified remote evidence."""
import hashlib
import json
import textwrap
from pathlib import Path
from xml.sax.saxutils import escape

from reportlab.lib import colors
from reportlab.lib.enums import TA_LEFT
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle, getSampleStyleSheet
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle, PageBreak, Preformatted

here = Path(__file__).resolve().parent
evidence = here.parent/'EML-lab5-evidence/49012373804'
metrics = json.loads((evidence/'derived-kernel-summary.json').read_text())
comparison = json.loads((evidence/'chat-comparison-summary.json').read_text())
chat = comparison['results']['all_techniques']
run = json.loads((evidence/'run.json').read_text(encoding='utf-8-sig'))
assert run['conclusion'] == 'success' and chat['completed_turn']
assert metrics['source_sha'] == chat['source_sha'] == run['headSha']
assert comparison['status'] == 'six_original_complete_chat_turns_verified'
assert all(row['completed_turn'] for row in comparison['results'].values())
target = here/'output/pdf/EML-lab5-report.pdf'
target.parent.mkdir(parents=True, exist_ok=True)
styles = getSampleStyleSheet()
styles.add(ParagraphStyle(name='BodyLab', fontName='Helvetica', fontSize=10.5, leading=14, spaceAfter=9))
styles.add(ParagraphStyle(name='CodeLab', fontName='Courier', fontSize=8, leading=10, spaceAfter=8))
styles.add(ParagraphStyle(name='SmallLab', fontName='Helvetica', fontSize=8.5, leading=11, spaceAfter=7))
story = []
def p(text, style='BodyLab'):
    story.append(Paragraph(text, styles[style]))
def h(text):
    p(text, 'Heading2')

p('EfficientML Lab 5 x86 implementation and results', 'Title')
p('Public self-study report | Name and student ID not supplied', 'SmallLab')
p('All five selected x86 optimization implementations pass the unchanged original evaluation. '
  'The specified quantized LLaMA2-7B chat model also completes a full turn with each of the six implementations. '
  'This report records GitHub Actions CPU results and the exact code patch. It is not a Canvas submission or an official grade.')
h('Reproducible scope')
p('Official starter: mit-han-lab/tinychat-tutorial, commit f24121529bbbb34582bbc78f0f7c36bd3488fc26. '
  'Implementation branch: edidada/eml-lab5. Verified source: '+metrics['source_sha']+'.', 'SmallLab')
p('Remote run: https://github.com/edidada/tinychat-tutorial/actions/runs/49012373804. '
  'Ubuntu 24.04, AMD EPYC 7763, four visible logical CPUs (two cores, two threads per core). '
  'Original compiler flags include -std=c++11 -pthread -g -O0 -mavx2 -mfma -ffast-math. '
  'MAKEFLAGS=-l2 limits build load; it does not change these flags or runtime thread counts.')
p('W4A8 weights use QM_x86 offline nibble ordering, quantization group size 32. '
  'The original test uses m=1, n=32000, k=4096, one warmup and ten timed iterations per implementation. '
  'All six original sanity checks pass. Reference, Makefile, evaluate.sh, test_linear.cc and chat.cc remain unchanged. '
  'ARM starter branches are retained and are outside the selected ISA scope.')
h('Measured linear kernel performance')
data=[['Implementation','Average ms','GOPs','Speedup']]
for name,row in metrics['measurements'].items():
    data.append([name.replace('multithreading_loop_unrolling','threading + unrolling'),
                 f"{row['average_ms']:.3f}",f"{row['gops']:.3f}",f"{row['speedup_vs_reference']:.2f}x"])
table=Table(data,colWidths=[220,76,69,66],hAlign='LEFT')
table.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,0),colors.HexColor('#e8edf2')),
 ('FONTNAME',(0,0),(-1,0),'Helvetica-Bold'),('FONTNAME',(0,1),(-1,-1),'Helvetica'),
 ('FONTSIZE',(0,0),(-1,-1),9),('LEADING',(0,0),(-1,-1),12),
 ('TOPPADDING',(0,0),(-1,-1),7),('BOTTOMPADDING',(0,0),(-1,-1),7),
 ('ALIGN',(1,0),(-1,-1),'RIGHT'),('LINEBELOW',(0,0),(-1,0),.6,colors.grey)]))
story.append(table);story.append(Spacer(1,12))
p('These linear-kernel speedups compare implementations within the same final run, whose combined kernel measures 6.29x. '
  'Historical Intel and AMD runs measured 7.15x and 6.23x respectively; those baselines are kept separate. '
  'The original O0 configuration is retained for fidelity; these values do not establish performance for an optimized release build.')
story.append(PageBreak())
h('Why each implementation changes performance')
for title,text in [
 ('Loop unrolling','Four output columns share an activation block while maintaining four separate accumulators. This reduces repeated activation loads and loop control. Low and high weight nibbles are decoded separately, shifted by zero point 8, and scaled with their respective 32-element group scales.'),
 ('Multithreading','The original four workers receive disjoint output-column ranges and share read-only quantized activations. Quantization finishes before workers start, and the caller joins workers before returning. Independent work runs concurrently; thread startup, memory bandwidth and two physical cores limit scaling. Failed thread creation falls back to synchronous execution of that worker range.'),
 ('SIMD programming','AVX2 loads 32 packed bytes and extracts 64 four-bit weights. Subtracting 8 restores signed weights. Absolute weights and sign-adjusted activations permit unsigned-by-signed maddubs dot products, followed by widening accumulation and group-specific scaling. Original activation quantization is within [-127,127], avoiding the -128 sign-negation corner; pair sums are far inside int16 saturation limits.'),
 ('Multithreading with loop unrolling','Four workers partition complete four-column groups so unrolled writes cannot overlap. This combines activation reuse with parallel independent output accumulation. Speedups are not multiplicative because memory traffic and scheduling costs remain shared.'),
 ('All techniques','The original eight-worker structure combines AVX2 with four quantization blocks per iteration. Separate group scales are applied before floating-point accumulation. Eight software threads on four logical CPUs do not create eight hardware cores. The combined kernel is the fastest measured implementation, but oversubscription and bandwidth still limit scaling.')]:
    p(title,'Heading3');p(text)
h('Original model deployment')
p('The official download_model.py command uses --model LLaMA_7B_2_chat --QM QM_x86 and verifies original MD5 '
  '18f2193ccb393c7bca328f42427ef233 before extraction. The unchanged chat executable is left at its original '
  '512-token upper limit and sampling configuration; the harness sends one prompt and stops only after the application returns to the next USER prompt.')
story.append(PageBreak())
h('Six complete chat turns on the same runner')
p('Prompt for every implementation: '+escape(chat['prompt']))
data=[['Implementation','Whole turn s','Decode ms/step','Steps','Wall ratio']]
for name,row in comparison['results'].items():
    label=name.replace('multithreading_loop_unrolling','threading + unrolling')
    data.append([label,f"{row['wall_seconds_launch_to_next_prompt']:.3f}",
                 f"{row['decode_average_ms']:.3f}",str(row['decode_profile_count']),
                 f"{row['observed_whole_turn_speedup_vs_reference']:.3f}"])
table=Table(data,colWidths=[171,66,91,38,65],hAlign='LEFT')
table.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,0),colors.HexColor('#e8edf2')),
 ('FONTNAME',(0,0),(-1,0),'Helvetica-Bold'),('FONTNAME',(0,1),(-1,-1),'Helvetica'),
 ('FONTSIZE',(0,0),(-1,-1),8),('LEADING',(0,0),(-1,-1),11),
 ('TOPPADDING',(0,0),(-1,-1),7),('BOTTOMPADDING',(0,0),(-1,-1),7),
 ('ALIGN',(1,0),(-1,-1),'RIGHT'),('LINEBELOW',(0,0),(-1,0),.6,colors.grey)]))
story.append(table);story.append(Spacer(1,12))
p('Whole-turn timing runs from process launch through the next USER prompt and includes model initialization, '
  'prompt processing, sampling and decoding. The original decode profiler excludes prompt processing. '
  'The combined implementation takes 152.785 seconds versus the reference 879.730 seconds, '
  'an observed whole-turn ratio of 5.758. These scopes differ from the linear-kernel timing.')
p('Outputs are not identical: reference, loop unrolling, multithreading and threading + unrolling produce '
  '&quot;The answer to 2+2 is 4.&quot; with 12 profiled steps; SIMD and all techniques produce '
  '&quot;The answer to 2 plus 2 is 4.&quot; with 13. The same original sampling configuration can follow '
  'different generation paths after floating-point accumulation changes. These wall ratios compare actual '
  'observed turns with different work; they are not controlled equal-token speedups. Only one sequential '
  'observation per implementation was collected, without random-order control or confidence intervals.')
p('Every original chat returns to its next USER prompt with the original 512-token upper limit intact. '
  'The harness then sends SIGTERM because the application loops indefinitely; process return code -15 '
  'records that deliberate stop. All original transcripts and per-implementation summaries are preserved.')
story.append(PageBreak())
h('Implementation patch')
p('The following is the exact diff for the five selected starter files against the official starter commit. '
  'The accompanying self-study-x86.patch is the authoritative machine-applicable patch; long printed lines wrap. '
  'Full source files are included under source/kernels/starter_code/. The self-study name is not a student ID.')
patch=(here/'self-study-x86.patch').read_text()
for section_index, section in enumerate(patch.split('diff --git ')[1:]):
    lines=('diff --git '+section).splitlines()
    label=lines[0].split(' b/')[-1]
    wrapped=[]
    for line in lines:
        wrapped.extend(textwrap.wrap(line,width=98,expand_tabs=False,replace_whitespace=False,
                        drop_whitespace=False,subsequent_indent='    ') or [''])
    for start in range(0,len(wrapped),60):
        if section_index or start:
            story.append(PageBreak())
        p(escape(label)+(' (continued)' if start else ''),'Heading3')
        story.append(Preformatted('\n'.join(wrapped[start:start+60]),styles['CodeLab']))
h('Evidence and delivery')
p('Verified complete Actions artifact 16635226907: 18743 bytes; SHA256 '
  '12f40474f59a7d59a9c010c29c832244ca278513c763e63e1068beb146e4635c matches the API digest, and every ZIP entry passes CRC. '
  'The evidence directory preserves all six original evaluation logs, transcripts and separate summaries, '
  'CPU/compiler configuration and download verification. derived-kernel-summary.json is explicitly parsed '
  'from the unchanged evaluation logs; original downloaded summaries have not been rewritten.', 'SmallLab')
p('Official materials: https://hanlab.mit.edu/courses/2026-fall-65940 and the linked Lab5 release folder. '
  'Both official DOCX files were fetched and hashed in run 48995399897. '
  'All reported course compilation and inference ran remotely. No formal submission, grade, personal-device benchmark or ARM result is claimed.', 'SmallLab')
def footer(canvas,doc):
    canvas.saveState();canvas.setFont('Helvetica',8)
    canvas.drawString(42,24,'EfficientML Lab 5 | x86 public self-study')
    canvas.drawRightString(A4[0]-42,24,str(doc.page));canvas.restoreState()
SimpleDocTemplate(str(target),pagesize=A4,rightMargin=42,leftMargin=42,topMargin=40,bottomMargin=42,
                  title='EfficientML Lab 5 x86 implementation and results',author='Public self-study').build(story,onFirstPage=footer,onLaterPages=footer)
print(target)
print('PDF SHA256',hashlib.sha256(target.read_bytes()).hexdigest())

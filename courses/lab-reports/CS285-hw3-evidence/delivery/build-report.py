"""Build the HW3 report from the archived training CSVs."""

import csv
from pathlib import Path
from statistics import mean
from tempfile import TemporaryDirectory

import matplotlib
from reportlab import rl_config
from reportlab.lib import colors
from reportlab.lib.pagesizes import letter
from reportlab.lib.styles import ParagraphStyle
from reportlab.platypus import Image, PageBreak, Paragraph, SimpleDocTemplate, Table, TableStyle

matplotlib.use("Agg")
import matplotlib.pyplot as plt

# Keep native binary streams so Git does not apply checkout line ending conversion.
rl_config.useA85 = 0

DELIVERY = Path(__file__).resolve().parent
EVIDENCE = DELIVERY.parent
ORIGINAL = EVIDENCE / "48950441394"
PACMAN = EVIDENCE / "49089540282" / "terminal-segment-4" / "experiment" / "log.csv"
BLUE, ORANGE, GREEN, PURPLE = "#1b568c", "#b6592b", "#1c7763", "#70448c"
INK, MUTED, PALE = "#152f45", "#435869", "#edf3f7"
EVAL = "Eval_AverageReturn"


def read(path):
    with path.open(newline="") as file:
        return list(csv.DictReader(file))


def series(rows, metric=EVAL):
    return [(int(row["step"]), float(row[metric])) for row in rows if row.get(metric)]


def draw(ax, points, label, color, width=1.45):
    steps, values = zip(*points)
    ax.plot([step / 1000 for step in steps], values, label=label, color=color, lw=width)


def legend(ax, columns=1, location="best"):
    ax.legend(loc=location, ncols=columns, fontsize=9, frameon=True, framealpha=0.95)


def axes(ax, label="Mean evaluation return", xlabel=True):
    ax.set_ylabel(label)
    if xlabel:
        ax.set_xlabel("Environment steps (thousands)")
    ax.grid(color="#dce5eb", linewidth=0.6)
    ax.set_axisbelow(True)
    ax.spines[["top", "right"]].set_visible(False)


def figure(fig, path):
    fig.tight_layout(pad=0.75)
    fig.savefig(path, dpi=190, facecolor="white")
    plt.close(fig)


def overlay(path, entries, guide=None, height=3.65):
    fig, ax = plt.subplots(figsize=(8, height))
    for points, label, color in entries:
        draw(ax, points, label, color)
    if guide:
        ax.axhline(guide, color=MUTED, linestyle="--", linewidth=0.9, label=f"Reference {guide:,}")
    axes(ax)
    legend(ax, columns=2)
    figure(fig, path)


def pacman_plot(rows, path):
    train = series(rows, "Train_EpisodeReturn")
    rolling = [(step, mean(value for _, value in train[index - 29:index + 1]))
               for index, (step, _) in enumerate(train) if index >= 29]
    fig, ax = plt.subplots(figsize=(8, 4.25))
    steps, values = zip(*train)
    ax.scatter([step / 1000 for step in steps], values, s=6, alpha=0.19, color=ORANGE,
               linewidths=0, label="Individual training episodes")
    draw(ax, rolling, "Training return (30-episode mean)", ORANGE)
    draw(ax, series(rows), "Evaluation return (10-episode mean)", BLUE)
    ax.axhline(1500, color=MUTED, linestyle="--", linewidth=0.9, label="Reference 1,500")
    ax.scatter([840], [2615], color=BLUE, s=18, zorder=5)
    ax.annotate("2,615 at 840k", xy=(840, 2615), xytext=(693, 3120), fontsize=9, color=BLUE,
                arrowprops={"arrowstyle": "-", "color": BLUE, "lw": 0.8})
    axes(ax, "Episode return")
    ax.set_xlim(0, 1000)
    legend(ax, location="upper left")
    figure(fig, path)


def sac_plot(path, primary, variant, labels, metric, ylabel, guide):
    fig, (returns, diagnostic) = plt.subplots(2, 1, figsize=(8, 6), sharex=True)
    draw(returns, series(primary), labels[0], BLUE)
    draw(returns, series(variant), labels[1], ORANGE)
    returns.axhline(guide, color=MUTED, linestyle="--", linewidth=0.8, label=f"Reference {guide:,}")
    axes(returns, xlabel=False)
    legend(returns, columns=2)
    draw(diagnostic, series(primary, metric), labels[0], BLUE, 1.0)
    draw(diagnostic, series(variant, metric), labels[1], ORANGE, 1.15)
    axes(diagnostic, ylabel)
    figure(fig, path)


def footer(canvas, doc):
    canvas.setStrokeColor(colors.HexColor("#b9c9d4"))
    canvas.line(50, 42, 562, 42)
    canvas.setFont("Helvetica", 9)
    canvas.setFillColor(colors.HexColor(MUTED))
    canvas.drawString(50, 27, "Berkeley CS 285  /  Spring 2026  /  HW3")
    canvas.drawRightString(562, 27, str(doc.page))


def make_report(plots, lunar):
    story = []
    body = ParagraphStyle("Body", fontName="Helvetica", textColor=INK, fontSize=11, leading=15, spaceAfter=11)
    title = ParagraphStyle("Title", parent=body, fontName="Helvetica-Bold", fontSize=27, leading=30, spaceAfter=13)
    heading = ParagraphStyle("Heading", parent=body, fontName="Helvetica-Bold", fontSize=13, leading=17, spaceAfter=6)
    caption = ParagraphStyle("Caption", parent=body, fontSize=9.5, leading=13, textColor=MUTED, spaceAfter=12)

    def p(value, style=body):
        story.append(Paragraph(value, style))

    def panel(name, height):
        story.append(Image(str(plots[name]), width=504, height=height))

    p("Deep Q-Learning and Soft Actor-Critic", title)
    p("CartPole-v1  ·  DQN", heading)
    p("With the original 100,000-step budget, mean evaluation return first reached 500 at 40,000 steps. "
      "After a mid-run decline, the last evaluation also reached 500. The curve uses the original 2,500-step "
      "evaluation interval and seed 1.")
    panel("cartpole", 231)
    p("Figure 1. CartPole-v1 mean evaluation return. The dashed line marks the 500-return reference.", caption)
    p("Implementation", heading)
    p("DQN uses epsilon-greedy environment sampling, replay, hard target updates and masked Bellman targets. "
      "Double DQN selects the next action with the online network and evaluates it with the target network. "
      "SAC uses reparameterized actor gradients, entropy-regularized targets, Polyak updates and optional "
      "automatic temperature and clipped double-Q backups.")

    story.append(PageBreak())
    p("LunarLander-v2 target updates", title)
    p("The default double-DQN configuration first exceeded 200 at 110,000 steps. It peaked at 264.41 and "
      "finished at 194.21. Each setting used the same 500,000-step budget and seed 1.")
    panel("lunar", 260)
    p("Figure 2. The four hard target synchronization periods. I chose this parameter because it controls "
      "how long the bootstrapping network stays fixed. Short intervals refresh estimates quickly and change "
      "the target more often. Long intervals can leave the target behind the online network.", caption)
    rows = [["Target period", "First return ≥ 200", "Peak", "Last", "Last 10 mean"]]
    for period, values in lunar.items():
        first = next(step for step, value in values if value >= 200)
        rows.append([f"{period:,}", f"{first:,}", f"{max(v for _, v in values):.2f}",
                     f"{values[-1][1]:.2f}", f"{mean(v for _, v in values[-10:]):.2f}"])
    table = Table(rows, colWidths=(96, 130, 79, 79, 120), hAlign="LEFT")
    table.setStyle(TableStyle([
        ("FONTNAME", (0, 0), (-1, 0), "Helvetica-Bold"),
        ("FONTSIZE", (0, 0), (-1, -1), 10),
        ("TEXTCOLOR", (0, 0), (-1, -1), colors.HexColor(INK)),
        ("BACKGROUND", (0, 0), (-1, 0), colors.HexColor(PALE)),
        ("LINEBELOW", (0, 0), (-1, 0), 0.6, colors.HexColor("#b9c9d4")),
        ("TOPPADDING", (0, 0), (-1, -1), 6),
        ("BOTTOMPADDING", (0, 0), (-1, -1), 7),
    ]))
    story.append(table)
    p("The 250-step interval had the highest last score. The 1,000-step default reached 200 earliest "
      "and had the highest last-ten mean. The 2,000-step interval had the weakest late performance. "
      "All four curves fluctuate, and the comparison uses one seed.", caption)

    story.append(PageBreak())
    p("MsPacman double DQN", title)
    p("The original configuration completed 1,000,000 environment steps. Its greedy ten-episode mean "
      "first exceeded 1,500 at 570,000 steps (1,788), peaked at 2,615 at 840,000 steps and finished "
      "the evaluation series at 1,186 at 990,000 steps.")
    panel("pacman", 268)
    p("Figure 3. The training mean averages the preceding 30 completed exploratory episodes, with "
      "individual episodes shown as dots. Every blue point averages ten greedy episodes at one checkpoint.", caption)
    p("Why the curves differ early", heading)
    p("Early training actions include substantial epsilon-greedy exploration and therefore often interrupt "
      "the policy's preferred moves. Evaluation takes greedy actions throughout each episode, so it can "
      "expose improvements while exploration still suppresses the observed training mean. Evaluation can "
      "also lag training when the greedy policy repeats a poor move that exploratory actions sometimes escape. "
      "The two averages use different windows and trajectory samples.")
    p("The final checkpoint was reloaded on the remote runner at step 1,000,000. The evaluation schedule "
      "ends at 990,000 under the original loop, and the peak reflects a single fixed seed.")

    story.append(PageBreak())
    p("HalfCheetah-v4 temperature", title)
    panel("cheetah", 378)
    p("Figure 4. Mean evaluation return and recorded temperature for the fixed and automatic settings.", caption)
    p("Both runs passed 6,000. Fixed temperature 0.1 performed better with seed 1, peaking at 10,389.42 "
      "and ending at 10,366.95. Auto-tuning peaked at 9,514.65 and ended at 9,418.01.")
    p("The learned temperature fell from about 0.100 to 0.022 at 31,000 steps. It subsequently rose to "
      "0.121 at 763,000 steps and ended near 0.119. High initial entropy can reduce the dual coefficient. "
      "As the policy concentrates on more coordinated locomotion, a lower entropy can increase the "
      "coefficient to preserve exploration. This explanation follows the update rule and the observed trajectory.")

    story.append(PageBreak())
    p("Hopper-v4 critic backups", title)
    panel("hopper", 378)
    p("Figure 5. Evaluation return and the mean critic estimate on logged training batches.", caption)
    p("Clipped double Q peaked at 2,155.79 and ended at 1,488.38. It crossed the 1,500 reference during "
      "training. Single Q peaked at 872.00 and ended at 682.46. The clipped run also had the higher "
      "last-ten evaluation mean (1,525.07 versus 747.14).")
    p("Single-Q estimates rise faster early and are higher for much of the run. The clipped backup takes "
      "the smaller of two target estimates, reducing the effect of a single high error that the actor "
      "might exploit. The logged curves use different replay batches and learned policies, so a direct "
      "bias measurement would require matched states and independently estimated returns.")

    story.append(PageBreak())
    p("InvertedPendulum and provenance", title)
    panel("pendulum", 230)
    p("Figure 6. Both SAC sanity runs reached and ended at a mean return of 1,000 within the "
      "50,000-step budget. Each first reached 1,000 at 30,000 steps.", caption)
    p("Remote training and checks", heading)
    p("Eleven completed experiments came from GitHub Actions run 48950441394 at commit 7409bb58. "
      "The original Pacman job reached the runner time limit. The completed Pacman trajectory began "
      "in run 49065342690 and resumed at step 279,406 in run 49089540282 at commit a6280383. "
      "All 12 experiments used seed 1. The independent gate exercised nine implementation checks, and "
      "the Pacman gate added five checks for saving and restoring complete training state.")
    p("The CPU runs used the original workload budgets and a recorded dependency resolution. "
      "The package preserves the project metadata and lockfile. The archive contains the seven "
      "named experiment directories and the five additional LunarLander and InvertedPendulum runs.")
    p('<link href="https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw3.pdf" '
      'color="#1b568c">Spring 2026 assignment</link>', caption)

    document = SimpleDocTemplate(str(DELIVERY / "CS285-hw3-report.pdf"), pagesize=letter,
                                 leftMargin=48, rightMargin=48, topMargin=43, bottomMargin=54,
                                 title="CS285 HW3 | Deep Q-Learning and Soft Actor-Critic")
    document.build(story, onFirstPage=footer, onLaterPages=footer)


def main():
    names = ("cartpole", "lunar", "lunar-target-250", "lunar-target-500", "lunar-target-2000",
             "cheetah", "cheetah-auto", "hopper", "hopper-clip", "pendulum", "pendulum-auto")
    records = {name: read(next((ORIGINAL / name).rglob("log.csv"))) for name in names}
    lunar = {1000: series(records["lunar"]), **{
        period: series(records[f"lunar-target-{period}"]) for period in (250, 500, 2000)
    }}
    with TemporaryDirectory() as scratch:
        plots = {name: Path(scratch) / f"{name}.png" for name in ("cartpole", "lunar", "cheetah", "hopper", "pendulum")}
        plots["pacman"] = DELIVERY / "pacman-returns.png"
        overlay(plots["cartpole"], [(series(records["cartpole"]), "DQN", BLUE)], guide=500)
        overlay(plots["lunar"], [(values, f"{period:,} steps", color) for (period, values), color in
                                 zip(lunar.items(), (BLUE, ORANGE, GREEN, PURPLE))], guide=200, height=4.13)
        pacman_plot(read(PACMAN), plots["pacman"])
        sac_plot(plots["cheetah"], records["cheetah"], records["cheetah-auto"],
                 ("Fixed (0.1)", "Automatic"), "temperature", "Temperature", 6000)
        sac_plot(plots["hopper"], records["hopper"], records["hopper-clip"],
                 ("Single Q", "Clipped double Q"), "q_values", "Logged batch mean Q", 1500)
        overlay(plots["pendulum"], [(series(records["pendulum"]), "Fixed", BLUE),
                                    (series(records["pendulum-auto"]), "Automatic", ORANGE)], guide=1000)
        make_report(plots, lunar)


if __name__ == "__main__":
    main()

# EfficientML Lab5 x86 public self-study delivery

The five x86 implementations pass the unchanged original six-implementation test at source `d913da83f085c18b949b068ab0a342ae10eba4b4`, GitHub Actions run [48996840002](https://github.com/edidada/tinychat-tutorial/actions/runs/48996840002). The official LLaMA2-7B QM_x86 model also completes one turn through the unchanged `./chat` application. This package does not claim a formal grade, Canvas submission, ARM implementation or personal-device benchmark.

- `output/pdf/EML-lab5-report.pdf`: eight-page report with the five implementations' performance explanations, exact patch, environment and chat result. Rendered pages were visually inspected.
- `self-study-x86.patch`: exact diff against official starter commit `f24121529bbbb34582bbc78f0f7c36bd3488fc26`. No student ID was supplied; the filename is deliberately a self-study label.
- `source/kernels/starter_code/`: five complete source files from the verified commit, including retained original ARM starter branches. Only QM_x86 is implemented and validated.
- `../EML-lab5-evidence/48996840002/`: original remote logs, summaries, configuration, model checksum result and full artifact download verification. The ZIP preserves this relative directory layout so `build-report.py` can regenerate the PDF with ReportLab installed.

In a clean official starter checkout at the commit above, run `git apply --check /path/to/self-study-x86.patch`, then `git apply /path/to/self-study-x86.patch`. This was checked in a separate clean worktree; all five resulting Git blobs match the verified source byte for byte. Builds and model execution for this work were performed only in GitHub Actions.

The complete six-kernel test is `cd transformer && ./evaluate.sh`, after the official `python download_model.py --model LLaMA_7B_2_chat --QM QM_x86` download. Original dimensions, timing counts and compiler flags are preserved. The final AMD runner measured a 6.23x combined **linear kernel** speedup. The single successful chat turn is deployment evidence, not an end-to-end speedup comparison across all six implementations; that comparison remains separate work.

The kernel summary is generated before chat, so its `chat_deployment_verified: false` flag is stage-local. The separate original `chat-summary.json` records `completed_turn: true`, the generated response and the deliberate SIGTERM after the next USER prompt. Neither original downloaded summary was rewritten.

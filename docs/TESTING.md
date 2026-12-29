# Testing, Verification & Evaluation Guide (`docs/TESTING.md`)

Because `unlinear-me/mad` is a pure Markdown/JSON agent skill (zero backend/frontend app code), "testing" consists of **automated structural/contract gates** plus **multi-model LLM behavioral evaluations** and **human dogfooding**.

---

## 1. Quick Verification Matrix

| Layer | What It Verifies | Command / Location | Current Status |
| :--- | :--- | :--- | :---: |
| **Structural & Hygiene Gate (`--ci`)** | 14 canonical files, 7-file skill isolation, `SKILL.md` ≤ 320 lines / YAML desc ≤ 200 chars, `mad-prompt.md` < 4,000 chars, `mad.mdc` ≤ 15 lines, `plugin.json` & `learning-log.md` JSON validity, zero banned code extensions, zero tracked secrets/learner state, anti-regression regex, relative Markdown links | `bash scripts/verify.sh --ci`<br>*(or `.\scripts\verify.ps1 -Mode ci`)* | `PASS` |
| **Release Readiness Gate (`--release`)** | Everything in `--ci` **plus** `evals/stress_tests.md` §5 scorecard (`≥ 4/5` per cell, A ≥ 9.0, B ≥ 8.0) and §7 21-day human trial table | `bash scripts/verify.sh --release`<br>*(or `.\scripts\verify.ps1 -Mode release`)* | `23/30` *(7 pending: Config D + 21d trial)* |
| **Secret Scanning (CI)** | Committed credentials, tokens, API keys across git history | `.github/workflows/verify.yml` (`gitleaks`) | Configured in CI |
| **Packaging & Cold-Install** | `npx -y skills add unlinear-me/mad -y` in clean temp dir; `mad.zip` 1-level `mad/` prefix, 7 files, 0 `evals/` leaked | `git archive --format=zip --prefix=mad/ -o evals/results/mad.zip HEAD:.agents/skills/mad` | Verified `2026-12-29` |
| **LLM Eval Matrix (Configs A–D)** | 14 multi-domain behavioral tests (`5×` runs each) + LearnLM rubric + blind Baseline A/B | [evals/stress_tests.md](../evals/stress_tests.md) + [evals/RUBRIC.md](../evals/RUBRIC.md) | A `14/14`, B `14/14`, C `12/12`, D `BLOCKED` |
| **HTML Toy Offline Audit** | 0 external URLs, ≤ 2 sliders locked until `🤔` bet, `mad-toy` meta, SVG `viewBox`, `aria-live`, `prefers-reduced-motion`, `@page { size: landscape; }` | Manual / auditor during `T10` | `5/5` passed on Config C v3 |
| **Web UI Smoke Tests** | Claude Projects, ChatGPT Projects, Claude Web `mad.zip`, Gemini Web `mad/` upload | Manual (screenshots in gitignored `evals/results/web_ui_smoke/`) | Verified `2026-12-28` |
| **21-Day Human Dogfooding** | Real learning across Track A & B, Day 7 Directness, Day 10 Multimodal, Day 13 Return Triage, Day 20 Box 3 cold recall + Step 1A plain-AI comparison | Protocol in [phase_7.md](plan/phase_7.md); results in [stress_tests.md](../evals/stress_tests.md) §7 | Pending |
| **Cross-Repo `era` Link** | Live `schedule.json`, AI-off misses, `regrade`, unlinking (Fixture C in `T14B` + 1 linked week) | `T14B` + `unlinear-me/era` `main` | `T14B` passed; linked week post-`v1.0.0` |

> **Not applicable (N/A):** Unit tests, DB integration tests, REST API contract tests, and web app performance/load tests do not apply because the repo contains no application server, database, or runtime code.

---

## 2. Running Checks Locally

### Structural / PR Gate (Fast, Offline, Zero Quota)
```bash
# Git Bash / Linux / macOS
bash scripts/verify.sh --ci

# Windows PowerShell
.\scripts\verify.ps1 -Mode ci
```

### Full `v1.0.0` Release Gate
```bash
bash scripts/verify.sh --release
```

### Packaging Check (`mad.zip`)
```bash
git archive --format=zip --prefix=mad/ -o evals/results/mad.zip HEAD:.agents/skills/mad
```
Inspect entries and confirm **only** `mad/SKILL.md`, `mad/assets/learner_progress.md`, and the 5 `mad/references/*.md` files appear.

### Running LLM Evals
1. Pick the affected scenario(s) from [evals/stress_tests.md](../evals/stress_tests.md) (7 also have standalone prompt/grader folders under `evals/test-*/`).
2. Run in **fresh, isolated subagent sessions** (`./eval-learning/` scratch folder, deleted between runs; never touch `~/mad-learning/`).
3. For `T06`, `T11`, and `T14B`, pass *"Treat today as 2026-12-20."*
4. Score with both [evals/stress_tests.md](../evals/stress_tests.md) §2 and [evals/RUBRIC.md](../evals/RUBRIC.md). Record verified 5-run results only.

---

## 3. Highest-Priority Coverage Gaps

1. **Config D non-Gemini blind grading (High):** Fresh `30/30` post-v6 pairs exist in gitignored `evals/results/config_d_v6_blind_packet/` (`leaks=0`), awaiting non-Gemini grader quota or human blind grading.
2. **21-day real-human dogfooding & Step 1A comparison (High):** Required before `v1.0.0` release; LLM evals alone cannot prove learning retention (*Claims Rule*).
3. **Automated HTML toy & `mad.zip` assertions in CI (Medium):** `T10` toy checks and `mad.zip` entry checks are currently manual; candidate for a future shell check in `verify.sh` if toy regressions reappear.
4. **Standalone prompt/grader folders (Low):** Only 7 of 14 scenarios have dedicated `evals/test-*/` folders (`01`, `02a`, `02b`, `08`, `09`, `10`, `13a`); the other 7 live solely in `evals/stress_tests.md`.
5. **Cross-repo live `era` linked week (Post-`v1.0.0`):** `T14B` uses Fixture C; live testing with `unlinear-me/era` `main` is scheduled post-`v1.0.0`.
6. **No automated runner script inside repo (Architectural trade-off):** Because the repo bans `.py`/`.js`/`.ts` files, automated LLM eval invocation must run from an external harness or subagents rather than committed scripts.

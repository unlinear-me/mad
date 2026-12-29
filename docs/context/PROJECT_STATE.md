# Project State Snapshot (`PROJECT_STATE.md`)

> **Purpose (Context Compression):** Keep sessions lean by recording only current milestone status, verified baseline metrics, active blockers, and open risks. **Max target: ~80 lines.** Move completed history to git log, [stress_tests.md](../../evals/stress_tests.md), or PR descriptions.

- **Last Updated:** `2026-12-29`
- **Current Version / Branch:** Pre-`v1.0.0` on `main` (HEAD `b048053`)
- **Companion Repo Status:** `unlinear-me/era` PR #37 merged (`d65285f` on `main`, `SPEC-001`–`SPEC-006`)

---

## 1. Completed Milestones

- Canonical 14-file `agentskills.io` skill built and pushed to `unlinear-me/mad`.
- `era` `SPEC-003`/`005`/`006` contract verified field-for-field against `references/learning-log.md` (`minutes` `5–60` bound added).
- Cold-install (`npx -y skills add unlinear-me/mad -y`), 1-level symlink discovery, `mad.zip` (`39,273` bytes), and authenticated Web UI smoke tests (Claude, ChatGPT, Gemini) passed.
- AI-ready spec-driven repository conversion completed (Phases 1–5): `AGENTS.md`, `docs/templates/`, `docs/architecture/`, `docs/context/`, `.ai/`, `scripts/verify.{sh,ps1}`, CI & ignore hardening. *(Zero skill/business logic modified.)*

---

## 2. Current Verification Snapshot

| Check | Status | Notes |
| :--- | :---: | :--- |
| **CI / Structural Gate (`verify.sh --ci`)** | `PASS` | All structural, budget, JSON, packaging, and anti-regression checks green |
| **Config A (Frontier evals)** | `14/14` (`9.11/10`) | Post-v6 on `gemini-4-hydrogen` (bar: `≥ 9.0`) |
| **Config B (Fast/Mini evals)** | `14/14` (`8.83/10`) | Post-v6 on `gemini-3-flash-preview` (bar: `≥ 8.0`) |
| **Config C (Stateless Web UI)** | `12/12` | HTML toys `5/5` audited cleanly |
| **Config D (Baseline A/B blind)** | `BLOCKED` | `30/30` post-v6 pairs ready in gitignored `evals/results/config_d_v6_blind_packet/`; blocked on non-Gemini grader quota/auth |
| **21-day human trial (`stress_tests.md` §7)** | `PENDING` | Not yet started; required for full `--release` gate (`30/30`) |
| **`skills.sh` audit (`2026-12-28`)** | `INFO` | Gen `Pass`, Socket `Pass`, Snyk 3 benign flags (`E004`, `W011`, `W013`) |

---

## 3. Open Blockers & Risks

1. **Config D non-Gemini blind grading:** Needs either authenticated `claude` CLI, working `opencode`/gateway quota, or human blind grading. *(Note: earlier LLM judge favored single-turn essays over paced tutoring on `T08`/`T09`.)*
2. **21-day dogfooding & Step 1A plain-AI comparison:** Required before tagging `v1.0.0` (blocks final 1-in/1-out pruning pass and `--release` gate).
3. **`web-ui/mad-prompt.md` headroom:** `3,936 / 4,000` chars (LF) — only **64 chars** remaining. CRLF normalization could push it closer to the limit (mitigated by `.gitattributes` LF rule).
4. **Unstaged local change noted on `2026-12-29`:** `docs/issues/TRACKER.md` had uncommitted edits predating this conversion; preserve and let the maintainer commit intentionally.

---

## 4. Next Immediate Actions

1. Review and commit the AI-ready repo scaffolding PR (with `verify.sh --ci` green).
2. Unblock Config D blind grading (optional/non-Gemini) and kick off the 21-day dogfooding trial.
3. Run post-trial 1-in/1-out pruning via the 7-step loop (`REQ → HLD → LLD → Implement → Test → Feedback → Repeat`).
4. Run `scripts/verify.sh --release` until exit `0`, then approve `v1.0.0` tag & GitHub Release with `mad.zip`.

---

## 5. Rotation & Maintenance Rules

- Update this file at the end of each milestone, PR merge, or architectural shift.
- Keep it **under ~80 lines** — summarize completed work in 1 bullet and link out to PRs, `evals/stress_tests.md`, or `docs/issues/TRACKER.md`.
- Never copy raw eval transcripts, secrets, or personal `mad-learning/` logs into this file.

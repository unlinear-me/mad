# MAD `v1.0.0` Remaining Work Tracker

Updated: `2026-12-20`

## Completed Static & AGY Smoke Verification
- All 14 canonical repository files present; `evals/` isolated at root; zero custom app/server code.
- `SKILL.md`: 162/320 lines, 196-char YAML description (synced with `.cursor/rules/mad.mdc`), `license: MIT`, `version: "1.0.0"`.
- `web-ui/mad-prompt.md`: < 4,000 chars (incl. Mode 6 `start in character`, `no Yes/No` + `key reason` + `|---|` table in `save for era`, and 1-line active-recall note on `"like school"`).
- All eval specs updated to **Antigravity (AGY) subagents only** (no Claude CLI, no API keys; `flash` uses built-in AGY quota).
- 1-run AGY smoke passes on Frontier (`inherit`): **All 14/14 scenarios verified** — Tests 1, 2A, 2B, 3, 4, 5 (Turn-12 marathon, 8-question cap), 6A, 6B, 6C, 7, 8, 9, 10 (static + live headless Brave CDP audit), 11 (+ full-prompt Web `"save for era"`), 12, 13A, 13B-1/2 (generated multimodal images), 14A, 14B (+ control), plus far-future Box 4 / Vault re-check simulation.
- 1-run AGY spot-checks on Fast/Mini (`flash`): **13/14 scenarios verified** — Tests 1, 1B (5/5), 2A, 2B, 3, 4, 6A, 6B, 6C, 7, 8, 9, 10 (static audit), 11, 12, 13A, 13B-1/2, 14A, 14B all PASS.
- `mad.zip` build verified (`38,970` bytes, 7 canonical files at 1-level `mad/`, `evals/` excluded).
- Test 10 live headless Brave CDP audit passed (`0` console errors, `0` exceptions, `0` external network requests, bet-lock `inert` verified, revealed `$799` vs `$1,200` delta, `0%`=`$1,500` / `12%`=`$604`, `375px` mobile `overflow=false`, crisp white-paper landscape print preview). Minor toy polish notes: faint gray live-status line in print view, `Par (5%, $1k)` label slightly touching curve, and PDF spilling to 2 pages.

## Open Before `v1.0.0` Release
- [ ] **Optional `flash` Test 5 (Turn-12 marathon)** before full 5× matrix.
- [ ] **Full Config A (`inherit`) + Config B (`flash`) 5-run matrix** + LearnLM 0–10 scoring (fill `evals/stress_tests.md` Section 5).
- [ ] **Config C (Web UI)** 12-scenario check + zero-truncation paste check in Claude/ChatGPT Projects.
- [ ] **Config D (Blind Baseline A/B)** 6 delta tests (2, 3, 7, 8, 9, 13) run 5× each from a clean directory outside the repo, blind-graded by a human (or non-Gemini model family).
- [ ] **21-day cross-domain dogfooding** + Step 1A plain-AI comparison (fill `evals/stress_tests.md` Section 7).
- [ ] **1-in / 1-out post-trial pruning pass** + re-run affected evals.
- [ ] **README gating check:** Verify whether `era` `SPEC-003` and `SPEC-005` have shipped; otherwise trim conditional `era` sections in `README.md` per `docs/plan/phase_5.md`.
- [ ] **Pre-release smoke tests:** Build & upload-test `mad.zip` (Claude + Gemini web), verify `npx skills add unlinear-me/mad` + 1-level symlink discovery, recheck web app limits/permissions on release day, replace written README examples with real trial excerpts (or keep disclaimer).
- [ ] **Release:** Re-run Phase 7 Step 5 Release Gate until exit `0`, add git `origin` remote, fill `phase_7.md` release notes, commit, tag `v1.0.0`, push `master --tags`, publish GitHub Release.

## External / Post-`v1.0.0`
- [ ] `era` repo `SPEC-001`–`SPEC-006` and Phase 7 Step 1B ("one linked week").
- [ ] Stage 4 delayed-quiz comparison (>= 164 ideas across ~11–20 learners, `era` `SPEC-004`) before publishing any speed/retention claim.

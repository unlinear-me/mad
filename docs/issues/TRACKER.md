# MAD `v1.0.0` Remaining Work Tracker

Updated: `2026-12-20`

## Completed Static, Browser & AGY Smoke Verification
- All 14 canonical repository files present; `evals/` isolated at root; zero custom app/server code.
- `SKILL.md`: 162/320 lines, 196-char YAML description (synced with `.cursor/rules/mad.mdc`), `license: MIT`, `version: "1.0.0"`.
- `web-ui/mad-prompt.md`: 3,952 / 4,000 chars (incl. Mode 6 `start in character`, `no Yes/No` + `key reason` + `|---|` table in `save for era`, and 1-line active-recall note on `"like school"`).
- All eval specs updated to **Antigravity (AGY) subagents only** (no Claude CLI, no API keys; `flash` uses built-in AGY quota).
- **Config A — Frontier (`inherit`), 1-run AGY sweep: `14/14` scenarios PASS** — Tests 1, 2A, 2B, 3, 4, 5 (Turn-12 marathon, 8-question cap), 6A, 6B, 6C, 7, 8, 9, 10 (static + live headless Brave CDP audit), 11 (+ full-prompt Web `"save for era"`), 12, 13A, 13B-1/2 (generated multimodal images), 14A, 14B (+ control), plus far-future Box 4 / Vault re-check simulation.
- **Config B — Fast/Mini (`flash`), 1-run AGY sweep: `14/14` scenarios PASS** — Tests 1, 1B (5/5 positive triggers), 2A, 2B, 3, 4, 5 (Turn-12 marathon, 8-question cap), 6A, 6B, 6C, 7, 8, 9, 10 (static audit), 11, 12, 13A, 13B-1/2, 14A, 14B.
- **Config C — Stateless Web UI (`web-ui/mad-prompt.md`, verbatim 3,952 chars), 1-run AGY sweep: `11/12` full PASS + `1/12` minor nit** — Tests 1, 2A, 2B, 3, 4, 7, 8, 9, 11 (`"save for era"`), 12, 13A, 14A PASS; Test 10 passed offline/controls/`🤔`/`@media print`/a11y (omitted `<meta name="mad-toy">` and `prefers-reduced-motion` because the condensed `<4k` prompt doesn't name them).
- `mad.zip` build verified (`38,970` bytes, 7 canonical files at 1-level `mad/`, `evals/` excluded).
- **Test 10 live headless Brave CDP audit PASS** (`0` console errors, `0` exceptions, `0` external network requests, bet-lock `inert` verified, revealed `$799` vs `$1,200` delta, `0%`=`$1,500` / `12%`=`$604`, `375px` mobile `overflow=false`, crisp white-paper landscape print preview). Fixed `@media print` in `references/visuals.md` so landscape PDF prints to **`exact pages=1`** (re-verified in headless Brave).
- **README gating check (`d:\unlinear-me\era`):** Verified `SPEC-001`–`SPEC-006` are all **`APPROVED` (not yet shipped)**. Per `docs/plan/phase_5.md`, decide whether to trim conditional `era` sections in `README.md` until `SPEC-003`/`SPEC-005` ship.
- **GitHub repo check:** `unlinear-me/mad` does not exist on GitHub yet (`gh repo view unlinear-me/mad` returned not found).

## Open Before `v1.0.0` Release (Requires Human Time / Decisions / External Accounts)
- [ ] **README gating decision:** Confirm whether to trim conditional `era` sections (`Recall With the AI Off`, Path C `era` steps, `Import from MAD` / `Copy for MAD`) from `README.md` until `era` `SPEC-003` and `SPEC-005` ship.
- [ ] **Full 5-run release matrix** + LearnLM 0–10 scoring (fill `evals/stress_tests.md` Section 5; currently 1-run verified).
- [ ] **Config D (Blind Baseline A/B):** 6 delta tests (2, 3, 7, 8, 9, 13) run 5× each from a clean directory outside the repo, blind-graded by a **human** (or non-Gemini model family).
- [ ] **21-day cross-domain dogfooding** + Step 1A plain-AI comparison (fill `evals/stress_tests.md` Section 7).
- [ ] **1-in / 1-out post-trial pruning pass** + re-run affected evals.
- [ ] **External web/install smoke tests:** Paste truncation check in Claude/ChatGPT Projects, upload-test `mad.zip` in Claude & Gemini web, recheck app limits/permissions on release day, replace written `README.md` examples with real trial excerpts (or keep disclaimer).
- [ ] **GitHub & Release:** Create `unlinear-me/mad` repo, add `origin` remote, run `npx skills add unlinear-me/mad` cold-install smoke test, re-run Phase 7 Step 5 Release Gate until exit `0`, fill `phase_7.md` release notes, commit, tag `v1.0.0`, push `master --tags`, publish GitHub Release with `mad.zip`.

## External / Post-`v1.0.0`
- [ ] Implement & ship `era` repo `SPEC-001`–`SPEC-006` and run Phase 7 Step 1B ("one linked week").
- [ ] Stage 4 delayed-quiz comparison (>= 164 ideas across ~11–20 learners, `era` `SPEC-004`) before publishing any speed/retention claim.

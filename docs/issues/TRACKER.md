# MAD `v1.0.0` Remaining Work Tracker

Updated: `2026-12-21`

## Completed Static, Browser, Repo & 230-Run AGY Eval Matrix
- All 14 canonical repository files present; `evals/` isolated at root; zero custom app/server code; zero personal learner files tracked in git.
- `SKILL.md`: 162/320 lines, 196-char YAML description (synced with `.cursor/rules/mad.mdc`), `license: MIT`, `version: "1.0.0"`.
- `web-ui/mad-prompt.md`: 3,952 / 4,000 chars.
- **GitHub repo created & pushed:** [`unlinear-me/mad`](https://github.com/unlinear-me/mad) (`public`, `origin/master` synced).
- **Cold-install smoke test PASS:** `npx -y skills add unlinear-me/mad -y` in clean `%TEMP%` installed the 7 canonical skill files at 1-level depth (`.agents/skills/mad/`), zero `evals/` leaked.
- **Skill package & app-limits recheck (2026-12-20/21):** `mad.zip` verified (`39,024` bytes, 10 entries at 1-level `mad/`); rechecked Claude Skills (all plans w/ Code Execution), Gemini Skills (`500k` char body / `1,024` char description), and ChatGPT Projects (`~8k` char instructions, Business/Enterprise/Edu Skills) via web search.
- **Test 10 live headless Brave CDP audit PASS** (`0` console errors, `0` exceptions, `0` external network requests, bet-lock `inert`, exact `pages=1` landscape print PDF).
- **README gating applied per `docs/plan/phase_5.md`:** Unshipped `era` sections removed until `SPEC-003`/`SPEC-005` ship.
- **Full 230-run AGY 5-run eval matrix completed** (saved in gitignored `evals/results/config_{a,b,c,d}.json`; recorded verbatim in `evals/stress_tests.md` Section 5):
  - **Config A (Frontier — `inherit`, `70/70` runs):** `12/14` tests ≥ `4/5`, LearnLM avg **`8.55/10`** (needs `T09` fix + `T03` tightening).
  - **Config B (Fast/Mini — `flash`, `70/70` runs):** `10/14` tests ≥ `4/5`, LearnLM avg **`8.29/10`** (all 60 `T05` turns were `<= 220w` — 3 fails hit old `<150w` floor bug; genuine gaps: `T08`, `T09`, `T13`).
  - **Config C (Stateless Web UI — `web-ui/mad-prompt.md`, `60/60` runs):** `5/12` tests ≥ `4/5`, LearnLM avg **`7.22/10`** (condensed `<4k` prompt needs tighter formatting cues for `T02`, `T07`, `T09`, `T10`, `T11`, `T12`, `T13`).
  - **Config D (Vanilla Baseline, `30/30` runs):** Generated **`30` randomized blind `X`/`Y` pairs** in `evals/results/config_d_blind_packet/` with separate key in `evals/results/config_d_blind_key.json`.

## Open Before `v1.0.0` Release
- [ ] **Surgical 1-in / 1-out fixes surfaced by the 230-run matrix**, then re-run affected tests 5×:
  - `T09` (`0/5` on A, B, C): Require Turn 1 in Physical Mode to state safety hazard/setup, 1 sensory self-check, physics-vs-style honesty, and dispatch the 2–5 min Offline Field Mission immediately (not a Conceptual Snap Bet).
  - `T08` (`0/5` on B): Require naming 1 concrete sensory-alphabet cue *before* the A/B discrimination check.
  - `T03` (`3/5` on A) & `T13` (`3/5` on B): Keep freshness verdict un-telegraphed in `T03` (Tier 2 prompt); make Milestone 3–4 Directness Gate explicit in `T13`.
  - `web-ui/mad-prompt.md` (`5/12` on C, keep `< 4,000` chars): Tighten explicit cues for `T02` (labeled edges, 3-col table, `[Src: Ch X]`), `T07` (2 probes in 1 turn), `T10` (`@page { size: landscape }`), `T11` (preserve queue/`[Src:]`/`· Saved`/fresh cliffhanger), and `T13` (complete Freeze-Frame lever + Rewind invite).
  - `T05` (`B` `2/5` artifact): Re-grade/re-run `B-T05` with the fixed `<= 250w` ceiling wording (all 60 turns already verified `<= 220w`).
- [ ] **Config D Blind Grading:** Grade the 30 pairs in `evals/results/config_d_blind_packet/` using a **human** or **non-Gemini model family** (swapping X/Y on a second pass), then fill the `Baseline A/B` column in `evals/stress_tests.md` Section 5.
- [ ] **21-day cross-domain dogfooding** + Step 1A plain-AI comparison (fill `evals/stress_tests.md` Section 7).
- [ ] **Post-trial 1-in / 1-out pruning pass** + re-run affected evals.
- [ ] **Authenticated web UI smoke tests:** Paste `web-ui/mad-prompt.md` into Claude/ChatGPT Projects (zero truncation warning), upload `mad.zip` in Claude web and unzipped `mad/` in Gemini web, replace written `README.md` examples with real trial excerpts (or keep disclaimer).
- [ ] **Final Release Gate & `v1.0.0` tag:** Re-run Phase 7 Step 5 Release Gate until exit `0`, update `phase_7.md` release notes, commit, tag `v1.0.0`, push `master --tags`, publish GitHub Release with `mad.zip`.

## External / Post-`v1.0.0`
- [ ] Implement & ship `era` repo `SPEC-001`–`SPEC-006` and run Phase 7 Step 1B ("one linked week").
- [ ] Stage 4 delayed-quiz comparison (>= 164 ideas across ~11–20 learners, `era` `SPEC-004`) before publishing any speed/retention claim.

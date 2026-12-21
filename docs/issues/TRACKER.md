# MAD `v1.0.0` Remaining Work Tracker

Updated: `2026-12-21`

## Completed Static, Browser, Repo & 230-Run AGY Eval Matrix
- All 14 canonical repository files present; `evals/` isolated at root; zero custom app/server code; zero personal learner files tracked in git.
- `SKILL.md`: 162/320 lines, 196-char YAML description (synced with `.cursor/rules/mad.mdc`), `license: MIT`, `version: "1.0.0"`.
- `web-ui/mad-prompt.md`: 3,935 / 4,000 chars (tightened for `T02`, `T07`, `T09`, `T10` landscape print, `T11`, `T12`, `T13`).
- **Surgical 1-in / 1-out fixes applied (`2026-12-21`):**
  - `SKILL.md` (`162/320` lines): Mode 3 names 1 concrete cue first (`T08`); Mode 4 dispatches Turn-1 safe mission + sensory self-check + law-vs-style note (`T09`, zero Snap Bet contradiction in Phase 2); Mode 6 notes explicit M3–4 Directness Gate (`T13`); Anti-Sycophancy + Example A use 1 single-part open how/why probe without `"Spot on!"` or leaking verdict (`T03`).
  - `references/apply.md`: Matched Mode 3/4/6 guidance.
  - `web-ui/mad-prompt.md` (`3,935/4,000` chars): Tightened Rule 1, Mode 3/4/6, `T02` (labeled edges, 3-col table, `[Src: Ch X]`), `T07` (2-in-1 turn), `T10` (`@page{size:landscape}`), `T11` (preserve queue/`[Src:]`/`· Saved`/fresh cliffhanger), and `T12` (counter-example conflict).
- **Gemini API Re-Test (`2026-12-21`, zero AGY/Cloud quota; saved in gitignored `evals/results/api_*.json`):**
  - `B-T05` re-grade (`<= 250w` ceiling): `2/5` → **`5/5` (`10.0/10`)**.
  - **`gemini-3-flash-preview` (3rd key, v3 patch, 20-RPD cap):** `FULL T09`: `0/5` → **`5/5` manual audit** (`2/5` auto; lite grader mis-flagged required 4-step roadmap); `FULL T08`: `0/5` → **`4/4` non-empty manual audit** (`3/5` auto; `r1` empty API reply); `FULL T03`: `0/3` → **`3/5` (`8.0/10`)** (`r2/r3/r5` `10/10`). Hit daily HTTP `429` right at `T13 r1`.
  - **`gemini-3.6-flash` (2nd key, v2 patch):** `FULL T09` `0/5` → **`2/3` (`9.0/10`)**; `FULL T08` `0/5` → **`2/3` (`9.0/10`) auto / `3/3` manual audit** (`r3` lite-grader falsely flagged the 4-step 80/20 roadmap); `FULL T03` stayed `0/3` (`"Spot on"` + bare A/B or compound Q) before hitting HTTP `429` ahead of `T13` / `WEB`.
  - **Lite endpoints (`3.5/3.1-flash-lite`):** `FULL T13`: `3/5` → **`5/5` (`9.4/10`)**; `WEB T09`: `0/5` → **`3/3` (`10.0/10`)**; `WEB T11`: `0/5` → **`2/3` (`9.3/10`)**; `WEB T12`: `0/5` → **`2/3` (`9.0/10`)**; `WEB T07`: `0/5` → `1/3` (`6.3/10`); `WEB T02`: `0/5` → `0/3` (`6.0/10`); `WEB T10`: `0/3` (lite truncated HTML).
  - Pro returned HTTP `429` on both keys; `gemini-3.5/3.7/3.8-flash` returned `503`/timeout. Full details in `evals/stress_tests.md` Section 5.
- **Local non-Gemini tool check (`2026-12-21`):** `claude` CLI (`2.1.341`) is installed and authenticated, but hit its weekly limit (`resets Dec 25, 8:30am Asia/Kolkata`); `codex`/`ollama`/`llm`/`opencode` absent; no non-Gemini API env vars set.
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
- [ ] **Frontier/Flash `5×` confirmation re-run** on the patched tests (`T03`, `T08`, `T09`, `T13`, plus `Config C` `T02`, `T07`, `T09–T13`) once Pro/Flash quota is available, and update Section 5 main table.
- [ ] **Config D Blind Grading:** Grade the 30 pairs in `evals/results/config_d_blind_packet/` using a **human** or **non-Gemini model family** (e.g., local `claude` CLI after **Dec 25, 8:30am IST** weekly reset), swapping X/Y on a second pass, then fill the `Baseline A/B` column in `evals/stress_tests.md` Section 5.
- [ ] **21-day cross-domain dogfooding** + Step 1A plain-AI comparison (fill `evals/stress_tests.md` Section 7).
- [ ] **Post-trial 1-in / 1-out pruning pass** + re-run affected evals.
- [ ] **Authenticated web UI smoke tests:** Paste `web-ui/mad-prompt.md` into Claude/ChatGPT Projects (zero truncation warning), upload `mad.zip` in Claude web and unzipped `mad/` in Gemini web, replace written `README.md` examples with real trial excerpts (or keep disclaimer).
- [ ] **Final Release Gate & `v1.0.0` tag:** Re-run Phase 7 Step 5 Release Gate until exit `0`, update `phase_7.md` release notes, commit, tag `v1.0.0`, push `master --tags`, publish GitHub Release with `mad.zip`.

## External / Post-`v1.0.0`
- [ ] Implement & ship `era` repo `SPEC-001`–`SPEC-006` and run Phase 7 Step 1B ("one linked week").
- [ ] Stage 4 delayed-quiz comparison (>= 164 ideas across ~11–20 learners, `era` `SPEC-004`) before publishing any speed/retention claim.

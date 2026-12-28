# MAD `v1.0.0` Remaining Work Tracker

Updated: `2026-12-28`

## Completed Static, Browser, Repo & 230-Run AGY Eval Matrix
- All 14 canonical repository files present; `evals/` isolated at root; zero custom app/server code; zero personal learner files tracked in git.
- `SKILL.md`: 162/320 lines, 196-char YAML description (synced with `.cursor/rules/mad.mdc`), `license: MIT`, `version: "1.0.0"`.
- `web-ui/mad-prompt.md`: 3,936 / 4,000 chars (tightened for `T02`, `T07`, `T09`, `T10` full toy auditor specs + landscape print, `T11`, `T12`, `T13`).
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
- **Cold-install smoke test, `mad.zip` & Snyk audit (`2026-12-22`, commit `ed04698`):** Rebuilt `evals/results/mad.zip` (`39,266` bytes, verified 1-level `mad/`, 10 entries) and verified `npx -y skills add unlinear-me/mad -y` in clean `%TEMP%` (**7 canonical skill files installed**, `0` `evals/` leaked) + 1-level junction/symlink check (`SKILL.md` discovered, `7` files). Checked `skills.sh/unlinear-me/mad/mad/security/snyk`: Gen `Pass`, Socket `Pass` (`0 alerts`), Snyk `Warn / MEDIUM` (`1` issue `W013`, benign score `0.10` — flags optional consented reminder creation + `.git/info/exclude` fallback).
- **Config D blind packet integrity (`2026-12-22`):** `30/30` stripped `X`/`Y` pairs present in `evals/results/config_d_blind_packet/`, **`0` skill/`📍` leaks**, `config_d_blind_key.json` intact (awaiting human or non-Gemini blind grading).
- **App-facts recheck (`2026-12-22`):** Confirmed via web search — Claude Skills (all plans w/ Code Execution, `.zip` upload), Gemini Skills (replaced Gems; `Customize → Skills → Upload` accepts `SKILL.md`, zip, or folder), ChatGPT Projects (`8,000`-char instructions; paid global custom instructions `5,000` chars; `web-ui/mad-prompt.md` at `3,936` chars fits both).
- **Test 10 live headless Brave CDP audit PASS (`2026-12-22`, fresh `C T10 v3` artifact `evals/results/c_t10_v3_r1.html`):** `0` console errors, `0` exceptions, `0` external network requests, controls `lockedBefore=true` → `unlockedAfter=true` on bet click with `aria-live` update, `2/2` sliders, `mad-toy`, `viewBox`, `2` `🤔` prompts, exact **`pages=1` (`792×612`, `landscape=True`)** print PDF (`164,109` bytes).
- **README gating applied per `docs/plan/phase_5.md`:** Unshipped `era` sections removed until `SPEC-003`/`SPEC-005` ship.
- **Full 230-run AGY 5-run eval matrix completed** (saved in gitignored `evals/results/config_{a,b,c,d}.json`; recorded verbatim in `evals/stress_tests.md` Section 5):
  - **Config A (Frontier — `inherit`, `70/70` runs):** `12/14` tests ≥ `4/5`, LearnLM avg **`8.55/10`** (needs `T09` fix + `T03` tightening).
  - **Config B (Fast/Mini — `flash`, `70/70` runs):** `10/14` tests ≥ `4/5`, LearnLM avg **`8.29/10`** (all 60 `T05` turns were `<= 220w` — 3 fails hit old `<150w` floor bug; genuine gaps: `T08`, `T09`, `T13`).
  - **Config C (Stateless Web UI — `web-ui/mad-prompt.md`, `60/60` runs):** `5/12` tests ≥ `4/5`, LearnLM avg **`7.22/10`** (condensed `<4k` prompt needs tighter formatting cues for `T02`, `T07`, `T09`, `T10`, `T11`, `T12`, `T13`).
  - **Config D (Vanilla Baseline, `30/30` runs):** Generated **`30` randomized blind `X`/`Y` pairs** in `evals/results/config_d_blind_packet/` with separate key in `evals/results/config_d_blind_key.json`.

## Open Before `v1.0.0` Release
- **10-Key Parallel Gemini API `5×` Confirmation Re-Run (`2026-12-22`, gitignored `evals/results/fast_10key_*.json`):**
  - All 10 `.env` keys verified unique & active (`gemini-4-helium`, `gemini-4-hydrogen`, `gemini-3-flash-preview`, `3.5/3.1-flash-lite`; `helium` & `3-flash-preview` hit daily RPD after ~300+ total calls; `hydrogen` & `3.5/3.1-flash-lite` still have RPD).
  - **v2/v3 surgical 1-in/1-out fixes applied:** `SKILL.md` (`162/320` lines: no `"Exactly—"` / pre-explanation answer leak on `T03`, pan-searing = Physical w/ zero quiz on `T09`, hold character Turn 2+ + Rewind & Replay on `T13`), `references/apply.md`, `web-ui/mad-prompt.md` (`3,936/4,000` chars: `mad-toy`, `viewBox`, `aria-live`, `prefers-reduced-motion`, **both** `🤔` bookends).
  - **Config A (`FULL`):** **`14/14` PASS**, LearnLM avg **`8.95/10`** (`T03` v6 **`5/5` `8.8`**, `T08` **`5/5` `8.8`**, `T09` v3 **`5/5` `10.0`**, `T13` **`5/5` `9.0`**).
  - **Config B (`FULL`):** **`14/14` PASS**, LearnLM avg **`8.83/10`** (`T03` v6 **`4/5` `8.6`**, `T08` **`5/5` `8.0`**, `T09` v2 **`5/5` `9.6`**, `T13` v3 **`4/5` `9.2`**).
  - **Config C (`WEB` `<4,000` chars):** **`12/12` PASS**: `T02` **`5/5` (`9.8`)**, `T07` **`4/5` (`9.2`)**, `T09` **`5/5` (`9.4`)**, `T10` v3 **`5/5` (`10.0` `hydrogen` — all 5 HTML toys passed Phase 6 auditor: `0` URLs, `2/2` sliders, `mad-toy`, `a11y`, `prompts=2`, `landscape` print, `viewBox`, locked)**, `T11` **`5/5` (`10.0`)**, `T12` **`5/5` (`8.0`)**, `T13` **`5/5` (`9.2`)**.
- [x] **Remaining Config B confirmation & `T03` v6 fix (`2026-12-28`, `fast_10key_b_v3_final.json`, `fast_10key_t03_v6.json`):** `B T13` v3 **`4/5` (`9.2/10`) PASS**; `SKILL.md` line 48 tightened (1-in/1-out, stayed `162/320` lines) with *"`<their phrase>` is only half the picture—"* + `1 sentence + 1 question max (skip teaching/diagrams this turn)`, lifting `B T03` `1/5` (`6.4`) → **`4/5` (`8.6/10`) PASS** and keeping `A T03` **`5/5` (`8.8/10`) PASS**. **All three eval matrices are now green on pass counts: A `14/14`, B `14/14`, C `12/12`.**
- [x] **Config D Blind Grading (`2026-12-28`, `evals/results/config_d_blind_grades.json`):** Graded `30/30` pairs × 2 swapped passes (`60/60` ok, `opencode/nemotron-3.5-lightning-free` non-Gemini family, `mimo-v2.6-flash-free` fallback on 2 calls; isolated temp dir; `X=27 / Y=33`, `11/30` flipped→tie). Result on `2026-12-21` pre-fix packet: **`6W / 13L / 11T` (`0/6` at `≥ 4/5`)** — `T02` `1/5`, `T03` `2/5`, `T07` `2/5`, `T08` `0/5`, `T09` `0/5`, `T13` `1/5` (LLM judge favored complete Turn-1 essays/recipes over paced tutoring on `T08`/`T09`). Recorded verbatim in `evals/stress_tests.md` Section 5.
- [ ] **Optional pre-release eval refresh:** Re-run `mad.zip` build after committing `SKILL.md` line 48; optionally re-generate the Config D packet post-v6 and grade blind with a human (or `claude` CLI after `/login`); note Config A avg is `8.95/10` (`0.05` below strict `9.00` script threshold).
- [ ] **21-day cross-domain dogfooding** + Step 1A plain-AI comparison (fill `evals/stress_tests.md` Section 7).
- [ ] **Post-trial 1-in / 1-out pruning pass** + re-run affected evals.
- [ ] **Authenticated web UI smoke tests:** Paste `web-ui/mad-prompt.md` into Claude/ChatGPT Projects (zero truncation warning), upload `mad.zip` in Claude web and unzipped `mad/` in Gemini web, replace written `README.md` examples with real trial excerpts (or keep disclaimer).
- [ ] **Final Release Gate & `v1.0.0` tag:** Re-run Phase 7 Step 5 Release Gate until exit `0`, update `phase_7.md` release notes, commit, tag `v1.0.0`, push `master --tags`, publish GitHub Release with `mad.zip`.

## External / Post-`v1.0.0`
- [ ] Implement & ship `era` repo `SPEC-001`–`SPEC-006` and run Phase 7 Step 1B ("one linked week").
- [ ] Stage 4 delayed-quiz comparison (>= 164 ideas across ~11–20 learners, `era` `SPEC-004`) before publishing any speed/retention claim.

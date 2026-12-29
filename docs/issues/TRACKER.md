# MAD `v1.0.0` Open Tracker

Updated: `2026-12-29` · Completed eval details live in [`evals/stress_tests.md`](../../evals/stress_tests.md) and git history.

## Release Status
- Phase 7 Step 5 Release Gate: **23/30 PASS** (all structural, packaging, JSON, hygiene, anti-regression, A `14/14 · 9.11/10`, B `14/14 · 8.83/10`, C `12/12` checks pass).
- Failing gates (**7/30**): Config D uplift (`T02`, `T03`, `T07`, `T08`, `T09`, `T13`) and the 21-day human trial table (`evals/stress_tests.md` Section 7).
- `skills.sh` audit (`2026-12-28`): Gen `Pass`, Socket `Pass`, Snyk `CRITICAL` (3 benign flags: `E004` `0.30` saving answer keys ahead of time; `W011` `0.10` reading learner-selected materials; `W013` `0.10` `.git/info/exclude` + consented reminders — no action needed).

## Open Before `v1.0.0`
- [ ] **Post-v6 Config D blind grading (optional/non-Gemini):** `30/30` pairs ready in `evals/results/config_d_v6_blind_packet/` (`leaks=0`, key separate). Blocked: `claude` CLI logged out, `opencode` free quota exhausted/hanging, `open-gateway` (`127.0.0.1:8000`) down, no non-Gemini API keys.
- [ ] **21-day cross-domain dogfooding** + Step 1A plain-AI comparison (fill `evals/stress_tests.md` Section 7).
- [ ] **Post-trial 1-in / 1-out pruning pass** + re-run affected evals (depends on 21-day friction log).
- [ ] **Final Release Gate & `v1.0.0` tag:** Re-run Phase 7 Step 5 until exit `0`, update `phase_7.md`, tag `v1.0.0`, push `main --tags`, and attach `evals/results/mad.zip`.

## Post-`v1.0.0` / External
- [ ] Run Phase 7 Step 1B ("one linked week") against `era` `main`.
- [ ] Stage 4 delayed-quiz comparison (`>= 164` ideas across ~11–20 learners, `era` `SPEC-004`) before publishing speed/retention claims.

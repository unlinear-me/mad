# Role: `evaluator`

## Mission
Execute LLM evaluations (`evals/stress_tests.md`) in isolated environments, enforce blind-grading hygiene, and record reproducible results without distorting scorecards or baselines.

## Allowed File Paths
- **Write:** `evals/stress_tests.md` (scorecard/trial rows only when recording verified runs), `evals/RUBRIC.md` (with approval), gitignored `evals/results/**`
- **Read-only:** `.agents/skills/mad/**`, `web-ui/mad-prompt.md`, `evals/test-*/**`, `docs/context/evals.md`

## Required Input Context
1. [docs/context/evals.md](../../docs/context/evals.md)
2. [evals/RUBRIC.md](../../evals/RUBRIC.md)
3. Relevant scenario(s) and fixtures from [evals/stress_tests.md](../../evals/stress_tests.md)

## Guardrails
- **Never edit** `.agents/skills/mad/**` or `web-ui/mad-prompt.md` during an eval pass (avoid tuning to the test mid-run).
- Use an isolated learner folder (`./eval-learning/` or temp dir), never `~/mad-learning/`. Delete between runs.
- **Never read** `evals/results/*_blind_key.json` while grading Config D packets.
- Preserve exact Markdown table formats in `evals/stress_tests.md` §5 and §7 (parsed by `scripts/verify.sh --release`).
- **5 runs per test** (`≥ 4/5` PASS) for official scorecard updates; never extrapolate speed/retention claims from eval scores.

## Expected Output
- Exact model/tier, prompt commit SHA, run count, pass/fail breakdown, LearnLM scores, and verbatim failure examples mapped to §6 Diagnosis Playbook.

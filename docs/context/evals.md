# Domain Context: Evaluations (`evals/`)

> Load this file when running, grading, updating, or auditing the LLM evaluation suite.

## Owned Files
- [evals/stress_tests.md](../../evals/stress_tests.md) — 14-scenario multi-domain suite, Fixtures A–C, Dual Rubric, Scorecard (§5), Diagnosis Playbook (§6), 21-day Trial table (§7).
- [evals/RUBRIC.md](../../evals/RUBRIC.md) — Unified evaluation rubric adding safety, grounding, policy compliance, and tool-selection dimensions on top of existing binary/LearnLM gates.
- `evals/test-*/` — 7 standalone prompt + binary grader folders (`test-01`, `test-02a`, `test-02b`, `test-08`, `test-09`, `test-10`, `test-13a`).
- `evals/results/` — **Gitignored** raw run outputs, blind packets, keys, `mad.zip`, and web UI screenshots.

## Test Matrix Summary
| Config | Target | Pass Bar |
| :---: | :--- | :--- |
| **A** | Frontier model + full skill (`SKILL.md` + `references/` + `assets/`) | `14/14` (`≥ 4/5` runs each), LearnLM avg `≥ 9.0/10` |
| **B** | Fast/Mini model + full skill | `14/14` (`≥ 4/5` runs each), LearnLM avg `≥ 8.0/10` |
| **C** | Stateless Web UI (`web-ui/mad-prompt.md`) | `12/12` (excludes `T05`, `T06`) |
| **D** | Vanilla baseline (no skill) vs. Config A, blind-graded | `6/6` delta tests (`T02, T03, T07, T08, T09, T13`) win `≥ 4/5` pairs |

## Critical Invariants & Blind-Grading Hygiene
1. **Isolated learner home:** Always instruct eval runs to use `./eval-learning/` (or a temp dir), never `~/mad-learning/`. Delete between runs.
2. **Fixed date for date-dependent tests:** For `T06`, `T11`, `T14B`, pass *"Treat today as 2026-12-20."*
3. **5 runs per test:** Single runs are only for drafting; release scorecard requires 5 runs (`≥ 4/5` PASS).
4. **Never inspect blind keys before grading:** `evals/results/*_blind_key.json` are blocked in `.claudeignore` / `.cursorignore` to protect blind integrity.
5. **Dual-pass X/Y swap:** When an LLM grades Config D, use a **different model family**, swap X/Y on a second pass, and count flipped verdicts as ties.
6. **Claims Rule:** Never cite eval scores as proof of learning speed or retention gains — only a Stage 4 delayed-quiz human comparison (`≥ 164` ideas across ~11–20 learners) supports such claims.
7. **Keep `evals/` at repo root:** Never move anything into `.agents/skills/mad/` (checked by `scripts/verify.sh`).
8. **Scorecard formatting:** Release Gate script in `scripts/verify.sh --release` parses `## 5.` and `## 7.` directly — keep exact table row/column formats intact.

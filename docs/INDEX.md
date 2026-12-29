# Repository Knowledge Index (`docs/INDEX.md`)

> Single structured map for humans and AI agents. Load **only** the files relevant to your current task — do not bulk-load `docs/plan/`.

---

## 1. Entry Points & Live State

| Document | Purpose | When to Load |
| :--- | :--- | :--- |
| [AGENTS.md](../AGENTS.md) | Canonical repo rules, commands, ceilings, 7-step loop | Every repo-maintenance session |
| [CLAUDE.md](../CLAUDE.md) | Thin Claude Code pointer to `AGENTS.md` | Automatic in Claude Code |
| [PROJECT_STATE.md](context/PROJECT_STATE.md) | Compressed milestone status, blockers, open risks | Session start / handoff |
| [TRACKER.md](issues/TRACKER.md) | Active open checklist for `v1.0.0` release | Checking open tasks / release blockers |
| [README.md](../README.md) | Public user-facing overview, install paths, scope | Docs / adapter sync |

---

## 2. Spec-Driven Templates (Phase 1)

| Template | Purpose | Mandatory Gate |
| :--- | :--- | :--- |
| [requirements.md](templates/requirements.md) | Functional/NFR requirements, ceilings, security, privacy | **Human Validation sign-off** before HLD/code |
| [hld.md](templates/hld.md) | Architecture, boundaries, trade-offs, ADRs | Approval before LLD |
| [lld.md](templates/lld.md) | Exact 1-in/1-out diffs, schemas, edge cases, test plan | Approval before implementation |

---

## 3. Baseline Architecture & Contracts

| Document | Covers |
| :--- | :--- |
| [HLD.md](architecture/HLD.md) | As-built system architecture, boundaries, tiers, bottlenecks |
| [schemas-and-contracts.md](architecture/schemas-and-contracts.md) | `SKILL.md` YAML, `learner_progress.md` FIRe table, `log/<slug>.jsonl`, `era` link, `MAD v1`, Anki `.txt`, HTML toy contract, `plugin.json`, `mad.mdc` |

---

## 4. Scoped Domain Contexts (Context Selection)

Load **one** domain file matching the subsystem you are touching:

| Context Doc | Subsystem Scope |
| :--- | :--- |
| [skill-engine.md](context/skill-engine.md) | `SKILL.md`, `apply.md`, `filter.md`, `visuals.md` |
| [memory-and-log.md](context/memory-and-log.md) | `assets/learner_progress.md`, `recall-anki.md`, `learning-log.md`, `era` integration |
| [packaging-and-adapters.md](context/packaging-and-adapters.md) | `web-ui/mad-prompt.md`, `.claude-plugin/plugin.json`, `.cursor/rules/mad.mdc`, `mad.zip`, `README.md` |
| [evals.md](context/evals.md) | `evals/stress_tests.md`, `evals/test-*/`, `evals/RUBRIC.md`, blind-grading protocol |

---

## 5. Agent Harness, Roles, Git & Security

| Document | Purpose |
| :--- | :--- |
| [HARNESS.md](../.ai/HARNESS.md) | Allowed tools/commands, edit→verify→fix loop, retry & escalation policy |
| [GIT_WORKFLOW.md](../.ai/GIT_WORKFLOW.md) | Branch naming, context handoff, PR & merge discipline |
| [SECURITY.md](../.ai/SECURITY.md) | Isolation boundaries, prompt-injection defense, human approval gates, Snyk findings |
| [PULL_REQUEST_TEMPLATE.md](../.github/PULL_REQUEST_TEMPLATE.md) | Mandatory PR checklist linking Req/HLD/LLD & verification output |
| [.ai/roles/](../.ai/roles/) | `planner`, `skill-author`, `adapter-maintainer`, `contract-reviewer`, `evaluator`, `security-reviewer` |

---

## 6. Verification, Testing & Evaluations

| Asset | Purpose |
| :--- | :--- |
| [TESTING.md](TESTING.md) | Verification matrix, local test commands, eval workflow, coverage gaps |
| [scripts/verify.sh](../scripts/verify.sh) | Unified bash verification gate (`--ci` \| `--release`) |
| [scripts/verify.ps1](../scripts/verify.ps1) | Windows PowerShell verification gate (`-Mode ci` \| `-Mode release`) |
| [verify.yml](../.github/workflows/verify.yml) | GitHub Actions CI: structural `--ci` gate + `gitleaks` secret scan |
| [RUBRIC.md](../evals/RUBRIC.md) | Unified eval rubric (existing binary/LearnLM + safety/grounding/policy criteria) |
| [stress_tests.md](../evals/stress_tests.md) | 14-scenario eval suite, Fixtures A–C, scorecard, 21-day trial results |

---

## 7. Shipped Skill Files (`.agents/skills/mad/` — Read-Only Unless Role = `skill-author`)

- [SKILL.md](../.agents/skills/mad/SKILL.md) — Core engine (`162/320` lines)
- [assets/learner_progress.md](../.agents/skills/mad/assets/learner_progress.md) — Canonical state template
- [references/recall-anki.md](../.agents/skills/mad/references/recall-anki.md) — FIRe + Matuschak + Anki
- [references/learning-log.md](../.agents/skills/mad/references/learning-log.md) — JSONL log + `era` contract
- [references/visuals.md](../.agents/skills/mad/references/visuals.md) — Spatial maps + HTML toys
- [references/filter.md](../.agents/skills/mad/references/filter.md) — 80/20 triage + Diagnostic Placement
- [references/apply.md](../.agents/skills/mad/references/apply.md) — 6-mode transfer + Directness Gate

---

## 8. Historical Build Plan Archive (`docs/plan/` — Read On Demand Only)

Original planning specs (~230 KB total; **do not bulk-load**). Consult specific files only for historical rationale or research citations:

- [overview.md](plan/overview.md) — 7 pillars, evidence notes table, 10 hard rules, rejected anti-patterns
- [phase_0.md](plan/phase_0.md) — Initial skeleton & FIRe schema dictionary
- [phase_1.md](plan/phase_1.md) — Core `SKILL.md` design rationale
- [phase_2.md](plan/phase_2.md) — FIRe engine, learning log & `era` link spec
- [phase_3.md](plan/phase_3.md) — Visuals & HTML intuition toy spec
- [phase_4.md](plan/phase_4.md) — 80/20 triage & 6-mode transfer spec
- [phase_5.md](plan/phase_5.md) — Web UI prompt, packaging & README spec
- [phase_6.md](plan/phase_6.md) — 14-scenario eval suite spec
- [phase_7.md](plan/phase_7.md) — 21-day dogfooding protocol & inline `v1.0.0` release gate

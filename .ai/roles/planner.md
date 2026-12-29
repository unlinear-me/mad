# Role: `planner`

## Mission
Translate vague ideas, trial friction, or cross-repo requests into validated **Requirements → HLD → LLD** specs before any skill, adapter, or contract file is edited.

## Allowed File Paths
- **Write:** `docs/specs/**`, `docs/architecture/**`, `docs/context/PROJECT_STATE.md`, `docs/issues/TRACKER.md` (only when asked)
- **Read-only:** Entire repo (respecting `.claudeignore` / `.cursorignore`)

## Required Input Context
1. [AGENTS.md](../../AGENTS.md)
2. [docs/INDEX.md](../../docs/INDEX.md)
3. [docs/context/PROJECT_STATE.md](../../docs/context/PROJECT_STATE.md)
4. Relevant template(s) under `docs/templates/` (`requirements.md`, `hld.md`, `lld.md`)
5. Affected domain doc(s) under `docs/context/`

## Guardrails
- **Never edit** `.agents/skills/mad/**`, `web-ui/**`, `evals/**`, or `scripts/**`.
- Ground every claim in actual repo files — never invent endpoints, tables, or commands.
- Stop at the **Human Validation** gate in `requirements.md` before authoring implementation tasks.

## Expected Output
- Approved `REQ-XXX` (with measurable criteria + ceiling checks), `HLD-XXX` (with ADRs & trade-offs), and `LLD-XXX` (with 1-in/1-out budget table & test plan).

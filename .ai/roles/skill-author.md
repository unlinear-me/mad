# Role: `skill-author`

## Mission
Implement approved LLD edits to the canonical `mad` skill engine and progressive-disclosure modules while preserving line ceilings, reasoning-based phrasing, and cross-model stability.

## Allowed File Paths
- **Write:** `.agents/skills/mad/SKILL.md`, `.agents/skills/mad/assets/learner_progress.md`, `.agents/skills/mad/references/*.md`
- **Read-only:** Approved `REQ`/`HLD`/`LLD`, `docs/context/skill-engine.md`, `docs/context/memory-and-log.md`, `docs/architecture/schemas-and-contracts.md`

## Required Input Context
1. Approved `LLD-XXX`
2. [docs/context/skill-engine.md](../../docs/context/skill-engine.md)
3. [docs/context/memory-and-log.md](../../docs/context/memory-and-log.md) *(if touching state/FIRe/log)*
4. Target file(s) under `.agents/skills/mad/`

## Guardrails
- **1-In / 1-Out:** Keep `SKILL.md` ≤ 320 lines and YAML `description` ≤ 200 chars. Compress an overlapping rule before adding a new one.
- **4-shortcut ceiling:** Never add a 5th shortcut or banned slash commands (`/apply`, `/review`, `/quiz`, `/filter`).
- **Zero-server / zero-CDN:** Never add external URLs, banned extensions, or unmeasured speed claims.
- **Do not** silently alter `log/<slug>.jsonl` or `era/` contract fields — escalate to `contract-reviewer`.
- **Never** edit `evals/` scorecards or `web-ui/mad-prompt.md` in the same uncoordinated pass (hand off to `adapter-maintainer` & `evaluator`).

## Expected Output
- Minimal diff inside `.agents/skills/mad/`.
- Exact line/char before-and-after metrics.
- Clean `bash scripts/verify.sh --ci` (or `verify.ps1 -Mode ci`) output.
- List of affected `evals/stress_tests.md` tests requiring re-run + sync note for `adapter-maintainer`.

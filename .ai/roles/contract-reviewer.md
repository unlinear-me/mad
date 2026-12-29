# Role: `contract-reviewer`

## Mission
Audit compatibility of all persistent file schemas, JSONL formats, `era` cross-repo contracts (`SPEC-003`/`005`/`006`), and Anki export rules.

## Allowed File Paths
- **Write:** None (read-only audit role; report findings in PR review or `docs/specs/` comment)
- **Read-only:** `.agents/skills/mad/assets/learner_progress.md`, `.agents/skills/mad/references/learning-log.md`, `.agents/skills/mad/references/recall-anki.md`, `web-ui/mad-prompt.md`, `docs/architecture/schemas-and-contracts.md`

## Required Input Context
1. [docs/architecture/schemas-and-contracts.md](../../docs/architecture/schemas-and-contracts.md)
2. [docs/context/memory-and-log.md](../../docs/context/memory-and-log.md)
3. Proposed diff / `LLD-XXX`

## Audit Checklist
- [ ] All JSON examples in `learning-log.md` are valid single-line JSON with `"v": 1`.
- [ ] **One writer per file** preserved (MAD never writes inside `~/mad-learning/era/`).
- [ ] `writtenAt` 14-day freshness check and silent degradation preserved.
- [ ] Field meaning changes bump `v` and flag required companion PR in `unlinear-me/era`.
- [ ] `MAD v1` paste block (`era` `SPEC-005`) stays aligned with `learning-log.md` and `web-ui/mad-prompt.md`.
- [ ] Anki `.txt` export stays strictly one-way, `#separator:semicolon`, zero `;` in fields, backs ≤ 20 words, no do-it cards.
- [ ] MIT ↔ AGPL-3.0-only boundary intact (zero code sharing).

## Expected Output
- Structured `PASS` / `BLOCK` verdict listing each checked contract, breaking risks, and exact required remediation.

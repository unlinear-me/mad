# Domain Context: Packaging, Adapters & Distribution

> Load this file when editing `web-ui/mad-prompt.md`, `.claude-plugin/plugin.json`, `.cursor/rules/mad.mdc`, `README.md`, or release packaging (`mad.zip`).

## Owned Files
- [web-ui/mad-prompt.md](../../web-ui/mad-prompt.md) — Condensed prompt for stateless web chats (`3,936 / 4,000` chars LF — **only 64 chars headroom!**).
- [.claude-plugin/plugin.json](../../.claude-plugin/plugin.json) — Minimal Claude Code plugin manifest (`version: "1.0.0"`, `skills: ["./.agents/skills/mad"]`).
- [.cursor/rules/mad.mdc](../../.cursor/rules/mad.mdc) — Thin user-facing skill trigger pointer (`8 / 15` lines, `alwaysApply: false`).
- [README.md](../../README.md) — Public documentation, 4 example sessions, 3 install paths, Honest Scope Boundaries.

*(Note: `.cursor/rules/repo-dev.mdc` is separate and governs repo maintenance, not user tutoring.)*

## Critical Invariants
1. **Hard character/line caps:**
   - `web-ui/mad-prompt.md`: strictly **< 4,000 characters** (test both LF and CRLF!). `.gitattributes` enforces LF.
   - `.cursor/rules/mad.mdc`: **≤ 15 lines**; must reference both `.agents/skills/mad/SKILL.md` and `.agents/skills/mad/assets/learner_progress.md`. Zero prompt duplication.
   - `.claude-plugin/plugin.json`: valid JSON, `version == "1.0.0"`, `./.agents/skills/mad` in `skills`.
2. **Packaging isolation:**
   - `npx skills add unlinear-me/mad` and `mad.zip` (`git archive --format=zip --prefix=mad/ -o evals/results/mad.zip HEAD:.agents/skills/mad`) must ship **only** the 7 canonical skill files (`SKILL.md`, `assets/learner_progress.md`, 5 `references/*.md`).
   - Verify `evals/`, `docs/`, `.ai/`, `scripts/` never leak into installed skills or `mad.zip`.
3. **Sync requirement:** Any core behavior change in `SKILL.md` must stay distilled in `web-ui/mad-prompt.md` (1-in/1-out compression to stay under 4,000 chars).
4. **README honesty rules:**
   - Keep written examples labeled as examples until replaced by real 21-day trial excerpts.
   - Zero unresolved placeholders (`<your-github-username>`) and zero unmeasured speed claims (`3x–5x`).
   - Canonical install command must remain `npx skills add unlinear-me/mad`.
   - Re-verify third-party web UI upload/limit facts (Claude, Gemini, ChatGPT) before each release.

## Required Verification After Edits
- Run `bash scripts/verify.sh --ci` (checks `< 4,000` chars, `mad.mdc` ≤ 15 lines, `plugin.json` JSON validity, README checks).
- Rebuild and inspect `mad.zip` entries (must contain 1-level `mad/` prefix and zero `evals/`).
- If `web-ui/mad-prompt.md` changed, re-run affected **Config C** tests (especially `T10` HTML toy, `T11` save/`MAD v1`, `T13` roleplay).

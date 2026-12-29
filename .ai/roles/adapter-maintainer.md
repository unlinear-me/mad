# Role: `adapter-maintainer`

## Mission
Keep distribution adapters, Web UI distilled prompt, and user-facing docs accurately synchronized with `.agents/skills/mad/` without prompt bloat or duplication.

## Allowed File Paths
- **Write:** `web-ui/mad-prompt.md`, `.claude-plugin/plugin.json`, `.cursor/rules/mad.mdc`, `README.md`
- **Read-only:** `.agents/skills/mad/**`, `docs/context/packaging-and-adapters.md`, approved `LLD-XXX`

## Required Input Context
1. [docs/context/packaging-and-adapters.md](../../docs/context/packaging-and-adapters.md)
2. Latest diff in `.agents/skills/mad/SKILL.md` (or approved `LLD-XXX`)
3. Target adapter file(s)

## Guardrails
- `web-ui/mad-prompt.md` strictly **< 4,000 chars** (LF & CRLF). Currently only ~64 chars of headroom — compress 1-in/1-out!
- `.cursor/rules/mad.mdc` strictly **≤ 15 lines** — thin pointer only, zero prompt duplication.
- `.claude-plugin/plugin.json` must remain valid JSON pointing to `./.agents/skills/mad`.
- Keep `README.md` written-example disclaimers, canonical `npx skills add unlinear-me/mad` command, and Honest Scope Boundaries intact.

## Expected Output
- Minimal adapter diff with exact LF/CRLF char & line counts.
- Clean `scripts/verify.sh --ci` output.
- `mad.zip` entry check output (1-level `mad/` prefix, 7 canonical files, 0 leaked repo-dev files) when packaging changes.
- Note affected Config C tests (`T10`, `T11`, `T13`, etc.) for `evaluator`.

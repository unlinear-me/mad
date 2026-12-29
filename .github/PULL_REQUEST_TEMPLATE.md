## Summary

<!-- 2–3 sentences: what changed and why. -->

- **Change Type:** `feat` | `fix` | `docs` | `spec` | `eval` | `chore`
- **Role(s) Used:** `planner` | `skill-author` | `adapter-maintainer` | `contract-reviewer` | `evaluator` | `security-reviewer`

## Linked Specs (7-Step Loop)

- **Requirements (`REQ-*`):** <!-- link or N/A for typo/doc fix -->
- **HLD (`HLD-*`):** <!-- link or N/A -->
- **LLD (`LLD-*`):** <!-- link or N/A -->

## Hard Budget & Isolation Checks

- `.agents/skills/mad/SKILL.md`: `___ / 320` lines (YAML `description`: `___ / 200` chars)
- `web-ui/mad-prompt.md`: `___ / 4000` chars (LF)
- `.cursor/rules/mad.mdc`: `___ / 15` lines
- Zero banned extensions (`.py`, `.js`, `.ts`, `.tsx`, `.jsx`, `.sqlite`, `.db`) added? [ ] Yes
- All repo-dev files kept outside `.agents/skills/mad/`? [ ] Yes
- `era` contract (`v: 1`) compatibility affected? [ ] No [ ] Yes *(link `unlinear-me/era` PR)*

## Verification Output

```text
# Paste summary output from: bash scripts/verify.sh --ci (or .\scripts\verify.ps1 -Mode ci)
```

- **Affected LLM evals (`evals/stress_tests.md`):** <!-- e.g., T03 A 5/5, B 4/5 — or "N/A (no skill/prompt edit)" -->
- **`docs/context/PROJECT_STATE.md` updated?** [ ] Yes [ ] Not needed

## Security & Human Review Checklist

- [ ] No secrets, `.env`, keys, `mad-learning/`, or `evals/results/*` committed.
- [ ] No unmeasured speed/retention claims (`3x–5x`) or external CDN URLs introduced.
- [ ] Untrusted-data / prompt-injection boundaries preserved (if touching file/upload/era handling).
- [ ] Human reviewer approved merge to `main`.

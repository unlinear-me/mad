# Git, Branching & PR Workflow (`.ai/GIT_WORKFLOW.md`)

Governs how changes move from idea to `main` while preserving spec context across branches and agent sessions.

---

## 1. Branch Naming Conventions

Never commit directly to `main` for feature, spec, or skill-behavior changes. Create a focused branch from latest `main`:

| Change Type | Branch Pattern | Example |
| :--- | :--- | :--- |
| New feature / behavior | `feat/<req-id>-<short-slug>` | `feat/req-001-t03-probe-tighten` |
| Bug / eval regression fix | `fix/<short-slug>` | `fix/mad-prompt-crlf-trim` |
| Docs / context / specs only | `docs/<short-slug>` | `docs/era-contract-notes` |
| Eval runs / rubric updates | `eval/<short-slug>` | `eval/post-v6-config-d` |
| Release prep / tagging | `release/<version>` | `release/v1.0.0` |

---

## 2. Carrying Context Across Branches & Sessions

1. **Specs travel with code:** Store approved specs in `docs/specs/<REQ-ID>-*.md` (or link the issue/PR) inside the branch so any new agent session can recover full intent without reading old chat history.
2. **Atomic commits (conventional prefixes):**
   - `spec:` — Requirements / HLD / LLD additions or approvals
   - `feat:` — Skill or adapter behavior updates
   - `fix:` — Regression or eval-failure fixes (note `1-in/1-out` line delta)
   - `docs:` — Context, index, README, or architecture docs
   - `chore:` — Scripts, CI, ignore configs, harness updates
   - `eval:` — Eval fixtures, rubric, or scorecard updates
3. **Update `PROJECT_STATE.md` at milestone boundaries** — not on every tiny commit — to avoid merge conflicts.
4. **Line-ending hygiene:** `.gitattributes` enforces `LF` on `*.md`, `*.json`, `*.sh`, `*.yml`, `*.yaml`, `*.mdc` so Windows checkouts do not shift `web-ui/mad-prompt.md` character counts.

---

## 3. Pull Request & Merge Gate

Every PR must use [.github/PULL_REQUEST_TEMPLATE.md](../.github/PULL_REQUEST_TEMPLATE.md) and satisfy:

1. Linked Requirements / HLD / LLD (or brief rationale for trivial typo/doc fixes).
2. `bash scripts/verify.sh --ci` (or `.\scripts\verify.ps1 -Mode ci`) passes cleanly in CI and locally.
3. Exact budget deltas listed for `SKILL.md` (≤ 320 lines), `web-ui/mad-prompt.md` (< 4,000 chars), and `.cursor/rules/mad.mdc` (≤ 15 lines).
4. Affected eval scenarios re-run (`≥ 4/5` on Config A & B) — or explicitly documented why not applicable.
5. **Human review & approval** before merging to `main`.

> **Hard Rule:** AI agents must **never** push directly to `main`, force-push shared branches, tag releases, or merge PRs autonomously.

# Low-Level Design (LLD): [Feature / Change Title]

- **Doc ID:** `LLD-XXX`
- **Status:** `DRAFT` | `IN REVIEW` | `APPROVED` | `SUPERSEDED`
- **Linked Requirements:** [REQ-XXX link]
- **Linked HLD:** [HLD-XXX link]
- **Date:** `YYYY-MM-DD`

---

## 1. Exact File Changes (1-In / 1-Out Accounting)

| File Path | Action | Lines / Chars Before | Est. After | Specific Edit Summary |
| :--- | :---: | :---: | :---: | :--- |
| [path] | Edit / Add | `X lines / Y chars` | `X' lines / Y' chars` | [Exact change; note what was compressed/removed] |

> Keep `.agents/skills/mad/SKILL.md` ≤ 320 lines, `web-ui/mad-prompt.md` < 4,000 chars (LF & CRLF), and `.cursor/rules/mad.mdc` ≤ 15 lines.

---

## 2. Schemas, File Contracts & Format Changes

*Specify only contracts that actually change — mark unchanged sections `N/A`.*

### A. YAML / JSON / Markdown Schema Delta
- **Schema affected:** [`SKILL.md` frontmatter | `learner_progress.md` | `log/<slug>.jsonl` | `era/schedule.json` | `era/answers.jsonl` | `MAD v1` block | Anki `.txt` | HTML toy]
- **Schema version (`v`):** Unchanged (`1`) / Bumped to (`2` — requires `era` PR)
- **Exact field definitions / constraints:** [Types, enums, max lengths, nullability]

### B. Prompt / Routing / Trigger Rules
- Exact wording changes for reasoning-based rules (*"Do X because Y"*), `Gotchas`, or progressive-disclosure routing conditions.
- Check anti-regression regex patterns enforced by `scripts/verify.sh` (no banned commands, CDNs, or unmeasured speed claims).

### C. Auth / Permissions / Access Boundaries
- Filesystem read/write scope (`~/mad-learning/` vs. `./mad-learning/` fallback + `.git/info/exclude`).
- External tool permissions (e.g., optional consented reminders; never auto-writing outside learner home or inside `era/`).

---

## 3. Error Handling & Edge Cases

| Edge Case / Failure Mode | Expected Behavior | Fallback / Degradation |
| :--- | :--- | :--- |
| Missing or corrupt `era/schedule.json` | Treat as unlinked silently | Use built-in 4-Box Markdown FIRe |
| Stale `era/schedule.json` (`writtenAt` > 14d) | Treat as unlinked silently | Use built-in 4-Box Markdown FIRe |
| Home folder `~/mad-learning/` not writable | State once, switch to `./mad-learning/` | Add `mad-learning/` to `.git/info/exclude` |
| No shell available for date math | Use context date or ask once | Never invent dates |
| Stateless Web UI (no filesystem) | Skip Learning Log | Output copy-paste Markdown / `MAD v1` block |
| [Feature-specific edge case] | [Behavior] | [Fallback] |

---

## 4. Verification & Test Plan

- **Static / automated gate:**
  - `bash scripts/verify.sh --ci` (or `.\scripts\verify.ps1 -Mode ci`)
- **Affected LLM eval scenarios (`evals/stress_tests.md`):**
  - [e.g., `T03`, `T09` — 5 runs each on Config A & Config B; `≥ 4/5` PASS required]
  - [Check whether `web-ui/mad-prompt.md` sync requires Config C re-test]
- **Fixture updates needed:** [Yes/No — detail any `evals/stress_tests.md` Fixtures A–C edits]
- **Manual smoke test:** [Exact prompt / input and expected output]

---

## 5. Acceptance Criteria (Done Checklist)

- [ ] Every `FR-*` from `REQ-XXX` is implemented with minimal diff.
- [ ] Line/char budgets and anti-regression scans pass (`scripts/verify.sh --ci`).
- [ ] Zero banned code extensions (`.py`, `.js`, `.ts`, `.tsx`, `.jsx`, `.sqlite`, `.db`) added.
- [ ] If `SKILL.md` core behavior changed, `web-ui/mad-prompt.md` is synced and `< 4,000` chars.
- [ ] If `learning-log.md` or `era/` contract changed, `era` compatibility is verified and `v` is accounted for.
- [ ] Required eval runs executed and recorded (or human explicitly waives).
- **Approved for implementation by:** `[Human Name / Handle]` · **Date:** `YYYY-MM-DD`

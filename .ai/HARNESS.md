# Agent Execution Harness (`.ai/HARNESS.md`)

Defines how single-agent and multi-agent sessions operate reliably inside `unlinear-me/mad`.

---

## 1. Execution Boundaries & Allowed Operations

| Category | Allowed Autonomously | Prohibited / Requires Human Approval |
| :--- | :--- | :--- |
| **Read** | Repo Markdown/JSON/YAML/shell files scoped via `docs/INDEX.md` | `.env`, `.env.*`, private keys, `mad-learning/`, `evals/results/*_blind_key.json`, unrelated host dirs |
| **Write** | Files within assigned role's `Allowed Paths` (`.ai/roles/*.md`) on a feature branch | Direct commits to `main`, editing `.agents/skills/mad/` outside `skill-author`, writing inside `~/mad-learning/era/` |
| **Shell Commands** | `git status/diff/log/branch`, `bash scripts/verify.sh --ci`, `.\scripts\verify.ps1 -Mode ci`, `git archive` (into gitignored `evals/results/`), `python -c` read-only checks | `git push --force`, `git tag`, `git reset --hard`, `rm -rf` outside scratch dirs, package installs into repo, network mutations |
| **External Actions** | None by default | Creating/pushing releases, modifying GitHub settings/secrets, publishing `mad.zip`, editing companion repo `unlinear-me/era` |

---

## 2. Standard Edit → Verify → Fix Loop

Every implementation task follows this exact closed loop:

1. **Load Minimal Context:** Read `AGENTS.md` → `docs/INDEX.md` → **only** the task's scoped `docs/context/*.md` + approved `REQ`/`HLD`/`LLD`.
2. **Confirm Role & Boundaries:** Declare which `.ai/roles/*.md` role you are executing and verify your planned file list stays inside its allowed paths.
3. **Edit Minimally (1-In / 1-Out):** Apply the smallest clean diff implementing the LLD. Avoid drive-by refactors or touching unrelated files (e.g., preserve unstaged edits you did not make).
4. **Verify Automatically:**
   - Run `bash scripts/verify.sh --ci` (or `.\scripts\verify.ps1 -Mode ci`).
   - If skill behavior or `web-ui/mad-prompt.md` changed, execute or queue the affected evals in `evals/stress_tests.md`.
5. **Fix or Report:** If a check fails, diagnose the exact root cause using the output (and `evals/stress_tests.md` §6 playbook for eval failures) and re-run verification.
6. **Summarize & Hand Off:** Report exact files touched, exact verification command output (PASS/FAIL counts), line/char deltas, and any remaining manual/human gates.

---

## 3. Error-Recovery & Retry Policy

- **Max automated retries:** **3 consecutive fix-and-verify attempts** on the same failing check or eval.
- **Stop & escalate to a human when:**
  1. The same check fails after 3 distinct fix attempts.
  2. Fixing a failure requires relaxing a hard invariant (`SKILL.md` > 320 lines, `mad-prompt.md` ≥ 4,000 chars, banned file extension, or bumping `v: 1` contract).
  3. An external dependency blocks verification (e.g., API HTTP `429`/quota exhaustion, logged-out CLI, unreachable grader).
  4. You encounter unexpected uncommitted user changes overlapping the target file.
- **Escalation format:** State (a) failing check/error verbatim, (b) the ≤ 3 attempts tried, (c) root-cause hypothesis, and (d) 2 concise options with a recommendation.

---

## 4. Multi-Agent Context Isolation Rules

When decomposing a task across sub-agents:
- **Never assign overlapping files** to concurrent agents (e.g., do not run two `skill-author` agents editing `SKILL.md` simultaneously).
- **Recommended clean split:**
  - `planner` (`docs/specs/`) → completes and gets sign-off **before** implementation starts.
  - `skill-author` (`.agents/skills/mad/**`) runs independently from `adapter-maintainer` (`web-ui/`, `.claude-plugin/`, `.cursor/rules/mad.mdc`, `README.md`) — sync `mad-prompt.md` *after* `SKILL.md` settles.
  - `evaluator` (`evals/`, `./eval-learning/` scratch dir) always runs in a **fresh, isolated session** with zero shared conversation history.
  - `contract-reviewer` and `security-reviewer` run **read-only** audit passes against the diff.
- Always pass exact file paths, spec IDs, and completion criteria in sub-agent briefs.

---

## 5. Completion Evidence Rule

An agent may **never** claim *"done"*, *"passing"*, or *"verified"* without citing actual command output from the current turn (e.g., `verify.sh --ci` exit code and summary line, exact line/char counts, or recorded eval run results).

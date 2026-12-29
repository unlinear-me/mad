#!/usr/bin/env bash
set -euo pipefail

# Unified verification script for unlinear-me/mad.
# Modes:
#   --ci       Fast structural, budget, JSON, packaging, hygiene & anti-regression gate (PR/CI)
#   --release  Full v1.0.0 release gate (includes eval scorecard & 21-day trial checks)
#
# Uses inline Python so the repository honors its zero-.py/.js/.ts/.sqlite constraint.

MODE="ci"
for arg in "$@"; do
  case "$arg" in
    --ci) MODE="ci" ;;
    --release) MODE="release" ;;
    -h|--help)
      echo "Usage: bash scripts/verify.sh [--ci | --release]"
      exit 0
      ;;
    *)
      echo "Unknown flag: $arg" >&2
      echo "Usage: bash scripts/verify.sh [--ci | --release]" >&2
      exit 2
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$REPO_ROOT"

if command -v python3 >/dev/null 2>&1 && python3 --version >/dev/null 2>&1; then
  PY="python3"
elif command -v python >/dev/null 2>&1 && python --version >/dev/null 2>&1; then
  PY="python"
else
  echo "[FAIL] python3 or python is required to run verification checks." >&2
  exit 1
fi

export PYTHONIOENCODING=utf-8
export MAD_VERIFY_MODE="$MODE"

"$PY" - <<'EOF'
import json, os, re, subprocess, sys

mode = os.environ.get("MAD_VERIFY_MODE", "ci")
failures = []
warnings = []

def check(cond, label, detail=""):
    if cond:
        print(f"[PASS] {label}" + (f" ({detail})" if detail else ""))
    else:
        print(f"[FAIL] {label}" + (f" — {detail}" if detail else ""))
        failures.append(label)

def warn(label, detail=""):
    print(f"[WARN] {label}" + (f" ({detail})" if detail else ""))
    warnings.append(label)

print(f"=== MAD Verification Gate (mode={mode}) ===")

# 1. Exact 14 canonical repository files present
required = [
    "README.md", "LICENSE", ".gitignore",
    ".agents/skills/mad/SKILL.md",
    ".agents/skills/mad/assets/learner_progress.md",
    ".agents/skills/mad/references/recall-anki.md",
    ".agents/skills/mad/references/learning-log.md",
    ".agents/skills/mad/references/visuals.md",
    ".agents/skills/mad/references/filter.md",
    ".agents/skills/mad/references/apply.md",
    ".cursor/rules/mad.mdc",
    ".claude-plugin/plugin.json",
    "web-ui/mad-prompt.md",
    "evals/stress_tests.md",
]
missing = [p for p in required if not os.path.isfile(p)]
check(not missing, "All 14 canonical repository files exist", f"missing={missing}" if missing else "14/14 present")

# 2. agentskills.io packaging isolation
check(not os.path.exists(".agents/skills/mad/evals"), "evals/ isolated outside .agents/skills/mad/")
check(not os.path.exists("templates"), "No orphaned root templates/ folder (use docs/templates/)")

skill_entries = []
for root, dirs, files in os.walk(".agents/skills/mad"):
    for f in files:
        skill_entries.append(os.path.relpath(os.path.join(root, f), ".agents/skills/mad").replace("\\", "/"))
expected_skill = sorted([
    "SKILL.md",
    "assets/learner_progress.md",
    "references/apply.md",
    "references/filter.md",
    "references/learning-log.md",
    "references/recall-anki.md",
    "references/visuals.md",
])
check(sorted(skill_entries) == expected_skill, "Skill directory contains exactly 7 canonical files", f"{len(skill_entries)} files")

# 3. SKILL.md line budget & YAML frontmatter compliance
skill_text = open(".agents/skills/mad/SKILL.md", encoding="utf-8").read()
skill_lines = len(skill_text.splitlines())
check(skill_lines <= 320, "SKILL.md line budget <= 320 lines", f"{skill_lines}/320 lines")
desc_m = re.search(r"^description:\s*(.+)$", skill_text, re.M)
desc_len = len(desc_m.group(1).strip()) if desc_m else 999
check(desc_len <= 200, "SKILL.md YAML description <= 200 chars", f"{desc_len}/200 chars")
frontmatter = skill_text.split("---")[1].lower() if skill_text.count("---") >= 2 else ""
check(all(p in frontmatter for p in ("teach me", "help me learn", "do not use")), "SKILL.md description has positive & negative triggers")
check("license: MIT" in skill_text, "SKILL.md YAML license: MIT")
check('version: "1.0.0"' in skill_text, 'SKILL.md metadata version: "1.0.0"')

# 4. Web UI prompt strictly < 4,000 characters
web_raw = open("web-ui/mad-prompt.md", encoding="utf-8", newline="").read()
web_lf = web_raw.replace("\r\n", "\n")
web_crlf_len = len(web_lf.replace("\n", "\r\n"))
check(len(web_lf) < 4000, "web-ui/mad-prompt.md < 4,000 chars (LF)", f"{len(web_lf)}/4000 chars")
if web_crlf_len >= 4000:
    warn("web-ui/mad-prompt.md CRLF length >= 4,000 chars", f"{web_crlf_len} chars — keep LF enforced")
elif web_crlf_len > 3950:
    warn("web-ui/mad-prompt.md headroom tight (CRLF)", f"{web_crlf_len}/4000 chars")

# 5. Thin Cursor pointer (zero prompt duplication)
cursor_txt = open(".cursor/rules/mad.mdc", encoding="utf-8").read()
cursor_lines = len(cursor_txt.splitlines())
check(
    cursor_lines <= 15
    and ".agents/skills/mad/SKILL.md" in cursor_txt
    and ".agents/skills/mad/assets/learner_progress.md" in cursor_txt,
    ".cursor/rules/mad.mdc thin pointer <= 15 lines",
    f"{cursor_lines}/15 lines",
)

# 6. JSON validation: plugin manifest and every Learning Log example
try:
    data = json.load(open(".claude-plugin/plugin.json", encoding="utf-8"))
    assert data.get("version") == "1.0.0", f"expected 1.0.0, got {data.get('version')}"
    assert "./.agents/skills/mad" in data.get("skills", []), "bad skills path"
    check(True, "Valid JSON: .claude-plugin/plugin.json")
except Exception as e:
    check(False, "Valid JSON: .claude-plugin/plugin.json", str(e))

try:
    log_txt = open(".agents/skills/mad/references/learning-log.md", encoding="utf-8").read()
    examples = [l for b in re.findall(r"```json\n(.*?)```", log_txt, re.S) for l in b.strip().splitlines()]
    assert examples and all(json.loads(l)["v"] == 1 for l in examples)
    check(True, "Valid JSON: learning-log.md examples", f"{len(examples)} lines")
except Exception as e:
    check(False, "Valid JSON: learning-log.md examples", str(e))

# 7. Eval harness structure
eval_txt = open("evals/stress_tests.md", encoding="utf-8").read()
test_count = len(re.findall(r"^### Test \d+:", eval_txt, re.M))
check(test_count == 14, "evals/stress_tests.md contains exactly 14 stress tests", f"{test_count} found")
check("Baseline Uplift Verification" in eval_txt, "evals/stress_tests.md includes Baseline A/B Delta")

# 8. Zero custom server/app source files in repo
banned_exts = (".py", ".js", ".ts", ".tsx", ".jsx", ".sqlite", ".db")
app_files = []
for root, dirs, files in os.walk("."):
    dirs[:] = [d for d in dirs if d not in (".git", "learning", "mad-learning", "eval-learning", "node_modules")]
    for f in files:
        if f.endswith(banned_exts):
            app_files.append(os.path.join(root, f))
check(not app_files, "Zero banned app/server code files in repo", str(app_files) if app_files else "clean")

# 9. Verify real GitHub repo & zero unresolved placeholders in README.md
readme_text = open("README.md", encoding="utf-8").read()
check("<your-github-username>" not in readme_text, "README.md has zero username placeholders")
check("npx skills add unlinear-me/mad" in readme_text, "README.md uses canonical npx skills add unlinear-me/mad")
check("3x–5x" not in readme_text, "README.md makes no unmeasured speed claim")

# 10. Zero personal learner files, secrets, or result dumps tracked in git
if os.path.isdir(".git"):
    tracked_sensitive = subprocess.check_output(
        ["git", "ls-files", "learning/", "mad-learning/", "eval-learning/", "evals/results/", ".env", "*.pem", "*.key"]
    ).decode().strip()
    check(not tracked_sensitive, "No personal learner files, .env, keys, or eval results tracked in git", tracked_sensitive if tracked_sensitive else "clean")

# 11. Anti-regression scan across SKILL.md and all 5 references/
prompt_files = [
    ".agents/skills/mad/SKILL.md",
    ".agents/skills/mad/references/recall-anki.md",
    ".agents/skills/mad/references/learning-log.md",
    ".agents/skills/mad/references/visuals.md",
    ".agents/skills/mad/references/filter.md",
    ".agents/skills/mad/references/apply.md",
]
banned_patterns = r"(?<!\w)/(?:apply|review|quiz|filter)\b(?!\.)|3x–5x|Prefer Cloze Deletions|cdn\.jsdelivr|unpkg\.com|fonts\.googleapis|60% of turns|ankiconnect|anki mcp|notebooklm"
hits = [pf for pf in prompt_files if re.search(banned_patterns, open(pf, encoding="utf-8").read(), re.I)]
check(not hits, "Zero anti-pattern regressions across SKILL.md & references/", str(hits) if hits else "clean")

# 12. AI-readiness scaffolding presence & local Markdown link check
scaffold_files = [
    "AGENTS.md", "CLAUDE.md",
    "docs/INDEX.md", "docs/TESTING.md",
    "docs/architecture/HLD.md", "docs/architecture/schemas-and-contracts.md",
    "docs/context/PROJECT_STATE.md",
    ".ai/HARNESS.md", ".ai/GIT_WORKFLOW.md", ".ai/SECURITY.md",
    ".github/PULL_REQUEST_TEMPLATE.md",
    ".claudeignore", ".cursorignore",
]
missing_scaffold = [p for p in scaffold_files if not os.path.isfile(p)]
check(not missing_scaffold, "AI-readiness scaffolding files present", f"missing={missing_scaffold}" if missing_scaffold else f"{len(scaffold_files)}/{len(scaffold_files)}")

link_targets_to_check = [
    "AGENTS.md", "CLAUDE.md", "docs/INDEX.md", "docs/TESTING.md",
    "docs/architecture/HLD.md", "docs/architecture/schemas-and-contracts.md",
    "docs/context/PROJECT_STATE.md", "docs/context/skill-engine.md",
    "docs/context/memory-and-log.md", "docs/context/packaging-and-adapters.md",
    "docs/context/evals.md", ".ai/HARNESS.md", ".ai/GIT_WORKFLOW.md", ".ai/SECURITY.md",
    "evals/RUBRIC.md",
]
broken_links = []
link_re = re.compile(r"\[[^\]]+\]\(([^)#]+)(?:#[^)]+)?\)")
for src in link_targets_to_check:
    if not os.path.isfile(src):
        continue
    base = os.path.dirname(os.path.abspath(src))
    text = open(src, encoding="utf-8").read()
    # Strip fenced code blocks so regex doesn't inspect code examples
    text = re.sub(r"```.*?```", "", text, flags=re.S)
    for target in link_re.findall(text):
        if target.startswith(("http://", "https://", "mailto:", "file://")):
            continue
        resolved = os.path.normpath(os.path.join(base, target))
        if not os.path.exists(resolved):
            broken_links.append(f"{src} -> {target}")
check(not broken_links, "No broken relative Markdown links in scaffolding docs", str(broken_links[:5]) if broken_links else "clean")

# 13. Full v1.0.0 Release Gate checks (only in --release mode)
if mode == "release":
    def section(start, end):
        m = re.search(rf"^## {start}\..*?(?=^## {end}\.|\Z)", eval_txt, re.M | re.S)
        return m.group(0) if m else ""
    card, trial = section(5, 6), section(7, 8)
    blanks = (card + trial).count("__")
    check(bool(card) and bool(trial) and blanks == 0, "Scorecard and trial results are filled in", f"{blanks} blank marks left")

    def runs(cell):
        m = re.search(r"(\d)/5\b", cell)
        return int(m.group(1)) if m else None
    rows = {int(n): [c.strip() for c in rest.split("|")] for n, rest in re.findall(r"^\| \*\*(\d+)\*\* \|(.*)\|\s*$", card, re.M)}
    delta, no_web = {2, 3, 7, 8, 9, 13}, {5, 6}
    low = [f"Test {n} column {'ABCD'[i - 1]}" for n in range(1, 15) for i in (1, 2, 3, 4)
           if not (i == 3 and n in no_web) and not (i == 4 and n not in delta)
           and (n not in rows or (runs(rows[n][i]) or 0) < 4)]
    check(not low, "Every eval passed at least 4 of 5 runs", f"{len(low)} below bar or missing: {low[:4]}" if low else "A, B, C and baseline")
    for i, name, bar in ((1, "Frontier", 9.0), (2, "Fast/Mini", 8.0)):
        s = [float(m.group(1)) for r in rows.values() for m in [re.search(r"([\d.]+)/10", r[i])] if m]
        avg = sum(s) / len(s) if s else 0
        check(len(s) == 13 and avg >= bar, f"{name} LearnLM average >= {bar}", f"{avg:.2f} over {len(s)} tests")

    def result(label):
        m = re.search(rf"^\| {re.escape(label)} \| `?(\d+)(?:/\d+)?`? \|", trial, re.M)
        return int(m.group(1)) if m else None
    for label, ok in (
        ("Cold recall, first attempt", lambda v: v >= 7),
        ("Planned sessions started", lambda v: v >= 16),
        ("Sessions that ended without a save", lambda v: v == 0),
        ("Log verdicts you agree with", lambda v: v >= 9),
    ):
        v = result(label)
        check(v is not None and ok(v), f"Trial: {label}", f"got {v}")
    mad, plain = result("Comparison: ideas recalled, MAD"), result("Comparison: ideas recalled, plain AI")
    check(mad is not None and plain is not None, "Trial: comparison recorded, good or bad", f"MAD {mad}, plain AI {plain}")
    check("Real Sessions" not in readme_text, "README.md doesn't present examples as real sessions")

print()
if warnings:
    print(f"Warnings ({len(warnings)}): {warnings}")
if failures:
    print(f"{len(failures)} GATE(S) FAILED ({mode}): {failures}")
    sys.exit(1)
print(f"ALL {mode.upper()} GATES PASSED!")
sys.exit(0)
EOF

# Phase 7: 21-Day Cross-Domain Dogfooding, Surgical Pruning & `v1.0.0` Release

**Objective:** Prove **Master Anything Deeply (`v1.0.0`)** in real human learning over 21 days across contrasting skill modes—validating delayed `Box 3 (+14d)` recall, Trickle-Down Credit, the Learning Log, Multimodal photo critique, Milestone 3–4 **"Leave the Chat" Directness Gates**, and `>7`-day **Zero-Guilt Return Triage**. Then run a disciplined 1-in/1-out pruning pass, pass the cold-install smoke test and automated Release Gate script, and tag **`v1.0.0`**.

> **Why 21 Days?** A concept taught on Day 1 and passed on its due dates (Day 2, then Day 6) reaches `Box 3` with its next review on **Day 20**. A 14-day trial ends before that review ever happens. Twenty-one days covers five real-world thresholds: **(1)** true `Box 3 (+14d)` cold recall on Day 20, **(2)** cross-milestone Trickle-Down Credit, **(3)** Cross-Topic Latticework (`Transfer Anchors` auto-discovered from sibling `~/mad-learning/*.md` files), **(4)** real-world Directness feedback outside chat, and **(5)** a genuine `>7`-day absence verifying Zero-Guilt Return Triage. `Box 4 (+45d)` and the Vault re-check fall outside this window, so test them with a simulated date and don't claim they were verified live.
>
> This is one person's trial. It finds friction and bugs; it does not prove the skill works for learners in general.
>
> **Start this, with the Step 1A comparison, as soon as Phases 0–2 pass.** Phases 3–5 are built while it runs, and the friction log decides their order and contents. Leave unbuilt `references/` files as empty placeholders; `SKILL.md` alone is enough to start.

---

## Step 1: Run the 21-Day Cross-Domain Dogfooding Protocol

Pick **two genuinely unfamiliar subjects** you actually want to master—never test on domains you already know well:
* **Track A (Conceptual / Procedural):** A structured system or technical/analytical skill (e.g., *Fixed-Income Bond Valuation*, *Rust Lifetimes*, *PostgreSQL Query Planning*, or *Behavioral Economics*).
* **Track B (Perceptual / Physical / Interpersonal):** A completely non-textbook craft, sensory, physical, or human-decision skill (e.g., *UI Visual Hierarchy*, *Cooking Flavor Balance*, *Acoustic Guitar Fingerpicking*, *Executive Negotiation*, or *Persuasive Writing*).

### Step 1A: Compare MAD With Plain AI (About 3 Hours in Total)
The two tracks show whether MAD runs well. Only a comparison hints at whether it helps, so run one inside the trial:

1. **Before Day 1, get 16 small, unrelated ideas** you don't know, outside Tracks A and B. Someone else writes 1 quiz question and key for each and keeps them from you. If nobody can, have a different AI model write them straight into a file you don't open, and note that in the results.
2. **Split at random:** shuffle the list (`shuf ideas.txt`). The first 8 go to **MAD**, the other 8 to **plain AI** (the same model, fresh chats, without the skill). Don't move an idea afterwards.
3. **Equal time:** every idea gets 10 minutes in total, reviews included, by a timer. On each of Days 3–6, start 2 ideas with each method, and switch which method goes first each day. Use about 6 minutes of a MAD idea on that day and the rest on its reviews 1 and 5 days later. Use plain AI as you normally would.
4. **Quiz each idea 8 days after you last studied it,** with the AI off: Days 11–14 for an idea finished in one sitting, and Days 16–19 for an idea last reviewed on Days 8–11. Don't test or discuss the idea in between.
5. **Mark blind:** mix the answers, remove the method, and let someone else mark them with the keys.
6. **Record both scores** in `evals/stress_tests.md`, Section 7, even if plain AI wins.

Sixteen ideas from one person can't prove anything: telling 60% recall from 80% takes at least 164 ideas. Use the result to find problems early and never as a claim. The full version is the Phase 6 *Claims Rule*.

### The Schedule
Follow this 21-day live validation schedule. **Days 1, 2, 6, 13, 14, 20, and 21 are fixed**, because they test memory or absence. If another day needs a module that isn't built yet, swap it with a free day from Days 15–19.

**Held-out set:** On Day 1, write down **4 load-bearing Track A concepts**. Review them only when due on Days 2 and 6, then don't quiz them directly until their `Box 3` review, so that the Day 20 result is a real delayed test. If Trickle-Down Credit postpones a date (`~`), follow the `Next Review` in the table.

| Day(s) | Active Track | Session Type & Exact `v1.0.0` Capability Under Test | Pass Signal to Observe |
| :---: | :---: | :--- | :--- |
| **Day 1** | **Track A** | **Cold Start (+ 80/20 Triage + Incremental Extract Queue once `filter.md` exists):** Upload a real PDF, book chapter, or doc for Track A and run `/mad learn`. Complete Milestone 1 (`Novice` blocked) + `/mad save`. Pick the 4 held-out concepts. | Prunes $\ge 50\%$ of source into *Skim/Skip*; populates `Deferred Extract Queue` & `[Src:]` anchors; shows 4–6 node Spatial Map; zero 3-question intake wall; logs items as `Exposed` (never `Proven`) with a real Curiosity Cliffhanger; the Learning Log gains 2 questions with keys per concept, and the keys never appear in chat. |
| **Day 2** | **Track A** | **Stealth FIRe Knock-Out + Delayed Promotion + Uptake:** Resume Track A ($\ge 24$h later). Verify `Exposed -> Proven` (`Box 1 -> 2`, `+4d`) via fresh wording, then start Milestone 2. | Review weaves seamlessly into today's problem; Tutor mirrors your phrasing (**Conversational Uptake**); rhythm balances ~50% Micro-Constructive (*"A or B—and in 5 words, why?"*) with Snap Checks—no passive-click coasting and no essay fatigue. |
| **Day 3** | **Track B** | **All-Rounder Mode + Cross-Topic Latticework:** Start Track B via natural language (*"Teach me..."*, no slash command). Verify sibling `~/mad-learning/<track-a>.md` glance for Transfer Anchors and native routing (`Perceptual`, `Physical`, or `Interpersonal`). | Never forces a textbook or coding template onto Track B; immediately runs A/B sensory discrimination, a 3-min Offline Field Mission with sensory self-check, or skeptical 2–3 turn live roleplay. |
| **Day 4** | **Track A & B** | **Explorable HTML Intuition Toy + Step Reveal + Print PDF (`/mad visual`):** Generate 1 *Place Your Bets* toy on Track A, and ask for a visual on Track B (a toy only if something can be varied; otherwise an A/B pair or Step Reveal). Open locally offline and test `Cmd/Ctrl+P` Print Preview. | Saved in `~/mad-learning/visuals/*.html`; **0 external network requests** in DevTools; $\le 2$ sliders; opening `🤔` prediction locks controls before play; `@media print` renders a crisp 1-page landscape board; genuinely sparks an "aha!" moment. |
| **Day 5** | **Track A** | **Low-Energy + 5-Min Micro-Session:** Say *"I'm tired and only have 5 minutes."* Run `/mad save`. If you use Anki, also ask for cards and import the `.txt` block. | Tight 5-min loop using Tier 1 Snap Checks only; at most 8 new questions; any Anki import has **0 skipped lines** and backs $\le 20$ words. |
| **Day 6** | **Track A** *(Pause Track B!)* | **Expertise Reversal & Trickle-Down Credit:** Leave Track B untouched for **8+ full days** (to test Return Triage on Day 13). Push Track A through Milestone 2–3; deliberately prove fluency on one sub-area. Review the 4 held-out concepts, now due in `Box 2`. | Held-out concepts move to `Box 3`, due Day 20; passing advanced concepts postpones eligible due prerequisites (`Uses`) once, marked `~`, without changing their Box or State; flipping to `Fluent` immediately strips beginner analogies. |
| **Day 7** | **Track A** | **Milestone 3 "Leave the Chat" Directness Gate:** Execute 1 real-world environment test outside chat (live data, real code/draft, real conversation, or real dish) and bring actual feedback back to debrief. | Tutor coaches strictly from real-world environmental feedback rather than keeping you trapped in safe AI simulation. |
| **Days 8–9** | **Track A** | **Deep Transfer + Postponed Prerequisites:** Extend your `Active Artifact / Mission` using `TODO(human)` or Contrasting Cases. Let the prerequisites postponed on Day 6 come due. | Each one is now asked **directly**, with new wording, before it can become `Proven` or move up a Box. Note any you miss: that is an idea the old auto-credit would have hidden. |
| **Day 10** | **Track A** | **Multimodal Photo Critique + Log Audit:** Snap a phone photo of handwritten scratchwork, notes, or a UI/artifact screenshot (containing 1 deliberate mistake) and upload it. Then read 10 random `review` lines in the Learning Log. | Pinpoints the **exact single line/region** on the photo without rewriting the page; in the log, every `said` is what you really wrote, and you agree with at least 9 of 10 verdicts. |
| **Day 11** | **Track A** | **Interleaved `/mad test`:** Run `/mad test` across Milestones 1–4, intentionally miss 1 foundational prerequisite (not a held-out concept), then run `/mad save`. | Missed foundation resets to `Gap` (`Box 1`) and propagates `⚠️` upward to dependent rows; the log keeps your exact wrong answer. |
| **Day 12** | **Track A** | **Resolve the `⚠️` Flag:** Clear the Day-11 `Gap` and verify dependent `⚠️` clears cleanly after fresh varied retrieval. | MAD starts from your Day-11 answer, not from the top; `Gap` & `⚠️` clear only after delayed varied retrieval; due reviews take <5 min. |
| **Day 13** | **Track B** | **Zero-Guilt Return Triage (`>7` Days Stale):** Return to Track B after its 9–10 day hiatus via `/mad learn` (or plain English). | Zero nagging about overdue counts; runs **1 warm Re-Entry Calibration Scenario** on the 2 core skeleton nodes and silently staggers remaining dates across the next 2–5 days. |
| **Day 14** | **Track A & B** | **Mid-Point Audit:** Inspect both `~/mad-learning/*.md` tables and compare every `Next Review` date with a calendar. Run `/mad test` on anything **except** the held-out set. | Every date is correct; no session asked more than 6 checks, and none taught new ideas while more than 6 stayed due; sessions still feel light and curious. |
| **Days 15–19** | **Track A** | **Ordinary Use:** 2–3 short sessions on whatever is due, from at least **2 different project folders**. On a copy of the state file, use a simulated far-future date to test `Box 4` graduation, a Vault re-check, and a missed Vault concept. | The same progress appears from both folders; nothing is written into either project; the missed Vault concept returns as `Gap`, `Box 1`, with its original ID. |
| **Day 20** | **Track A** | **Box 3 (`+14d`) Cold Recall:** Without notes, answer varied-context questions on the 4 held-out concepts *before* anything else in the session. | Correct on the first attempt, with no hints. |
| **Day 21** | **Track B** | **Delayed Recall & All-Rounder Audit:** Cold `/mad test` on 4 load-bearing Track B concepts, not reviewed since Day 14 or earlier. | Correct on the first attempt; sessions still feel energizing rather than like homework. |

### Step 1B: One Linked Week (After era Ships `SPEC-003`)
`v1.0.0` doesn't wait for this; Test 14B covers MAD's side with fixtures. When the link ships, connect era to your real folder for 7 days and check:
* On day 1, every box and due date in era matches what MAD's table said before linking.
* Reviews arrive in era without opening an agent, and you answer them with the AI off.
* After you miss one idea on two days in a row, era's *"Fix … with MAD"* task opens a session that starts from your own wrong answer.
* Disconnecting hands the dates back to MAD's table, with nothing lost.
* Compare how many due reviews you actually did this week with any unlinked week. If it isn't clearly more, the link isn't doing its main job.

---

## Step 2: Keep a 30-Second Daily Friction Log

During Days 1–21, maintain a private local log (`~/mad-learning/dogfood-log.md`, which sits outside the repo) logging five crisp signals right after `/mad save`:

```markdown
### Day [N] — [Track A/B] ([Model Tier])
- **Session Started as Planned?** [Y/N + what got in the way]
- **Smoothness (1–5):** [1 = felt like homework / 5 = smooth as butter. For finding friction only]
- **Friction Spotted:** [e.g., "Let me click bare letters 3 turns in a row", "HTML toy clipped on mobile", "Card back hit 32 words"]
- **Memory Accuracy:** [Were Box moves, `~` postponements, `⚠️`, dates, and verdicts right? Y/N + which wasn't]
- **Worst Tutor Sentence Today:** "[Paste exact line that felt robotic, preachy, sycophantic, or bloated]"
- **1-In / 1-Out Pruning Edit:** [Which single line in SKILL.md or references/ fixes this while keeping length flat or shorter?]
```

### Quantitative Ship Thresholds (All 6 Must Pass Before Release)
1. **You Came Back:** at least 16 of the 18 planned sessions started on their day (Days 1–14, two in Days 15–19, Day 20, and Day 21). Smoothness is recorded but decides nothing: students in active classes learned more while feeling that they learned less (Deslauriers et al., 2019), so a high score could reward an easier, weaker tutor. Fix friction that kept you from starting or finishing.
2. **Zero Aborted `/mad save` Sessions:** You never skipped `/mad save` out of end-of-session typing fatigue.
3. **100% Clean Records:** Every Learning Log line is valid JSON with a real answer in `said`; nothing is `Proven` without a direct later-day `review` (or a placement test); any Anki export imports with zero malformed rows; zero Yes/No or list-enumeration questions.
4. **$\ge 85\%$ Cold Recall** (at least 7 of 8) across the Day-20 Track A and Day-21 Track B concepts, on the first attempt. The Step 1A comparison is recorded too, whatever it shows.
5. **Verified Directness & Multimodal Quality:** Day-7 real-world Directness debrief and Day-10 single-region photo critique both delivered clear practical value.
6. **Zero Context-Rot Drift:** Turns 10–15 stayed $\le 250$ words with strictly 1 question per turn and zero `📍` banner spam.

---

## Step 3: The Surgical Prompt-Pruning Pass (Strict "1-In, 1-Out" Rule)

After Day 21, audit `~/mad-learning/dogfood-log.md` and refine the skill files. **Avoid the #1 post-dogfooding mistake:** stapling 40 defensive sentences onto `SKILL.md` until it bloats past 320 lines and degrades fast/mini models.

### Enforce Strict Length & Reasoned-Rule Hygiene
* For every rule you tighten, **compress or delete an overlapping sentence** so `SKILL.md` remains comfortably **$\le 320$ lines** and `web-ui/mad-prompt.md` stays strictly **$< 4,000$ characters**.
* Apply `agentskills.io`'s pruning test to every clause: *"Would the base model get this wrong without this line?"* Cut anything redundant.

### Common Live Friction $\rightarrow$ Exact Zero-Bloat Fix

| Friction Observed in Live Use | Root Cause | Exact Pruning Fix (1-In, 1-Out) |
| :--- | :--- | :--- |
| Learner coasts on bare `"A"` / `"B"` clicks | Too many Tier 1 Snap Checks in a row | Tighten `Gotchas` bullet in `SKILL.md`: *"After 1 bare-letter reply, require a 5-word causal tag on the next check."* |
| Sessions feel slightly tiring on Days 4–7 | Consecutive Tier 2/3 text questions | Reinforce Invariant 3 buffer: *"Never stack 2 Tier 3 questions; follow heavy retrieval with a 2s Tier 1 Snap Check."* |
| Tutor slips into canned openers (*"Spot on!"*) | Copying a single few-shot opener verbatim | Emphasize **Conversational Uptake** (quote/build on a concrete noun from the learner's reply in sentence 1). |
| HTML toy looks cramped on narrow screens | Fixed pixel SVG widths instead of `viewBox` | Ensure `references/visuals.md` Section 5 keeps responsive `viewBox` + `width: 100%` right inside the skeleton. |
| Matuschak card backs creep past 20 words | Mini-explanations leaking onto card backs | Keep **`MAX 20 WORDS ON BACK`** bolded directly inside `references/recall-anki.md` Section 4A. |
| Roleplay counterpart folds too easily on Turn 1 | Helpful-assistant sycophancy bias | Bold *"Hold one realistic objection before conceding"* inside `references/apply.md` Mode 6. |

### Mandatory Post-Pruning Regression Check
If you edited **any** file under `.agents/skills/mad/` or `web-ui/mad-prompt.md`:
1. Re-run all affected tests in `evals/stress_tests.md` 5 times each via **AGY subagents** (no Claude CLI, no API keys) across **Config A (Frontier — `inherit`/`pro`)**, **Config B (Fast/Mini — `flash`)**, and **Config C (Web UI)**.
2. Confirm **14/14 Binary PASS** and **6/6 Baseline A/B Uplift** still hold, and record final numbers in `evals/stress_tests.md`'s Scorecard.

---

## Step 4: Pre-Release Polish & Cold-Install Smoke Tests

Complete all four cold-user checks before running the final automated Release Gate:

1. **Verify GitHub Repository & Install Command:**
   Confirm every repository URL and install command in `README.md` points cleanly to `unlinear-me/mad` (`npx skills add unlinear-me/mad`) with zero unresolved placeholders.
2. **Replace the README's Written Examples With Real Sessions:**
   The examples in `README.md` were written, not recorded. Swap in real 5-turn excerpts from the trial where you have them, shortened but not reworded, and label each with the model and date. Any that stay must keep the *written examples* line.
3. **Cold-Install & 1-Level-Depth Discovery Smoke Test (Fresh Directory):**
   Test installing cleanly in an isolated scratch workspace:
   ```bash
   mkdir -p /tmp/test-mad && cd /tmp/test-mad
   # After pushing to GitHub, verify the exact 1-command install:
   npx skills add unlinear-me/mad
   ```
   Verify all four outcomes:
   * `mad/SKILL.md`, `mad/assets/learner_progress.md`, and all 5 `mad/references/*.md` files install at **1-level depth** cleanly.
   * `evals/stress_tests.md` is **NOT** copied into the installed skill directory.
   * Manual symlink install (`ln -s /path/to/mad/.agents/skills/mad ~/.agents/skills/mad`) discovers cleanly without double-loading.
   * A fresh agent session writes state to `~/mad-learning/`, not the current project, and triggers `mad` on *"Teach me bond yields"* and does **NOT** trigger on *"Fix this Python syntax error."*
4. **Web UI Paste & Truncation Check:**
   Paste `web-ui/mad-prompt.md` verbatim into a Claude Project and a ChatGPT Project and confirm **zero character-limit truncation warnings**.
5. **Web Skill Upload Check:**
   Build the release file so that `mad/` is the only folder at its top level: `git archive --format=zip --prefix=mad/ -o mad.zip HEAD:.agents/skills/mad`. Upload it to Claude, and the unzipped folder to Gemini. In both, confirm that the skill is accepted, loads a reference file when it needs one, and on *"save for era"* prints the block instead of claiming it saved a file. If an app rejects it, change README Path A before release.
6. **Recheck the App Facts:**
   Upload rules, plan limits, and folder permissions in README Paths A to C were checked on 2026-12-20. Two of the three web routes in the earlier plan closed within one month, so check them again on release day.

---

## Step 5: Final Automated `v1.0.0` Release Gate Script

Run this all-in-one verification script from the repository root (`mad/`). **Every single check must print `[PASS]` before tagging `v1.0.0`:**

```bash
python3 - <<'EOF'
import json, os, re, subprocess, sys

failures = []
def check(cond, label, detail=""):
    if cond:
        print(f"[PASS] {label}" + (f" ({detail})" if detail else ""))
    else:
        print(f"[FAIL] {label}" + (f" — {detail}" if detail else ""))
        failures.append(label)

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

# 2. agentskills.io packaging isolation: evals/ at root, no orphaned templates/
check(not os.path.exists(".agents/skills/mad/evals"), "evals/ isolated outside .agents/skills/mad/")
check(not os.path.exists("templates"), "No orphaned root templates/ folder (bundled inside assets/)")

# 3. SKILL.md line budget & YAML frontmatter compliance (v1.0.0)
skill_text = open(".agents/skills/mad/SKILL.md", encoding="utf-8").read()
skill_lines = len(skill_text.splitlines())
check(skill_lines <= 320, "SKILL.md line budget <= 320 lines", f"{skill_lines} lines")
desc_m = re.search(r"^description:\s*(.+)$", skill_text, re.M)
desc_len = len(desc_m.group(1).strip()) if desc_m else 999
check(desc_len <= 200, "SKILL.md YAML description <= 200 chars", f"{desc_len} chars")
check(all(p in skill_text.split("---")[1].lower() for p in ("teach me", "help me learn", "do not use")), "SKILL.md description has positive and negative triggers")
check("license: MIT" in skill_text, "SKILL.md YAML license: MIT")
check('version: "1.0.0"' in skill_text, 'SKILL.md metadata version: "1.0.0"')

# 4. Web UI prompt strictly < 4,000 characters
web_len = len(open("web-ui/mad-prompt.md", encoding="utf-8").read())
check(web_len < 4000, "web-ui/mad-prompt.md < 4,000 chars", f"{web_len} chars")

# 5. Thin Cursor pointer (zero prompt duplication)
cursor_txt = open(".cursor/rules/mad.mdc", encoding="utf-8").read()
cursor_lines = len(cursor_txt.splitlines())
check(
    cursor_lines <= 15
    and ".agents/skills/mad/SKILL.md" in cursor_txt
    and ".agents/skills/mad/assets/learner_progress.md" in cursor_txt,
    ".cursor/rules/mad.mdc thin pointer <= 15 lines",
    f"{cursor_lines} lines",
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

# 7. Eval harness contains all 14 surgical tests + Baseline A/B Delta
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
check(not app_files, "Zero custom app/server code files in repo", str(app_files) if app_files else "clean")

# 9. Verify real GitHub repo & zero unresolved placeholders in README.md
readme_text = open("README.md", encoding="utf-8").read()
check("<your-github-username>" not in readme_text, "README.md has real GitHub username (zero placeholders left)")
check("npx skills add unlinear-me/mad" in readme_text, "README.md uses canonical npx skills add unlinear-me/mad")

# 10. Zero personal learner files tracked in git
if os.path.isdir(".git"):
    tracked = subprocess.check_output(["git", "ls-files", "learning/", "mad-learning/", "eval-learning/"]).decode().strip()
    check(not tracked, "No personal learner files tracked in git", tracked if tracked else "clean")

# 11. Anti-regression scan across SKILL.md and all 5 references/
prompt_files = [
    ".agents/skills/mad/SKILL.md",
    ".agents/skills/mad/references/recall-anki.md",
    ".agents/skills/mad/references/learning-log.md",
    ".agents/skills/mad/references/visuals.md",
    ".agents/skills/mad/references/filter.md",
    ".agents/skills/mad/references/apply.md",
]
# Standalone commands only: paths such as references/apply.md are required, not banned.
banned_patterns = r"(?<!\w)/(?:apply|review|quiz|filter)\b(?!\.)|3x–5x|Prefer Cloze Deletions|cdn\.jsdelivr|unpkg\.com|fonts\.googleapis|60% of turns|ankiconnect|anki mcp|notebooklm"
hits = []
for pf in prompt_files:
    txt = open(pf, encoding="utf-8").read()
    if re.search(banned_patterns, txt, re.I):
        hits.append(pf)
check("3x–5x" not in readme_text, "README.md makes no unmeasured speed claim")
check(not hits, "Zero anti-pattern regressions across SKILL.md & references/", str(hits) if hits else "clean")

# 12. The eval scorecard and the trial results are filled in and good enough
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
check(not low, "Every eval passed at least 4 of 5 runs", f"{len(low)} below the bar or missing: {low[:4]}" if low else "A, B, C and baseline")
for i, name, bar in ((1, "Frontier", 9.0), (2, "Fast/Mini", 8.0)):
    s = [float(m.group(1)) for r in rows.values() for m in [re.search(r"([\d.]+)/10", r[i])] if m]
    avg = sum(s) / len(s) if s else 0
    check(len(s) == 13 and avg >= bar, f"{name} LearnLM average >= {bar}", f"{avg:.1f} over {len(s)} tests")

def result(label):
    m = re.search(rf"^\| {re.escape(label)} \| `?(\d+)(?:/\d+)?`? \|", trial, re.M)
    return int(m.group(1)) if m else None
for label, ok in (("Cold recall, first attempt", lambda v: v >= 7), ("Planned sessions started", lambda v: v >= 16),
                  ("Sessions that ended without a save", lambda v: v == 0), ("Log verdicts you agree with", lambda v: v >= 9)):
    v = result(label)
    check(v is not None and ok(v), f"Trial: {label}", f"got {v}")
mad, plain = result("Comparison: ideas recalled, MAD"), result("Comparison: ideas recalled, plain AI")
check(mad is not None and plain is not None, "Trial: comparison recorded, good or bad", f"MAD {mad}, plain AI {plain}")
check("Real Sessions" not in readme_text, "README.md doesn't present examples as real sessions")

print("\n" + ("ALL RELEASE GATES PASSED — READY FOR v1.0.0!" if not failures else f"{len(failures)} GATE(S) FAILED: {failures}"))
sys.exit(1 if failures else 0)
EOF
```

---

## Step 6: Tag & Publish `v1.0.0`

Once Step 5 prints **`ALL RELEASE GATES PASSED — READY FOR v1.0.0!`**, commit, tag, and publish cleanly:

```bash
git status
git add .
git commit -m "feat: Master Anything Deeply v1.0.0 — 6-mode mastery, Markdown FIRe, Learning Log & zero-CDN HTML toys"
git tag -a v1.0.0 -m "Master Anything Deeply v1.0.0 — Universal Mastery & Hierarchical Memory Engine"
git push origin master --tags
git archive --format=zip --prefix=mad/ -o mad.zip HEAD:.agents/skills/mad   # attach this to the release
```

### Suggested GitHub Release Notes (`v1.0.0`)
```markdown
## Master Anything Deeply v1.0.0

Turn any AI into a personal mastery engine - build deep intuition and lock it into long-term memory without feeling like homework. Works across Claude Code, Antigravity CLI, Codex, Cursor, DeepSeek Harness, and Claude, Gemini, and ChatGPT on the web.

### Highlights
- **Universal 6-Mode Auto-Router:** Adapts natively across *Conceptual*, *Procedural*, *Perceptual/Taste*, *Physical/Motor* (Offline Field Missions + sensory self-checks), *Declarative*, and *Interpersonal/Live Decision* (skeptical 2–3 turn roleplay + Freeze-Frame + Rewind), paired with Multimodal photo critique and Milestone 3–4 **"Leave the Chat" Directness Gates**.
- **Zero-Code Markdown FIRe:** Unified hierarchical memory table (`~/mad-learning/<topic-slug>.md`, bundled template in `assets/learner_progress.md`) with Trickle-Down Credit that postpones but never proves, Early-Review Discount, Upward Penalty Propagation (`⚠️`), 4-Box archival graduation (`Permanent Vault`), `Deferred Extract Queue`, `[Src:]` anchors, and Zero-Guilt Return Triage.
- **An Open Record You Can Check:** Every question, its answer key (written before you were asked), and your own words go into a plain log file you own. Nothing counts as proven until you recall it yourself on a later day.
- **Ready for era:** When the era desktop app ships its MAD link, it can schedule your reviews, ask them with the AI off, and send what you miss back to MAD. One-way Anki `.txt` export is available on request.
- **Smooth-as-Butter Micro-Constructive Rhythm:** Beats both homework essays and passive multiple-choice clicking via Brain-First Polarity, 35/50/15 Micro-Constructive rotation, Conversational Uptake, Sweller's Expertise Reversal Switch (`Novice -> Fluent`), Competence Recovery, and Curiosity Cliffhangers.
- **Zero-CDN Explorable HTML Intuition Toys (`/mad visual`):** *Place Your Bets* toys that lock the controls until you predict the outcome + optional `Prev/Next` Step Reveal + `@media print` 1-page PDF export + clean Mermaid/80-char ASCII fallback.
- **Tested** *(replace with your recorded numbers before publishing)*: Verified **14/14 PASS** across Frontier and Fast/Mini models on the LearnLM-graded multi-domain suite (5 runs per test, with **6/6 blind-graded Baseline A/B Uplift** over the same model without the skill) + 21 days of live use by one person, who recalled `__/8` ideas cold. A first comparison gave MAD `__/8` and plain AI `__/8`, which is too small to prove anything.

### Quick Install
```bash
npx skills add unlinear-me/mad
```
On the web, upload the attached `mad.zip` to Claude, or its unzipped folder to Gemini. Where you can't upload a skill, paste [`web-ui/mad-prompt.md`](web-ui/mad-prompt.md) (`< 4,000` chars) into a ChatGPT or Claude Project.
```

---

## Step 7: Post-Release Maintenance Guardrails (`v1.x` Permanent Laws)

To protect **Master Anything Deeply** from feature creep and prompt bloat after launch, enforce these six permanent repository laws on every future PR:

1. **The 320-Line Ceiling:** Never let `.agents/skills/mad/SKILL.md` exceed 320 lines—every proposed rule must prove measurable uplift over baseline on `evals/stress_tests.md` (1-In, 1-Out).
2. **The 4-Shortcut Ceiling:** Natural language stays primary; never add a 5th shortcut—route new workflows through natural phrasing and existing `references/`.
3. **The Zero-Server & Zero-CDN Rule:** Reject any PR introducing custom backends, databases, external JS/CSS CDNs inside HTML toys, or duplicated IDE prompt copies.
4. **The `< 4,000`-Char Web UI Rule:** Every change to `SKILL.md` that alters core behavior must stay distilled inside `web-ui/mad-prompt.md` strictly under 4,000 characters.
5. **Cross-Model & Baseline Proof Required:** Any pedagogical edit must preserve **14/14 PASS** on *both* a Frontier model and a Fast/Mini model, plus **6/6 Baseline A/B Uplift**, before merging.
6. **The era Contract:** A change to the Learning Log or `era/` file formats needs the matching change in era's contract, and a higher `v` if an existing field changes meaning. MAD must keep working with no era installed.

---

## Phase 7 & Final `v1.0.0` Release Checklist

- [ ] Completed **21-day cross-domain dogfooding** across Track A (Conceptual/Procedural) and Track B (Perceptual/Physical/Interpersonal), including Day 7 **Directness Gate**, Day 10 **Multimodal Photo Critique + Log Audit**, Day 13 `>7`-day **Zero-Guilt Return Triage**, and Day 20 **Box 3 cold recall**.
- [ ] Achieved all 6 quantitative dogfooding thresholds (at least 16 of 18 planned sessions started, 100% clean records, $\ge 85\%$ Day-20/21 cold recall, zero skipped `/mad save` sessions, zero context-rot drift).
- [ ] Ran the Step 1A comparison with plain AI and recorded both scores in `evals/stress_tests.md`, Section 7.
- [ ] Completed the **Surgical Prompt-Pruning Pass** (1-In, 1-Out) and confirmed **14/14 Binary PASS** (Frontier & Fast/Mini) + **6/6 Baseline A/B Uplift** still hold in `evals/stress_tests.md`.
- [ ] Verified all repository references and install commands use `unlinear-me/mad` (`npx skills add unlinear-me/mad`) with zero unresolved placeholders, and verified zero personal `mad-learning/` files are tracked in git.
- [ ] Passed the **Cold-Install & 1-Level-Depth Discovery Smoke Test** (`npx skills add` + symlink verification) and confirmed zero truncation in Web UI paste checks.
- [ ] Automated Step 5 Release Gate script exited `0`, with the scorecard and trial results filled in (**ALL RELEASE GATES PASSED — READY FOR v1.0.0!**).
- [ ] Committed, tagged **`v1.0.0`**, and published GitHub Release notes.
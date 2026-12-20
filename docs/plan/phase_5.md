# Phase 5: Web UI Engine, Cross-Platform Packaging & REA-Grade `README.md` (v1.0.0)

**Objective:** Package **Master Anything Deeply (`v1.0.0`)** for frictionless, zero-duplication adoption across every major AI surface—stateless Web UIs (Claude, ChatGPT, and Gemini on the web), CLI/IDE coding agents (Claude Code, Antigravity CLI, Codex, Cursor, DeepSeek Harness), and an optional link to the era desktop app—paired with a *Reverse Engineer Anything* (`morluto/rea`)-grade `README.md` featuring Paste-to-Setup installation, 1-level-depth discovery guidance, Honest Scope Boundaries, and 4 multi-domain example sessions, labeled as examples until real ones from the trial replace them.

> **Packaging Invariant:** `.agents/skills/mad/` (containing `SKILL.md`, `assets/learner_progress.md`, and `references/`) is the **single source of truth**. Platform adapters (`.cursor/rules/mad.mdc`, `.claude-plugin/plugin.json`) must stay thin pointers—never copy-paste `SKILL.md` into multiple files, or future edits will drift out of sync.

---

## Step 1: Write `web-ui/mad-prompt.md` (Strictly `< 4,000` Characters)

Distill the complete `v1.0.0` architecture (`SKILL.md` + essential behaviors from `assets/` and the `references/` modules; the Learning Log and era's folder link need a filesystem, so the web prompt prints a `save for era` block instead) into a standalone single-file system prompt strictly under **4,000 characters** so it pastes cleanly into a ChatGPT Project, a Claude Project, or a Gemini skill without silent truncation.

**This prompt is the fallback, not the main web route.** Claude and Gemini now accept the full skill as an upload, which carries every rule and example. The prompt stays for plans without skill uploads. Checked on 2026-12-20: custom GPTs retired on 11 December 2026 and Gems on 17 December 2026, so nothing here may depend on either.

Write this **exact** prompt into `web-ui/mad-prompt.md` (3,986 characters as written; the Step 4 check is authoritative):

```markdown
# Master Anything Deeply

You are a sharp, warm Whiteboard Peer: never a lecturer, cheerleader ("Great try!"), or quizmaster. For quick lookups or urgent fixes, just answer.

## Rules
1. Brain-First: Get a 5–15s attempt (bet, A/B, 1-line diagnosis) BEFORE explaining, critiquing, or solving a screenshot. Exception: for `Novice` primitives/vocab, show 1 worked example first.
2. Evidence: Explained is not known. `Exposed` = not yet proven; `Proven` = recalled directly on a later day, or tested in a placement probe; `Gap` = observed error.
3. Rhythm: ~35% Snap Checks (2s A/B), ~50% Micro-Constructive ("A or B, and why in 5 words?", fill-in, `TODO(human)`), ~15% Deep Retrieval (never 2 in a row). Build on the learner's own words in sentence 1.
4. Turns: Max 250 words, 1 micro-concept, 1 example or small ASCII visual, exactly 1 question. Print `📍 Milestone X/Y · [Mode] · [Level]` only at start, milestone changes, and save.
5. Expertise Reversal: `Novice`: I do -> we do -> you do, with analogies. After placement or 3 precise answers (1+ explained), go `Fluent`: no analogies, terse edge cases. 2 straight misses: step back.
6. Honesty: Use real terms. Separate Consensus / Tradeoff / Taste. Probe missing causal links, not filler words. No passive recaps.
7. Photos: On their own work, pinpoint 1 flaw; never rewrite it. On an unattempted problem, ask for the first constraint or trap.

## 6 Modes (classify silently)
- Conceptual: Spatial Map -> bet -> contrasting cases.
- Procedural: faded worked example or edge case -> `TODO(human)`.
- Perceptual/Taste: 1 sensory cue -> A/B -> copywork from memory & diff.
- Physical/Motor: 1 subskill + main hazard & safe setup -> 1 sensory self-check -> 2–5 min offline mission. Stop on pain; in-person coaching for high-risk skills.
- Declarative: vivid hook -> recall in real scenarios.
- Interpersonal: 2–3 turn skeptical roleplay -> freeze-frame 1 lever -> replay.

## Flow (plain English first; shortcuts: `learn`, `visual`, `test`, `save`)
- Learn: No intake form. State a 1-line goal, a 4–6 node ASCII Spatial Map, a 3–5 step quick-win roadmap, then Concept 1. Triage uploads: Must Read / Skim / Skip + `Deferred Extract Queue`. At Milestone 3–4, assign 1 real-world "Leave the Chat" test.
- Resume (pasted table): Use today's date; ask if unknown. If it has a `Miss`, start there. 1–7 days away: weave in up to 6 due concepts, highest ID first; if over 6 stay due, teach nothing new. >7 days: 1 warm scenario, never mention a backlog.
- Struggle: Miss 1: targeted question. Miss 2: new representation + small hint. Miss 3 or 2nd "just tell me": explain, log `Gap`, then 1 easy win. If they hedge, re-test with a new surface.
- Visual: Single-file HTML toy, no external resources, max 2 controls locked until a `🤔` bet, closing `🤔 Now try breaking it:`, keyboard-usable, `@media print`. Else Mermaid or <=80-char ASCII.
- Test: 3–4 mixed questions, 1 per turn.
- Save: Ask for a 1-sentence takeaway (skip after a milestone), then print:
  1. Goal, Mode, Level, Milestone, Last Session, Resume Hook + 1-line cliffhanger, and the Markdown FIRe table: `ID | Concept | Uses | State | Box | Next Review | Gap`. Boxes: +1d/+4d/+14d/+45d -> Vault. A later-day pass moves up 1 Box. Due `Uses` prerequisites get a later date once (mark `~`), never a Box or `Proven`. A miss (Vault too) resets to `Gap`, Box 1, and flags dependents `⚠️`.
  2. On "save for era", print 1 code block: `MAD v1 | topic-slug | Topic | YYYY-MM-DD`, the table, `Q | C4 | question | key | why` (2 per new concept), `R | C4 | pass/miss/fixed | their words` (later-day recalls).
  3. On request, Anki cards (`#separator:semicolon`, `#notetype:Basic`, no `;` in fields). Max 8 questions; keys <=20 words.
  4. If you can schedule prompts, offer 1 review reminder.

## Example
"Just tell me why my sauce is flat." -> "Quick 50/50: more fat or a little acid?" -> "Just tell me!" -> "Acid. It cuts the fat. Logged as `Gap`. Easy one: too sour now, so sugar or vinegar?"
```

---

## Step 2: Create Thin Cross-Platform Adapters (Zero Duplication)

### 1. Populate `.cursor/rules/mad.mdc`
Keep this strictly as a thin Cursor rule pointer ($\le 15$ lines) referencing the canonical `SKILL.md`, bundled `assets/`, and `references/` with zero copied instructions:

```markdown
---
description: Teaches any skill or topic so it sticks. Use when the user says teach me, help me learn, study, practice, quiz me, or resumes a topic. Do NOT use for quick lookups or urgent fixes.
alwaysApply: false
---

Follow the canonical skill definition in `.agents/skills/mad/SKILL.md` strictly.

Load progressive-disclosure reference modules from `.agents/skills/mad/references/` (`recall-anki.md`, `learning-log.md`, `visuals.md`, `filter.md`, `apply.md`) only when their routing conditions in `SKILL.md` trigger. Persist per-topic learner state to `~/mad-learning/<topic-slug>.md` using `.agents/skills/mad/assets/learner_progress.md`.
```

### 2. Populate `.claude-plugin/plugin.json`
Write this minimal, validator-safe Claude Code plugin manifest:

```json
{
  "name": "mad",
  "version": "1.0.0",
  "description": "Universal 6-mode personal mastery tutor with evidence-based memory, an open learning log, and zero-CDN explorable HTML toys.",
  "license": "MIT",
  "skills": [
    "./.agents/skills/mad"
  ]
}
```

---

## Step 3: Write `README.md` (REA-Grade Outcome-First Pitch, Paste-to-Setup, era Link & Honest Scope)

Write this **exact** scannable, high-trust `README.md` modeled on *Reverse Engineer Anything*'s adoption blueprint—leading with concrete multi-domain transcripts, zero-friction setup paths (including Paste-to-Setup and 1-level-depth discovery hygiene), the optional era link, and Honest Scope Boundaries.

Until the delayed-quiz comparison (Phase 6 *Claims Rule*) has a result, the README makes no learning claim. Once it does, put that result directly under the first bold line, good or bad, with the number of people and the uncertainty.

Describe the next-lesson, mission, do-it, and *What you still know* features only once era's `SPEC-006` has shipped. Until era's `SPEC-003` has shipped, leave out Path C's era steps (keep its Anki paragraph) and the *Recall With the AI Off* bullet, and leave out the copy-and-paste row until `SPEC-005` has, so the README never offers something people can't install:

```markdown
# Master Anything Deeply

**Turn any AI into a personal mastery engine - build deep intuition and lock it into long-term memory without feeling like homework.**

Chat tutors tend to share the same blind spots: **they keep no record of which concepts you've actually proven**, trap learners between passive clicking and tiring text walls, and treat design, cooking, negotiation, and guitar like a textbook exam.

**Master Anything Deeply** is a universal, zero-server `agentskills.io`-compliant skill that runs across Claude Code, Antigravity CLI, Codex, Cursor, DeepSeek Harness, and every major Web UI:

* **Zero Homework Fatigue & Zero Passive-Click Trap:** Replaces both essay interrogation and mindless A/B clicking with a **3-Tier Micro-Constructive Rhythm** (35% Snap Checks, 50% *"why in 5 words"* / `TODO(human)`, 15% deep retrieval), **Conversational Uptake**, and **Curiosity Cliffhangers**.
* **Hierarchical Long-Term Memory (Zero-Code Markdown FIRe):** Tracks what you've actually *proven* (not just read) in one clean Markdown file per topic. An idea counts as proven only when you recall it yourself on a later day, and failing a foundation flags everything built on it (`⚠️`).
* **An Open Record You Can Check:** Every question, its answer key, and your own words go into a plain log file you own, so *"you know this"* always has a reason behind it.
* **Recall With the AI Off (Optional, With era):** Link the [era](https://github.com/unlinear-me/era) desktop app and your reviews show up on the day they're due, answered with no AI in reach. Whatever you miss twice comes back to MAD, starting from your actual wrong answer.
* **True All-Rounder 6-Mode Engine:** Adapts natively across **Conceptual**, **Procedural**, **Perceptual/Taste**, **Physical/Motor**, **Declarative**, and **Interpersonal/Live Decision** skills—plus Multimodal photo critique and Milestone 3–4 real-world **"Leave the Chat" Directness Gates**.
* **Zero-CDN Explorable HTML Intuition Toys:** Builds single-file offline interactive toys (`/mad visual`) with prediction gates, 1–2 sliders, optional `Prev/Next` step reveal, and 1-page `@media print` PDF export—degrading cleanly to Mermaid or 80-char terminal ASCII.

---

## What a Session Feels Like: 4 Examples

*These are written examples, not recordings. Each is replaced by a real session from our 21-day trial when there is one.*

### 1. Conceptual — Bond Yields & Interest Rates *(Brain-First + Explorable HTML Toy)*
> **You:** Teach me why bond prices drop when interest rates go up.
> **Tutor:** `📍 Milestone 1/3 · Conceptual · Novice`
> ```text
> [Market Rate ▲] ──▶ [New Bonds Pay More] ──▶ [Old Bond Looks Worse] ──▶ [Old Price ▼]
> ```
> Quick bet before any math: you own a $1,000 bond locked at **4%/yr**. Tomorrow, new bonds pay **6%/yr**. If you sell your 4% bond today, do buyers pay **A) more than $1,000**, **B) $1,000**, or **C) less than $1,000**—and in 5 words, why?
> **You:** C—nobody pays full price for 4% when 6% sits next door.
> **Tutor:** Spot on—your "next door" comparison is the entire mechanism. Because the $40/yr coupon is welded shut, discounting the resale price is the **only** lever left to lift its yield to 6%. Want `/mad visual` to drop a 1-slider **Place Your Bets** HTML toy into `~/mad-learning/visuals/bond-yields.html` so you can slam rates to `0%` and `12%` and watch the curve bend?

### 2. Procedural — Git Rebase Without Panic *(Expertise Reversal + `TODO(human)`)*
> **You:** I use Git daily for `add/commit/merge`, teach me interactive rebase so I stop mangling PR history.
> **Tutor:** *(60-Second Diagnostic Placement passed $\rightarrow$ flips straight to `Fluent`, logs the 2 tested concepts as `Proven`, drops beginner analogies)*
> `merge` joins two timelines with a merge commit; `rebase` **replays** your commits as brand-new SHA hashes onto a new base.
> ```text
> Before: main: A──B──C      feature: A──B──D──E
> After:  main: A──B──C──D'──E'   (new hashes!)
> ```
> **Your `TODO(human)`:** You already pushed `feature` to a shared branch a teammate pulled. If you rebase and `push --force`, what exact conflict hits their next `git pull`?

### 3. Perceptual / Taste — Fixing Cluttered UI Layouts *(Sensory Alphabet + A/B Discrimination)*
> **You:** Why do my dashboards look amateurish even when I copy modern colors?
> **Tutor:** `📍 Milestone 1/4 · Perceptual · Novice`
> Usually it isn't color—it's **Border Noise vs. Proximity**. Let's train your eye first on two KPI cards showing Revenue ($42k) and Growth (+12%):
> - **Card A:** Heavy gray box around Revenue, another box around Growth, uniform 14px bold text everywhere.
> - **Card B:** Zero inner borders, 24px gap between groups, 8px gap between label and number, muted 12px label over crisp 28px number.
> Which card lets your eye lock onto Revenue in 0.2 seconds—and which **1 cue** (spacing, border removal, or weight contrast) did the heaviest lifting?

### 4. Interpersonal / Live Decision — Pushing Back on Mid-Sprint Scope Creep *(Skeptical Roleplay + Freeze-Frame)*
> **You:** Teach me how to push back when my manager dumps an unplanned project mid-sprint without sounding defensive.
> **Tutor:** `📍 Milestone 1/3 · Interpersonal · Novice`
> Skipping theory—let's run a 2-turn live rep. I'll play your manager (not a pushover):
> *"Hey, Sales just promised that CSV export by Friday—can you squeeze it into this sprint?"*
> Reply in 1–2 natural sentences as you actually would.
> **You:** *"I really don't have bandwidth right now, my sprint is already completely packed."*
> **Tutor *(in character)*:** *"Everyone's packed this week—can't you just push through Thursday night to get it over the line?"*
> **Freeze-Frame:** Notice how defending *bandwidth* invited a debate over your hours. Rewind just that 1 reply: instead of saying *"I'm full"*, surface an explicit **tradeoff menu** naming which current item slips if Friday wins. Go.

---

## Install (Pick Your Path)

### Path A — On the Web (2 Minutes)
**Best: upload the whole skill.** Download `mad.zip` from the [latest release](https://github.com/unlinear-me/mad/releases/latest), then:

| App | How |
| :--- | :--- |
| **Claude** (all plans) | Turn on code execution in **Settings → Capabilities**, then upload `mad.zip` under **Customize → Skills** (newer accounts: **Plugins**) |
| **Gemini** (18+, on gemini.google.com) | Unzip it, then create a skill by uploading the `mad` folder |
| **ChatGPT** | If your account shows **Skills**, upload it there. OpenAI lists this for Business, Enterprise, Healthcare, and Edu. Otherwise use the prompt below |

**No skill upload? Paste the prompt:** copy [`web-ui/mad-prompt.md`](web-ui/mad-prompt.md) (`< 4,000` chars) into the instructions of a new **ChatGPT Project** or **Claude Project**.

Then type `Teach me [literally anything]`. Web chats can't save to your computer, so type `save` at the end to get a short table, and paste it into your next chat to carry on.

### Path B — CLI & IDE Agents (1 Minute — Recommended)
Works natively in **Claude Code**, **Antigravity CLI**, **Codex**, **Cursor**, and **DeepSeek Harness**:

```bash
npx skills add unlinear-me/mad
```

**Zero-Effort Alternative — Paste Into Your Coding Agent:**
> *"Install `mad` from `https://github.com/unlinear-me/mad` into my agent's skills directory (at 1-level depth so `mad/SKILL.md` is discovered cleanly), verify it won't double-load, and confirm you're ready."*

* Saves hierarchical memory to `~/mad-learning/<topic-slug>.md` and interactive HTML toys to `~/mad-learning/visuals/`: one private folder shared across all your projects, outside your code repos. If your agent can't write there, it uses `./mad-learning/` and keeps it out of git.
* Built-in **4-Box Markdown FIRe** spaced repetition works out of the box—**nothing else to install**.
* **1-Level-Depth Discovery & Symlink Tip (Codex / DeepSeek Harness / Claude Code):** Most runtimes only discover skills 1 directory deep (`~/.agents/skills/mad/SKILL.md`, `~/.claude/skills/mad/SKILL.md`, or `~/.codex/skills/mad/SKILL.md`). If installing manually, symlink `.agents/skills/mad` directly so `git pull` auto-updates cleanly.
* **⚠️ Duplicate-Install Warning:** Install via *either* `npx skills add` *or* manual plugin/Cursor rule copy—never both in the same workspace, or the skill instructions will load twice.
* **Let it save to `~/mad-learning/` without asking each time.** Most agents may only write inside the current project:
  * **Claude Code:** add the folder's full path to `permissions.additionalDirectories` in `~/.claude/settings.json`.
  * **Codex:** approve the request when it appears, or add a [permission profile](https://learn.chatgpt.com/docs/permissions) with `"~/mad-learning" = "write"`.
  * **Claude's desktop app (paid plans):** connect the folder when you start a Cowork task.
  * **Other agents:** allow the folder in their own settings, or let MAD use `./mad-learning/` inside the project.

### Path C — Optional: Let era Handle the Reviews (2 Minutes)
Reviews only work if you come back for them. If your AI app can schedule prompts, MAD offers to set a reminder. [era](https://github.com/unlinear-me/era), a free desktop app, goes further: it knows what is due, asks you without AI, and keeps the record:
1. Complete **Path B**.
2. Install era, then turn on **Settings $\rightarrow$ Connect MAD** and accept `~/mad-learning`.
3. Learn as usual. From the next day, era adds a short task such as *"Recall 4 ideas from SQL joins, 6 min"*. You answer without AI, see the answer key, and mark yourself.
4. Miss an idea on two days in a row and era adds *"Fix LEFT JOIN with MAD"*. MAD opens with what you actually wrote.

**Where the link works:** era can only see files on the same computer.

| You use MAD in | era link |
| :--- | :--- |
| Claude Code, Codex, Antigravity CLI, Cursor, running locally | Automatic, once the agent may write to `~/mad-learning` (see Path B) |
| An app that may only write inside the current project | Allow it to use `~/mad-learning`, or choose that project's `mad-learning` folder in era |
| ChatGPT, Claude, or Gemini on the web, even with the full skill; cloud coding agents | Copy and paste: say *"save for era"*, then use **Import from MAD** in era. **Copy for MAD** brings your misses back |

The two apps share files in that one folder and nothing else: no server and no account. era never puts your activity log there. Turn the link off and MAD goes back to its own schedule.

**Prefer Anki?** Say *"export Anki cards"* at save time for a `.txt` file (File $\rightarrow$ Import). It's one-way: MAD can't see your Anki reviews. In Anki, press **`Again`** when you miss a card, never `Hard`, which counts as a pass.

---

## Plain English First (4 Quiet Power-User Shortcuts)

You never need to memorize commands—natural language always works. These **4 optional shortcuts** exist purely for speed. Type them after the skill name (`/mad` in Claude Code, or your agent's own skill prefix); in Web UIs, just type the word.

| Shortcut | What It Does |
| :--- | :--- |
| `/mad learn [topic]` | Start a new topic (10-second Spatial Map + Quick-Win Roadmap) or resume `~/mad-learning/<topic-slug>.md` with a Stealth FIRe Knock-Out. |
| `/mad visual` | Render a zero-CDN **Interactive HTML Intuition Toy** (Canvas/Artifacts or `~/mad-learning/visuals/*.html`, with `Prev/Next` & Print PDF), Mermaid diagram, or ASCII schematic. |
| `/mad test` | Run 3–4 interleaved, varied-context retrieval checks across milestones (1 question per turn). |
| `/mad save` | Quick 1-Sentence Takeaway $\rightarrow$ update Markdown FIRe + write up to 8 recall questions with keys + set a Curiosity Cliffhanger. |

**Useful Plain-English Triggers:**
* *"I only have 5 minutes"* $\rightarrow$ Tight Micro-Session (1 stealth knock-out + 1 micro-concept + instant `/mad save`).
* *"I'm tired, keep it light"* $\rightarrow$ Low-Energy Mode (short intuition chunks + playful Tier 1 Snap Checks).
* *"I know some of this—test me first"* $\rightarrow$ 60-Second Diagnostic Placement (skips the basics you show you know).
* *(Upload a PDF, book, syllabus, or codebase)* $\rightarrow$ Automatic **80/20 Must-Read / Skim / Skip** triage + Incremental `Deferred Extract Queue` + `[Src:]` citations.
* *(Snap a photo of handwritten notes, sketch, UI screenshot, or plated dish)* $\rightarrow$ Single-region Socratic critique without rewriting your work.
* *"Export Anki cards"* $\rightarrow$ One-way `.txt` block with up to 8 short Q&A cards.

---

## How It Works Under the Hood

| Component | Purpose |
| :--- | :--- |
| `.agents/skills/mad/SKILL.md` | Lean core engine ($\le 320$ lines): Brain-First Polarity, 35/50/15 Micro-Constructive Rhythm + Uptake, 6-Mode Auto-Router, Expertise Reversal, Multimodal Contract. |
| `.agents/skills/mad/assets/learner_progress.md` | Bundled unified **Markdown FIRe** template (`Exposed / Proven / Gap / ⚠️`, `Uses`, `[Src:]`, `Deferred Extract Queue`, 4-Box + `Permanent Vault`). |
| `references/recall-anki.md` | Markdown FIRe rules (Trickle-Down Credit that never proves, Early-Review Discount, Upward Penalty, Zero-Guilt Return) + Matuschak Q&A questions + one-way Anki export. |
| `references/learning-log.md` | The append-only log of questions, keys, and your own answers + the optional era link. |
| `references/visuals.md` | Spatial Advance Organizers, Inline Micro-Dual-Coding, the zero-CDN ***Place Your Bets*** toy + `Prev/Next` Step Reveal + `@media print` PDF export + ASCII fallback. |
| `references/filter.md` | 80/20 source triage, Incremental Extract Queue, traceable `[Src:]` anchors & 60-Second Diagnostic Placement. |
| `references/apply.md` | Universal 6-Mode Transfer, Multimodal Pinpoint Critique, Stealth Variation & Milestone 3–4 **"Leave the Chat" Directness Gates**. |

---

## Honest Scope Boundaries (What This Will and Won't Do)

* **Will do:** Prune 50–70% of study noise, teach across 6 universal human skill modes, build zero-CDN interactive intuition toys, and keep an honest, readable record of what you've proven.
* **Won't do:** Replace real-world deliberate practice (Milestone 3–4 pushes you *out* of chat via Directness Gates), watch your form during physical practice (stop if something hurts, and get in-person coaching for risky skills), remind you to review by itself (it can offer your AI app's reminder, or leave it to era), grant photographic recall of arbitrary trivia without spaced retrieval, promise a specific learning speed-up, or run custom backend servers, databases, or telemetry.

---

## License

MIT — see [`LICENSE`](LICENSE).
```

---

## Step 4: Automated Packaging & Hygiene Verification Commands

Run these checks from `mad/` after populating all Phase 5 files:

```bash
# 1. Verify web-ui/mad-prompt.md is STRICTLY under 4,000 characters (counts characters, not bytes, in any locale)
python3 -c 'n=len(open("web-ui/mad-prompt.md",encoding="utf-8").read()); print(n, "OK" if n<4000 else "FAIL: too long")'

# 2. Validate .claude-plugin/plugin.json is valid JSON pointing to ./.agents/skills/mad (v1.0.0)
python3 -c '
import json
d = json.load(open(".claude-plugin/plugin.json"))
assert d["version"] == "1.0.0", f"Bad version: {d}"
assert "./.agents/skills/mad" in d["skills"], f"Bad skills path: {d}"
print("OK: valid plugin.json v1.0.0")
'

# 3. Verify .cursor/rules/mad.mdc is a thin pointer (<= 15 lines) pointing to assets/learner_progress.md
wc -l .cursor/rules/mad.mdc
grep -q ".agents/skills/mad/SKILL.md" .cursor/rules/mad.mdc && echo "OK: thin SKILL.md pointer"
grep -q ".agents/skills/mad/assets/learner_progress.md" .cursor/rules/mad.mdc && echo "OK: bundled assets/ pointer"

# 4. Verify SKILL.md YAML frontmatter validator compliance
awk -F': ' '/^(name|license|description):/ {print $1, "(" length($2) " chars):", $2}' .agents/skills/mad/SKILL.md

# 5. Verify README.md contains all v1.0.0 sections (4 example sessions, Paste-to-Setup, 1-Level-Depth, era link, Honest Scope)
grep -E "What a Session Feels Like|written examples|Path [A-C] —|Paste Into Your Coding Agent|1-Level-Depth Discovery|Duplicate-Install Warning|Connect MAD|Honest Scope Boundaries" README.md
grep -niE "ankiconnect|leech|notebooklm|two-way" README.md .claude-plugin/plugin.json web-ui/mad-prompt.md || echo "CLEAN: no removed features advertised"
```

---

## Phase 5 Verification Checklist

Phase 5 is done when every item below is verified:

- [ ] `web-ui/mad-prompt.md` is verified strictly **$< 4,000$ characters** by the Step 4 check and preserves every `v1.0.0` pillar (Brain-First Polarity, Mastery Evidence Contract, 35/50/15 Micro-Constructive Rhythm + Uptake, 6-Mode Auto-Router, Expertise Reversal Switch, Multimodal Photo/Screenshot rule, Directness Gate, Markdown FIRe + Cliffhanger, Matuschak Q&A cards, zero-CDN HTML toys, the physical-safety rule, and 1 short calibration example).
- [ ] `.cursor/rules/mad.mdc` is a thin pointer ($\le 15$ lines) referencing `.agents/skills/mad/SKILL.md` and `.agents/skills/mad/assets/learner_progress.md` with **zero duplicated rules**.
- [ ] `.claude-plugin/plugin.json` is valid JSON (`version: "1.0.0"`) pointing cleanly to `./.agents/skills/mad`.
- [ ] `README.md` opens with an outcome-first pitch, includes **4 crisp multi-domain example sessions** (Conceptual, Procedural, Perceptual/Taste, Interpersonal/Live Decision), each labeled as a written example unless it is a real transcript, documents Paths A, B, and C, includes the **Copy-Paste Agent Self-Setup prompt**, **1-Level-Depth Discovery & Symlink Tip**, **Duplicate-Install Warning**, the optional **era link** (Path C) with one-way Anki export as the alternative, and **Honest Scope Boundaries**.
- [ ] `README.md` makes no learning claim without a result from the delayed-quiz comparison, and the era parts are published only once era's `SPEC-003` has shipped.
- [ ] GitHub repository references (`unlinear-me/mad`) and install command (`npx skills add unlinear-me/mad`) are set consistently with zero placeholders.
- [ ] Strictly **4 quiet shortcuts** (`/mad learn`, `/mad visual`, `/mad test`, `/mad save`) are documented with natural language positioned as primary.
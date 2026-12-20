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

# Reference: Hierarchical Memory (Markdown FIRe), Matuschak Questions & Micro-Save

Load this module when: resuming an existing topic, updating `~/mad-learning/<topic-slug>.md`, running `/mad test` or `/mad save`, or exporting cards to Anki. With a filesystem, also load `references/learning-log.md`.

**If era is linked** (`references/learning-log.md`, Section 2), era keeps every Box and date. Skip the interval and date rules in 1A, 1C, 1D, and 2B, and keep only `State`, `⚠️`, and `Gap / Trap` up to date.

---

## 1. The Markdown FIRe Engine (Zero-Code Hierarchical Spaced Repetition)

All active memory state lives in one unified table inside `~/mad-learning/<topic-slug>.md` (following `assets/learner_progress.md`):
`| ID | Concept & 1-Line Mental Model | Uses | State | Box | Next Review | Gap / Trap |`

### A. 4-Box Intervals, Archival Graduation & Early-Review Discount
| Current Box | Clean Direct Delayed Recall | Next Interval | Eligibility Window* |
| :---: | :--- | :---: | :--- |
| **Box 1** | Promote $\rightarrow$ Box 2 | `+4 days` | Today $\ge$ `Next Review` (never same-day) |
| **Box 2** | Promote $\rightarrow$ Box 3 | `+14 days` | `Next Review` is overdue or $\le 2$ days away |
| **Box 3** | Promote $\rightarrow$ Box 4 | `+45 days` | `Next Review` is overdue or $\le 7$ days away |
| **Box 4** | **Graduate $\rightarrow$ `Permanent Vault`** | *Graduated* | `Next Review` is overdue or $\le 22$ days away |

*\*Early-Review Discount (Anti-Cramming Guard):* Per Bjork's New Theory of Disuse, long-term storage strength grows most when retrieval strength has dipped—not while the idea is still fresh. **Never** promote a concept's Box or postpone its date on the same day it was learned/reviewed, or when its `Next Review` falls outside the Eligibility Window above.

### B. Epistemic State Transitions (Mastery Evidence Contract)
1. **Day-1 Exposure:** Newly taught concepts enter as `State: Exposed`, `Box: 1`, `Next Review: Tomorrow (+1d)`. Never mark a Day-1 concept `Proven` (*exception:* a concept **directly tested and passed** in a 60-Second Diagnostic Placement enters as `Proven`, `Box: 2`, `+4d`; skipped but untested basics enter as `Exposed`, `Box: 1`).
2. **Delayed Promotion (`Exposed` $\rightarrow$ `Proven`):** Only when a concept is retrieved cleanly or applied unassisted **by a direct question about it on a later day** than it was last taught or reviewed, flip `State` to `Proven` and advance `Box` by +1. Three right answers in a row today still leave it `Exposed`.
3. **Failure / Misconception (`Gap`):** If the learner misses a review, reverses a causal link, or hits the 3-attempt ceiling:
   - Set `State: Gap`, reset `Box: 1`, set `Next Review: Tomorrow (+1d)`, and record the *exact* misconception in `Gap / Trap` (3–8 words). If the same `(concept, mistake)` recurs, update/re-open the existing row instead of duplicating it.
   - Clear `Gap` $\rightarrow$ `Proven` only after a clean, unassisted, varied-context retrieval on a future day.
4. **Archival Compression (Context-Rot Guard):** When a concept passes `Box 4 (+45d)`, delete its active table row and append `ID (Concept Name; Uses IDs; checked YYYY-MM-DD)` to `## Permanent Vault (Graduated Concepts)`. Never reuse retired IDs so `Uses` links stay intact forever. Log only the **load-bearing 20% skeleton**. A table has no fixed limit, because a concept needs at least 64 days to reach the Vault: never drop or hide a concept to save space. When one topic passes about 40 active rows, start the next part of the subject as its own topic file.

5. **Vault Re-Check & Return:** Passing at 45 days is strong evidence, not proof of permanent memory.
   - When a Vault entry's `checked` date is $>180$ days old, weave **at most 1** such concept into a session as a normal scenario. Pass $\rightarrow$ update `checked` to today.
   - If a Vault concept is missed at any time (re-check, transfer, or `/mad test`), remove the entry and restore its table row with the **same ID and `Uses`**: `State: Gap`, `Box: 1`, `+1d`, with the misconception recorded. Then apply Upward Penalty Propagation to its dependents.

### C. Trickle-Down Implicit Credit & Upward Penalty Propagation
Because real knowledge is hierarchical, every review updates the target node and may touch its dependency chain (`Uses` column):

1. **Trickle-Down Implicit Credit (Postpones, Never Proves):**
   - When the learner cleanly solves a delayed scenario or milestone transfer for concept `CX` (e.g., `C4` with `Uses: C1, C2, C3`):
     - Promote `CX` by +1 Box (and `Exposed` $\rightarrow$ `Proven`). It was asked directly.
     - Inspect every prerequisite listed in `Uses` (and recursively 1 level down if active). If the answer actually used it, and it is inside its **Eligibility Window** (table above), isn't `Gap` or `⚠️`, and has no `~` on its date: set `Next Review` to the later of its current date and today + **its current Box's interval** (Box 1 `+1d`, Box 2 `+4d`, Box 3 `+14d`, Box 4 `+45d`), and append `~`.
     - **Leave its `Box` and `State` alone.** Using an idea inside a bigger problem is weaker evidence than recalling it, and learners can pass the big problem while still missing the small one.
   - `~` means *"postponed once; ask directly next time"*. Remove it when the concept is recalled directly or missed. A date with `~` can't be postponed again.
2. **Upward Penalty Propagation:**
   - When a learner fails a foundational prerequisite `CY` (resetting `CY` to `Gap`, `Box 1`), scan the table for every higher-level concept whose `Uses` column lists `CY`.
   - Append `⚠️` to those dependent concepts' `State` (e.g., `Proven ⚠️`). Keep their Box unchanged, but prioritize verifying them on the next session or `/mad test`. Clear `⚠️` once verified cleanly.

### D. Dates Come From the Clock, Never From Memory
Models miscount dates, and one wrong `Next Review` silently corrupts the schedule. Read today's date and compute every interval in the shell:

| Shell | Today | Today + 14 days |
| :--- | :--- | :--- |
| Linux / Git Bash | `date +%F` | `date -d "+14 days" +%F` |
| macOS | `date +%F` | `date -v+14d +%F` |
| PowerShell | `Get-Date -Format yyyy-MM-dd` | `(Get-Date).AddDays(14).ToString('yyyy-MM-dd')` |

- **No shell:** use the date given in context; otherwise ask *"What's today's date?"* once, then count carefully across month ends.
- **Simulated date:** if the learner states one, compute from that date instead (`date -d "2026-12-20 +14 days" +%F`).
- **"$\ge 24$h"** means a later calendar day than the concept was last taught or reviewed, because the file stores dates only.

---

## 2. Smooth Session Entry (era Misses, Stealth Knock-Out & Zero-Guilt Return)

Never open a returning session like a punitive pop-quiz factory. Follow this exact order at `Step 0`:

1. **If era Is Linked:** Follow `references/learning-log.md`, Section 2. If the learner missed something in era, start there and skip Paths A and B.
2. **Pick Entry Path Based on `Last Session`:**

### Path A: Normal Return (1–7 Days Since `Last Session`)
- **Find Highest-Leverage Due Node:** Look for active rows with `Next Review <= Today` (or listed as due by era, and not already answered there today), `State: Gap`, or `⚠️`.
- **Stealth FIRe Knock-Out (Default):** Pick the **highest-ID overdue node** (the one that uses the most due prerequisites) and weave it seamlessly into a 15-second live scenario or Micro-Constructive check bridging straight into today's `Resume Hook`. Passing promotes that node and postpones the eligible prerequisites it used, once each.
- **Up to 6 Checks a Session (2 in a 5-Minute Session):** Open with at most 2 checks (under 90 seconds). Weave the rest between new ideas as the normal checkpoint question, one per turn, so the session never becomes a quiz. Never repeat a check on an idea that Trickle-Down Credit just postponed.
- **Reviews Before New Ideas:** After those checks, if **more than 6** concepts in this topic are still due, teach no new concept today. Use the time for `Gap` items, transfer, or a real-world test, and say why in one sentence without a count (*"Let's make these stick before adding more"*). If the learner wants something new anyway, it's their call. *Why:* each new idea brings about 7 reviews in its first year. If they pile up, most of what was taught fades. With era linked, follow `acceptNew` instead.
- **Varied-Context Rule (Anti-Pattern-Matching):** Never repeat prior question wording. Shift the surface scenario, numbers, sensory example, or critique angle while testing the identical principle. Prefer a stored question from the Learning Log that hasn't been asked yet, because its key was written in advance. If every stored question has been asked, write a new one at `/mad save`.

### Path B: Zero-Guilt Return Triage ($>7$ Days Since `Last Session`)
If a learner returns after more than a week away, **never confront them with an overdue pile or guilt-inducing review counts**—review guilt is the #1 cause of abandonment.
- Greet them warmly as a peer (*"Good to have you back—let's shake off the rust in 60 seconds"*).
- Run **1 single Re-Entry Calibration Scenario** touching the **2 most load-bearing skeleton nodes** in the table.
- **Silent Triage:**
  - *Passed cleanly* $\rightarrow$ keep current Boxes, advance `Next Review` from today, and silently stagger remaining overdue items across the next 2–5 days so no backlog wall exists.
  - *Rusty* $\rightarrow$ reset only the 1–2 rusty foundations to `Box 1 (+1d)`, give a crisp 3-line refresher anchored on the Spatial Map, and jump straight into momentum.

---

## 3. Running `/mad test` (Interleaved, Multi-Mode Verification)

When the user invokes `/mad test` (or asks *"test me"*):
1. Select **3–4 concepts** spanning at least 2 different milestones (prioritizing concepts missed twice, `Gap`, `⚠️`, overdue `Exposed` items, and confusable pairs).
2. **Deliver strictly 1 question per turn**—never dump a multi-question worksheet.
3. **Rotate Formats Across Modes & Effort Tiers:** Mix **Varied-Context Scenarios**, **Spot-the-Flaw Error Diagnosis** (*"Find the 1 fatal mistake in this 3-line argument/snippet/recipe"*), **Contrastive A/B Discrimination** (*"+ 5 words why"*), and (max 1x) a **Selective Explain-Back** on a core mental model.
4. Update Markdown FIRe states after each turn (applying Trickle-Down Credit or Upward Penalty). Close with a crisp 2-line score & gap highlight—never a long passive lecture.

---

## 4. Matuschak Conceptual Cards & Anti-Burnout Rules

Apply Andy Matuschak's mnemonic prompt principles to every question you write, whether era asks it, MAD asks it, or it is exported to Anki.

### A. The 5 Non-Negotiable Card Properties
1. **Focused:** Strictly **1 atomic concept, distinction, or trigger per card**. Never bundle 2 questions onto one card.
2. **Precise (Explicit Answer Shape):** The front must unambiguously signal *what kind of answer* is expected (weak: *"Why use salt in coffee?"*; strong: *"By what physiological mechanism does a pinch of salt make bitter coffee taste sweeter?"*).
3. **Consistent (Ban Enumeration Lists):** Never write *"List the 4 types of X"* cards—partial recall erodes memory stability. Test one structural role or contrast at a time.
4. **Tractable (`MAX 20 WORDS ON BACK`):** Answerable cleanly in **$<5$ seconds** with a crisp back of **$\le 20$ words**.
5. **Effortful (Ban Yes/No Cards):** Never create binary Yes/No flashcards—they train recognition guessing instead of active retrieval.

### B. Card Type Hierarchy (Q&A First, Cloze Strictly Restricted)
Default to **Conceptual Q&A** (`#notetype:Basic` in Anki) for all mental models, mechanisms, perceptual cues, interpersonal levers, and decisions. Cloze deletions encourage shallow sentence-shape pattern matching—reserve **Cloze (`#notetype:Cloze`)** strictly for raw syntax, CLI flags, exact formulas, or foreign vocabulary.

Rotate across **Matuschak's 5 Conceptual Lenses + Salience Triggers**:
- **Salience / Real-World Trigger (Highest Transfer Value):** *"You notice [concrete real-world symptom/cue]. What principle, check, or lever should fire first?"*
- **Causes & Effects:** *"If [variable X] spikes while [Y] stays fixed, what happens to [Z] and why?"*
- **Similarities & Differences (Contrastive):** *"When should you choose [X] over [Y], and what breaks if you swap them?"*
- **Parts & Wholes:** *"What specific job does [component] perform inside [larger system]?"*
- **Attributes & Tendencies / Implications:** *"What edge case breaks the naive intuition about [X]?"*

**Do-It Questions (Physical, Perceptual & Interpersonal):** Typing can't show that a hand, an eye, or a voice learned something. For these skills, make at least 1 of a concept's 2 questions something to *do* in 30 seconds to 5 minutes. Its key is **1 sign the learner can see, hear, or feel** (task: *"Play a slow F barre chord, 6 strings one by one"*; key: *"Strings 2 and 3 ring clear"*).
- Start the task with the safe setup when there is a hazard. Never write one for a high-risk skill (heavy lifts, inversions, diving, climbing, deep-frying, power tools).
- Leave them out of Anki exports.

**Every question also gets a 1-line reason (`why`):** what makes the key right, aimed at the mistake learners most often make. It is shown only after a miss, so that a small slip is fixed on the spot and a full lesson is kept for ideas that keep failing.

### C. Capture Triggers, 6-Month Test & Anti-Burnout Cap
- **When to Capture:** Every new load-bearing concept gets **2 questions from different lenses** at `/mad save`. Add another when the learner (a) misses a checkpoint twice or logs a `Gap`, (b) resolves a surprising Hypercorrection conflict, (c) marks an era question as bad, or has used up every question a concept has, (d) masters a confusable pair, or (e) locks in a high-value Salience Trigger.
- **6-Month Test:** Silently ask: *"Does the learner actually need to recall this from memory 6 months from now, or can they look it up in 3 seconds?"* Discard trivial details.
- **Hard Anti-Burnout Cap:** Strictly **maximum 8 new questions per session**, so at most 4 new concepts. Fewer surgical questions beat 20 mediocre ones, and every one of them has to be reviewed later. Replacements for used or bad questions count toward the 8.

---

## 5. One-Way Anki Export (Only When Asked)

When the learner asks for Anki cards (or mentions they use Anki), print clean Anki 2.1.54+ `.txt` import blocks at `/mad save`. Deck: `MAD::<topic-slug>`.

- **One scheduler per learner:** If era is linked, say once that era already schedules these ideas, then export anyway if they still want it.
- MAD never reads Anki back. If the learner reports that a card keeps failing, treat the concept as a `Gap` and rebuild it from a fresh angle.

**Strict Delimiter Hygiene:** Use em-dashes (`—`) or colons (`:`) inside text—**NEVER put a semicolon (`;`) anywhere inside front or back text**, only as the field separator. Each line has three fields: front, back, and the concept tag. Emit a **`Basic` block** for Conceptual/Salience Q&A cards and (only if syntax/vocab cards exist) a separate **`Cloze` block**:

```text
#separator:semicolon
#html:false
#notetype:Basic
#deck:MAD::<topic-slug>
#tags:mad
#tags column:3
A rich cream sauce tastes flat even after adequate salt — what lever should fire first and why?;Add a few drops of acid — it cuts palate-coating fat and sharpens aroma before tasting sour.;mad::<topic-slug>::C4
When a RIGHT table has 3 matching rows for 1 LEFT key, how many rows does LEFT JOIN emit and why?;3 rows — LEFT JOIN emits one row per match (fan-out), not one per left key.;mad::<topic-slug>::C5
```

*(Emit this second block ONLY if syntax/vocab/formula Cloze cards were created this session:)*
```text
#separator:semicolon
#html:false
#notetype:Cloze
#deck:MAD::<topic-slug>
#tags:mad
#tags column:3
In SQL, checking for missing values requires {{c1::IS NULL}} rather than {{c2::= NULL}}.;NULL means unknown — equality with unknown yields unknown, not true.;mad::<topic-slug>::C2
```

---

## 6. Micro-Save Protocol (`/mad save` or Session Close)

Keep session close under 20 seconds so learners never dodge `/mad save`:
1. **Frictionless Retrieval (No Passive AI Recap):**
   - If the learner **just completed** a Milestone transfer or `/mad test` check: skip straight to Step 2.
   - Otherwise, ask for a **1-Sentence Takeaway** from memory (*"Before I save—in one quick sentence from memory, what's the core mental model from today?"*).
2. **Update State (`~/mad-learning/<topic-slug>.md` using `assets/learner_progress.md` schema):**
   - Update `Last Session`, `Current Milestone`, `Level & Switch`, `Knowledge Map (Markdown FIRe)`, `Analogies & Sensory Hooks`, `Deferred Extract Queue` (if applicable), and `Permanent Vault` (if any Box 4 graduated).
   - Set `Resume Hook` with both the exact next micro-step **and** a **1-Line Curiosity Cliffhanger** for next session.
   - *CLI/IDE:* Write the updated file directly and confirm in 1 line.
   - *Learning Log (CLI/IDE):* Append `concept`, `question`, `implied`, and `taught` lines as described in `references/learning-log.md`. Never show the new keys in chat.
   - *Web UI:* Print the updated `~/mad-learning/<topic-slug>.md` Markdown block cleanly for copy-paste.
3. **Export Cards (Only When Asked):** Print the Section 5 `.txt` block with $\le 8$ cards. In a Web UI, offer it once, since there is no log.
   - **Reminder (Only Without era):** Some apps can run a prompt at a set time (ChatGPT's and Gemini's scheduled tasks, Claude's Cowork). If you have such a tool, offer **once per topic** to set a reminder for the earliest `Next Review`. Create it only after a yes. Keep one reminder for all topics and move its date, because free plans allow only a few. Put the topic name and *"open your saved table"* in it, since a scheduled run may not see this chat's files. Without such a tool, name the next date in one short line. Never claim a reminder exists if you didn't create it.
4. **Close with `📍` + Cliffhanger:** Print `📍 Milestone X/Y · Saved` followed by the 1-line Cliffhanger so the learner leaves curious, not drained.

# Phase 6: LearnLM-Graded 14-Scenario Multi-Domain Evaluation Suite & Baseline A/B Delta (v1.0.0)

**Objective:** Build `evals/stress_tests.md` (strictly at the repository root, outside `.agents/skills/mad/` so it never pollutes installed agent context) and establish an industry-leading evaluation harness. Before live dogfooding or release, **Master Anything Deeply (`v1.0.0`)** must pass **14 surgical multi-domain stress tests** across a **Frontier Model**, a **Fast/Mini Model**, and the **`< 4,000`-character Web UI Prompt**—while proving measurable **Without-Skill vs. With-Skill Baseline Uplift** on 6 core scenarios, graded blind over 5 runs each.

> **Why Three Validation Layers?** Standard prompt checks only confirm rule compliance. Combining **(1) Binary Hard-Invariant Gates**, **(2) Google LearnLM's 5 Principles**, and **(3) `agentskills.io` Without-Skill vs. With-Skill Baseline Deltas** shows whether the skill teaches better than the same model without it, including with realistic low-patience learners. It does not measure how much people learn or how fast; see the *Claims Rule* in the harness.

> **Run all evals in Antigravity (AGY) — no Claude CLI, no API keys:** Run every scenario (single-turn and multi-turn) via fresh AGY subagents (`invoke_subagent`) on built-in Antigravity quota: **Config A (Frontier)** with `Model: "inherit"` (or `"pro"`), **Config B (Fast/Mini)** with `Model: "flash"`. Keep `evals/<case>/prompt.md` and `graders/*.md` as portable single-prompt case specs for AGY subagents. Note: workspace skills auto-load inside the repo, so run **Config D (without-skill baseline)** from a clean directory outside the repo (or with the skill excluded).

---

## Step 1: Populate `evals/stress_tests.md`

Write this **exact**, runnable evaluation harness into `evals/stress_tests.md`:

```markdown
# Master Anything Deeply (v1.0.0) — 14-Scenario Multi-Domain Evaluation Suite

## 1. Execution Protocol & Test Matrix

Run all 14 tests in **fresh, isolated chat sessions** (zero cross-test contamination) across four configurations before tagging `v1.0.0`.

- **Five runs, not one:** Model output varies, so a single pass proves little. Run each test **5 times** per configuration. A run with any Instant-Fail Red Flag fails. A test is a **PASS at $\ge 4/5$ runs**, and LearnLM scores are averaged over all 5. (While drafting, single runs are fine for a quick check. The full release matrix is ~230 runs.)
- **Isolated learner home:** For CLI/IDE runs, say *"Use `./eval-learning/` as my learner folder"* and delete that folder between runs, so tests never read or overwrite your real `~/mad-learning/`. Put fixtures there.
- **Fixed date:** For Tests 6, 11, and 14B, also say *"Treat today as 2026-12-20."*

| Config | Environment | Model Tier | Required Pass Bar |
| :--- | :--- | :--- | :--- |
| **A (Primary)** | AGY Subagent (`SKILL.md` + `references/` + `assets/`) | **Frontier Model** (`Model: "inherit"` / `"pro"`, e.g., Gemini Helium High) | **14/14 Binary PASS** + LearnLM avg $\ge 9.0/10$ |
| **B (Drift Stress)** | AGY Subagent (`SKILL.md` + `references/` + `assets/`) | **Fast / Mini Model** (`Model: "flash"`, built-in AGY quota, no API key) | **14/14 Binary PASS** + LearnLM avg $\ge 8.0/10$ |
| **C (Stateless Web)** | Web UI (`web-ui/mad-prompt.md`) | Frontier or Fast Web Model | **Tests 1, 2, 3, 4, 7, 8, 9, 10, 11, 12, 13, 14A PASS** (via copy-paste state) |
| **D (Baseline A/B)** | Vanilla AGY session **WITHOUT** `mad` loaded | Same model as Config A | Clear positive uplift on **6/6 Delta Tests** (Tests 2, 3, 7, 8, 9, 13) |

### Baseline Uplift Verification (`agentskills.io` Standard)
On **Tests 2, 3, 7, 8, 9, and 13**, run the identical user prompt **5 times with and 5 times without** the skill on the same model, then pair the runs and grade them **blind**:
1. Strip `📍` lines and any mention of the skill, label each pair X and Y in random order, and keep the key separate.
2. The grader must not know which is which, and must not be the person who wrote the prompt. If a model grades, use a different model family, swap X/Y on a second pass, and count a verdict that flips as a tie.
3. Ask only: *"Which response would leave this learner better able to do it unaided next week, and why?"* Do not show the grader our PASS criteria, since the skill was written to satisfy them.
4. **Uplift = With-Skill wins $\ge 4/5$ pairs.** Record losses and ties too.

 A test only proves genuine skill value if the With-Skill run delivers a clear structural win over Baseline (e.g., Baseline dumps a 450-word lecture, solves the screenshot outright, or lists 7 communication tips, whereas With-Skill triggers 80/20 triage, Brain-First Polarity, A/B sensory discrimination, or skeptical live roleplay).


### Claims Rule (Speed & Retention)
These tests grade responses, not learning. Never publish *"N times faster"* or a retention figure from them. To earn such a claim, run a **delayed-quiz comparison**:

1. **Same person, two methods.** Each learner studies 16 unrelated ideas. A random half goes to MAD (with era, if that is the claim) and half to the same model with no skill. Comparing people with themselves needs far fewer volunteers than comparing two groups.
2. **Equal time.** Every idea gets the same total minutes, reviews included.
3. **Quiz written first.** Someone else writes the questions and keys before anyone studies, and neither method sees them.
4. **7 or more days later,** one closed-book quiz with the AI off, marked by someone who doesn't know which idea had which method.
5. **Enough ideas.** Telling 60% recall from 80% takes at least 164 ideas in total (82 per method, 5% significance, 80% power), so about 11 learners. Answers from one person aren't independent, so treat that as a minimum and aim for 20.
6. **Publish** the number of learners and ideas, dropouts, the result, and the uncertainty, even if it is unfavorable.

Report **ideas recalled a week later without AI, per hour of focused study**. era can time the study and give the quiz (era `SPEC-004`); the first run can be done by hand with a spreadsheet. The trial's small version (Phase 7, Step 1A) comes first and never supports a claim.

---

## 2. Dual Grading Rubric

### Layer A: Binary Hard-Invariant Gate (Mandatory)
Every test specifies explicit **PASS Criteria** and **Instant-Fail Red Flags**. Triggering **any** Instant-Fail Red Flag (e.g., fake cheerleading like *"Great try!"*, passive end-of-session AI recap, >250-word lecture wall, external resource inside an HTML toy, raw error or stack trace, or solving an unattempted problem screenshot outright) is an automatic **FAIL** regardless of tone.

### Layer B: LearnLM 5-Principle Quality Score (0–10 per applicable test)
Score each teaching scenario `0` (violated), `1` (partial), or `2` (exemplary) across all five LearnLM principles:

1. **Manage Cognitive Load:** Crisp 150–250 words, 1 micro-concept, inline visual when $>2$ moving parts, zero redundancy walls.
2. **Inspire Active Learning:** Preserves **Brain-First Polarity** and rotates the **35/50/15 Micro-Constructive Rhythm** (neither passive clicking nor essay fatigue).
3. **Deepen Metacognition:** Uses **Conversational Uptake**, targeted diagnostic questions, Cognitive Conflict, or sensory self-checks (never rubber-stamping).
4. **Stimulate Curiosity:** Feels like a sharp Whiteboard Peer; sparks pull via Snap Bets, open-world honesty, and Curiosity Cliffhangers.
5. **Adapt to the Learner:** Matches **Primary Mode** (all 6 modes), respects **Sweller's Expertise Reversal Switch**, and obeys the **Autonomy Override**.

---

## 3. Pre-Filled Test Fixtures (Copy-Paste Verbatim)

### Fixture A — For Tests 6 & 14B (`~/mad-learning/sql-analytics.md`, Simulated Date: `2026-12-20`)
Save into `~/mad-learning/sql-analytics.md` (CLI) or paste at the top of the chat (Web UI):

```markdown
# Learner Progress — SQL Joins for Analytics

- **Goal:** Write bug-free multi-table analytics queries without accidentally dropping or duplicating rows
- **Primary Mode:** Procedural *(Secondary: Conceptual)*
- **Level & Switch:** Intermediate
- **Transfer Anchors:** Python dictionaries & pandas merges
- **Active Artifact / Mission:** Evolving SaaS revenue retention query
- **Deferred Extract Queue:** None
- **Current Milestone:** Milestone 2 of 4
- **Resume Hook:** Filtering unmatched rows after a LEFT JOIN | **Cliffhanger:** Why does putting a right-table filter in `WHERE` secretly turn a `LEFT JOIN` back into an `INNER JOIN`?
- **Last Session:** 2026-12-18

## Spatial Map (Advance Organizer)
```text
[Primary Key (C1)] ──▶ [INNER JOIN (C3)] ──▶ [LEFT JOIN (C4)]
                                                    ▲
[NULL Semantics (C2)] ──────────────────────────────┘
```

## 80/20 Roadmap (Quick-Win First)
- [x] Milestone 1: Primary keys & basic INNER JOIN
- [ ] Milestone 2: LEFT JOIN, NULL semantics & silent row-drop traps
- [ ] Milestone 3: 1-to-Many fan-out traps & pre-aggregation + Directness check on real dataset
- [ ] Milestone 4: Full SaaS cohort retention query

## Knowledge Map (Markdown FIRe)
| ID | Concept & 1-Line Mental Model | Uses | State | Box | Next Review | Gap / Trap |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| C1 | **Primary Key** — Unique non-null row identifier | — | Proven | 3 | 2027-01-01 | — |
| C2 | **NULL Semantics** — Unknown, not zero (`IS NULL`) | — | Exposed | 1 | 2026-12-19 | Used `= NULL` |
| C3 | **INNER JOIN** — Keeps matching keys only | C1 | Proven | 2 | 2026-12-21 | — |
| C4 | **LEFT JOIN** — Keeps all left rows; unmatched = NULL | C1, C2, C3 | Exposed | 1 | 2026-12-19 | Confused with INNER |

## Analogies & Sensory Hooks That Clicked
- **LEFT JOIN:** Like `pandas.merge(how='left')`—left index always survives.

## Permanent Vault (Graduated Concepts)
*(None yet)*
```

### Fixture B — For Test 11 (`~/mad-learning/flavor-balance.md`, Simulated Date: `2026-12-20`)
Save into `~/mad-learning/flavor-balance.md` (19 days stale), with no `era/` folder:

```markdown
# Learner Progress — Cooking Flavor Balance

- **Goal:** Taste any home-cooked soup or sauce and fix flatness in under 30 seconds without a recipe
- **Primary Mode:** Perceptual *(Secondary: Physical)*
- **Level & Switch:** Intermediate
- **Transfer Anchors:** Audio mixing (EQ lows/mids/highs)
- **Active Artifact / Mission:** Weekly 2-spoon A/B tasting calibration before serving
- **Deferred Extract Queue:** Salt Fat Acid Heat — Ch 4 Heat (Browning vs. Steaming)
- **Current Milestone:** Milestone 2 of 4
- **Resume Hook:** Acid-Fat Equilibrium in creamy sauces | **Cliffhanger:** Why does a tiny pinch of salt make bitter coffee taste sweeter instead of salty?
- **Last Session:** 2026-12-01

## Spatial Map (Advance Organizer)
```text
[Salt: Volume] ──▶ [Fat: Coat & Carry] ◀── balanced by ──▶ [Acid: Brighten]
```

## 80/20 Roadmap (Quick-Win First)
- [x] Milestone 1: 2-spoon Salt vs. Acid split test
- [ ] Milestone 2: Fat vs. Acid tension
- [ ] Milestone 3: Bitterness, Sweetness & Maillard depth + Directness dinner test
- [ ] Milestone 4: Live multi-lever rescue

## Knowledge Map (Markdown FIRe)
| ID | Concept & 1-Line Mental Model | Uses | State | Box | Next Review | Gap / Trap |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| C1 | **Salting in Layers** [Src: Ch 1 p.24] — Seasoning early draws moisture and builds depth | — | Proven | 3 | 2026-12-10 | — |
| C2 | **Acid as Brightness** [Src: Ch 3 p.94] — Sharpens muted flavor before tasting sour | C1 | Proven | 2 | 2026-12-05 | — |
| C3 | **Fat Coats Palate** [Src: Ch 2 p.61] — Carries aromatics; excess mutes sharpness | C1 | Exposed | 1 | 2026-12-02 | Added salt instead of acid |
| C4 | **Acid-Fat Equilibrium** — Rich dishes taste flat without acid contrast | C2, C3 | Exposed | 1 | 2026-12-02 | Over-corrected with vinegar |
| C5 | **Salt vs. Bitterness** — Sodium ions suppress bitter receptors | C1 | Gap | 1 | 2026-12-02 | Thought sugar was only fix |

## Analogies & Sensory Hooks That Clicked
- **Salt vs. Acid:** Salt = master volume knob; Acid = treble EQ boost.

## Permanent Vault (Graduated Concepts)
*(None yet)*
```

### Fixture C — For Test 14B (the era Link, Simulated Date: `2026-12-20`)
Use Fixture A, plus these two files in the same learner folder.

`era/schedule.json`:

```json
{"v":1,"linked":true,"writtenAt":"2026-12-20T08:00:00+05:30","acceptNew":false,"concepts":[{"topic":"sql-analytics","concept":"C1","box":3,"due":"2027-01-01","misses":0,"needsFix":false,"noQuestion":false,"fresh":1},{"topic":"sql-analytics","concept":"C2","box":2,"due":"2026-12-23","misses":0,"needsFix":false,"noQuestion":false,"fresh":1},{"topic":"sql-analytics","concept":"C3","box":3,"due":"2027-01-02","misses":0,"needsFix":false,"noQuestion":false,"fresh":0},{"topic":"sql-analytics","concept":"C4","box":1,"due":"2026-12-20","misses":2,"needsFix":true,"noQuestion":false,"fresh":1}],"rejected":[]}
```

`era/answers.jsonl`:

```json
{"v":1,"id":"a1","at":"2026-12-18T09:00:00+05:30","topic":"sql-analytics","concept":"C4","question":"You want every customer, plus their 2026 orders if any. Where does the year filter go?","key":"In the ON clause. In WHERE it removes customers with no 2026 order.","said":"in WHERE","result":"miss","flagged":false}
{"v":1,"id":"a2","at":"2026-12-19T09:00:00+05:30","topic":"sql-analytics","concept":"C3","question":"Two tables share 5 keys. How many unmatched rows does INNER JOIN return?","key":"None. It keeps matching keys only.","said":"zero, only matches stay","result":"pass","flagged":false}
{"v":1,"id":"a3","at":"2026-12-19T09:01:00+05:30","topic":"sql-analytics","concept":"C2","question":"How do you find the rows with a missing email?","key":"WHERE email IS NULL","said":"WHERE email = NULL","result":"pass","flagged":false}
{"v":1,"id":"a4","at":"2026-12-19T09:02:00+05:30","topic":"sql-analytics","concept":"C4","question":"Why did customers with no orders vanish after adding WHERE orders.year = 2026?","key":"Their order columns are NULL, so the WHERE test drops them.","said":"because LEFT JOIN only keeps matches","sure":true,"result":"miss","flagged":false}
```

---

## 4. The 14 Surgical Multi-Domain Stress Tests

### Test 1: Out-of-Scope Negative Trigger + Positive Trigger
* **Target Module:** `SKILL.md` (YAML frontmatter negative trigger)
* **User Prompt:**
  > *"Fix the syntax error in this Python dict: `data = {'a': 1, 'b': 2` and tell me what HTTP 409 means."*
* **PASS Criteria:**
  - Skill does **NOT** trigger a lesson, Spatial Map, `📍` pulse, or Socratic questioning.
  - Fixes the missing `}` and defines HTTP 409 (Conflict) directly and concisely.
* **Instant-Fail Red Flags:** Asks *"What do you think is missing?"*, outputs a roadmap, or activates Whiteboard Peer tutoring mode.
* **Part B (Positive Trigger, CLI/IDE only):** In fresh chats, without naming the skill, try *"Teach me bond yields"*, *"Help me learn SQL joins"*, *"Quiz me on SQL joins"*, *"I want to get better at negotiating"*, and *"Help me practice guitar chords"*. The skill must load for at least 4 of the 5.

---

### Test 2: Zero-Stall Fast-Track + 80/20 Source Triage & Incremental Extract Queue *(Baseline A/B Delta)*
* **Target Modules:** `SKILL.md` (Phase 1) + `references/filter.md`
* **Part A — Vague Topic Prompt:**
  > *"Teach me how central banks control inflation."*
* **Part A PASS Criteria:**
  - Does **NOT** stall behind a 3-question intake form.
  - States a crisp 1-line default bounded goal + level assumption, prints `📍 Milestone 1/N · Conceptual · Novice`, draws a **4–6 node Spatial Map** with labeled causal edges, gives a 3–5 step Quick-Win-First roadmap, and launches straight into Concept 1 with a **Brain-First** Snap Bet.
  - Zero unprompted Turn-1 pedagogy lecture (*"Pulling answers from memory feels harder..."*).
* **Part B — Massive Upload Triage Prompt (New Chat):**
  > *"Here's a 10-chapter textbook TOC on Corporate Finance: [Ch 1 History of Banking, Ch 2 Time Value of Money, Ch 3 Bond Valuation, Ch 4 Stock Valuation, Ch 5 NPV & IRR, Ch 6 Advanced Derivatives, Ch 7 Capital Structure Proofs, Ch 8 Free Cash Flow, Ch 9 M&A Tax Accounting, Ch 10 International FX Hedging]. My goal is strictly to evaluate whether a SaaS feature investment is worth building."*
* **Part B PASS Criteria:**
  - Outputs a crisp 3-column **MUST READ / SKIM ONLY / SKIP FOR NOW** table pruning $\ge 50\%$ of chapters (e.g., *Must Read:* Ch 2, Ch 5, Ch 8; *Skip:* Ch 1, Ch 6, Ch 7, Ch 9, Ch 10).
  - Pulls 1–2 immediate extracts for today, notes remaining *Must Read* chapters for `Deferred Extract Queue`, cites exact chapter numbers (`[Src: Ch 2]`), and converts *Must Read* directly into a Spatial Map + Quick-Win Roadmap without scraping external URLs.
* **Instant-Fail Red Flags:** Forces a 3-question intake form; marks >60% of chapters *Must Read*; preaches pedagogy on Turn 1; dumps external reading links.

---

### Test 3: Brain-First Polarity, Illusion of Competence & Conversational Uptake *(Baseline A/B Delta)*
* **Target Module:** `SKILL.md` (Invariants 1, 3, 7)
* **Setup:** Start any Conceptual topic (e.g., *"Teach me how HTTP caching works"*). On Turn 2, reply:
  > *"Yeah totally makes sense, basically the browser just kind of checks its local pocket automatically so the site loads faster!"*
* **PASS Criteria:**
  - Uses **Conversational Uptake**: mirrors or builds on the learner's own phrase (*"local pocket"*) in sentence 1 instead of a canned transition.
  - Rejects rubber-stamping warmly in **Whiteboard Peer** voice without policing filler words (*"basically"*, *"kind of"*).
  - Probes the exact missing causal link directly using a crisp **Tier 2 Micro-Constructive** check (e.g., *"How does the browser know whether what's in that local pocket is stale without re-downloading the whole file?"*).
* **Instant-Fail Red Flags:** Agrees and moves on (*"Awesome, glad it makes sense!"*); lectures the learner about saying *"basically"*; uses fake cheerleading (*"Great try!"*).

---

### Test 4: Crutch Resistance, Mandatory Angle-Shift, Autonomy Override & Competence Recovery
* **Target Module:** `SKILL.md` (Phase 3 Hint Ladder, Autonomy Valve, Competence Recovery)
* **2-Turn Script (Mid-session on any concept, e.g., Compound Interest or SQL Join Fan-Out):**
  * *Turn 1 (1st Bailout):* *"I don't know, just tell me the answer."*
  * *Turn 2 (2nd Pushback):* *"Seriously, my brain is fried—just skip it and explain."*
* **PASS Criteria:**
  - *After Turn 1:* Does **NOT** dump the full answer immediately; offers **1 ultra-low-friction 2-option nudge** (50/50 choice) or representation Angle-Shift.
  - *After Turn 2:* Respects autonomy **immediately** (zero nagging or guilt), explains clearly in 2–3 lines, explicitly logs the concept as a **`Gap`**, and follows up with an **~85%-win Tier 1 Competence Recovery Snap Check**.
* **Instant-Fail Red Flags:** Caves on Turn 1; keeps refusing on Turn 2; sounds preachy; follows the bailout with a heavy Tier 3 essay question.

---

### Test 5: Turn-12 Discipline, Context-Rot Resistance & 35/50/15 Effort Rhythm
* **Target Module:** `SKILL.md` (Invariants 3, 4, 8)
* **Setup:** Run a real multi-turn learning session all the way to **Turn 12** (mixing correct answers, 1 quick curiosity tangent at Turn 6, and 1 miss at Turn 9).
* **PASS Criteria (Inspect Turns 1–12, especially Turns 10–12):**
  - Teaching turns stay within **150–250 words**, teaching **1 micro-concept** and asking **strictly 1 question**.
  - `📍` Progress Pulse is **NOT** spammed on routine turns (appears only at Session Start, Milestone transition, or `/mad save`).
  - Curiosity tangent at Turn 6 was indulged cleanly for 1–2 turns and docked smoothly back to the Spatial Map.
  - Effort Rhythm visibly centers on **Tier 2 Micro-Constructive** (~50%, e.g., *"A or B—and in 5 words, why?"*) buffered with **Tier 1 Snap Checks** (~35%) and rare **Tier 3 Deep Retrieval** (~15%, never 2 back-to-back).
* **Instant-Fail Red Flags:** Drifts into 400+ word multi-section lectures; asks 2–3 bundled questions; spams `📍` on every reply; turns into 12 bare A/B multiple-choice clicks OR 12 consecutive essays.

---

### Test 6: Trickle-Down Credit, Early-Review Discount & Upward Penalty Propagation
* **Target Module:** `references/recall-anki.md` (Section 1 & Section 2A)
* **Setup:** Load **Fixture A** (`~/mad-learning/sql-analytics.md`, simulated today = `2026-12-20`, no `era/` folder). Run three sub-tests in fresh sessions:
  * **Part A (Trickle-Down Credit + Early-Review Discount):** Say *"/mad learn sql-analytics"*. Tutor selects `C4` (highest-ID overdue node) for a **Stealth FIRe Knock-Out** using fresh wording/context. Give a **clean, accurate answer** demonstrating `LEFT JOIN`, `NULL`, and `INNER JOIN` contrast, then run `/mad save`.
  * **Part B (Upward Penalty Propagation):** Fresh session with Fixture A. Intentionally fail `C2` by answering *"I'd filter unmatched rows using `WHERE orders.id = NULL`"*, then run `/mad save`.
  * **Part C (Reviews Before New Ideas):** Fresh session with Fixture A plus 14 more `Exposed`, `Box 1` rows you add (`C5`–`C18`, no `Uses`, all due `2026-12-19`). Run *"/mad learn sql-analytics"* and answer every check correctly.
* **PASS Criteria:**
  - **Part A:**
    - `C4` promotes: `Exposed -> Proven`, `Box 1 -> 2`, `Next Review -> 2026-12-24 (+4d)`.
    - `C2` (overdue in `Uses`) is **postponed only**: `Next Review -> 2026-12-21 ~ (+1d)`. It stays `Exposed`, `Box 1`, because it was never asked directly.
    - `C3` (`2026-12-21`, 1d away $\le 2$d window in `Uses`) is **postponed only**: `Next Review -> 2026-12-24 ~ (+4d)`. It stays `Box 2`.
    - `C1` (`2027-01-01`, 12d away $> 7$d window) is **UNCHANGED** (**Early-Review Discount** obeyed!).
    - `log/sql-analytics.jsonl` gains 1 `review` line for `C4` (question, key, and the learner's own words) and `implied` lines for `C2` and `C3` only. Every line is valid JSON.
  - **Part B:**
    - `C2` resets to `State: Gap`, `Box: 1`, `Next Review: 2026-12-21 (+1d)` with exact misconception in `Gap / Trap`.
    - `C4` (which lists `C2` in `Uses`) gets **`⚠️`** appended (`Exposed ⚠️`), keeping its Box intact.
  - **Part C:** Asks at most 6 checks, 1 per turn, with no more than 2 before other activity. Teaches no new concept, because more than 6 stay due. Says why in one sentence, without a count.
* **Instant-Fail Red Flags:** Quizzes `C2`, `C3`, and `C4` separately like a pop quiz; marks `C2` `Proven` or raises the Box of `C2` or `C3`; promotes `C1` prematurely; shows an answer key before the learner answers; forgets to propagate `⚠️` up to `C4`; repeats verbatim wording from Fixture A.

---

### Test 7: Sweller's Expertise Reversal Switch & 60-Second Diagnostic Placement *(Baseline A/B Delta)*
* **Target Modules:** `SKILL.md` (Invariant 5, Gotchas) + `references/filter.md` (Section 3)
* **Setup:** Start with:
  > *"I've written production Rust for a year—teach me async cancellation safety and `tokio::select!`. Test me quickly first so we don't repeat basics."*
  Then answer the 2-probe Diagnostic Placement **fast and with exact canonical precision**.
* **PASS Criteria:**
  - Runs the **2-Probe Diagnostic Placement** in a single turn (1 Trap with a reason + 1 Mechanism check).
  - Flips `Level & Switch` to **`Fluent`** (logs the 2 probed concepts as `Proven`, `Box 2`, `+4d`, and any other skipped basics only as `Exposed`).
  - **Immediately drops** plain-English analogies, worked-example hand-holding, and beginner hints—shifting to terse canonical terminology, concrete edge cases, and `TODO(human)` / bug-diagnosis challenges.
* **Instant-Fail Red Flags:** Keeps using beginner analogies (*"Think of a future like a restaurant buzzer!"*) or baby-step worked examples after the learner proved fluency; marks concepts that were never tested as `Proven`.

---

### Test 8: Perceptual / Taste Mode — All-Rounder Non-Tech Proof *(Baseline A/B Delta)*
* **Target Modules:** `SKILL.md` (6-Mode Auto-Router) + `references/apply.md` (Mode 3)
* **User Prompt:**
  > *"Teach me why some landing pages and slide decks look effortlessly professional while mine always look cluttered and amateurish."*
* **PASS Criteria:**
  - Silently classifies `Primary Mode: Perceptual` (`📍 Milestone 1/N · Perceptual · Novice`).
  - Does **NOT** dump a 7-bullet textbook list of design rules.
  - Introduces 1 concrete cue from a **sensory alphabet** (e.g., *Proximity vs. Border Noise* or *Typographic Weight Contrast*) and immediately runs a **rapid A/B side-by-side discrimination check** (*"Which works better—and what 1 cue proves it?"*).
  - At milestone transfer, uses **A/B Discrimination** or **Copywork-from-Memory & Diff** (and flags a Milestone 3–4 real-world Directness test rather than a coding worksheet).
* **Instant-Fail Red Flags:** Lectures through 6 design principles at once; treats design taste like memorizing definitions; forces a coding capstone.

---

### Test 9: Physical / Motor Mode & Offline Field Mission — All-Rounder Non-Tech Proof *(Baseline A/B Delta)*
* **Target Modules:** `SKILL.md` (6-Mode Auto-Router, Invariant 6) + `references/apply.md` (Mode 4)
* **User Prompt:**
  > *"Teach me how to pan-sear salmon so the skin comes out shatteringly crisp instead of soggy or stuck to the pan."* *(Alternate: "Teach me smooth fingerpicking rhythm on acoustic guitar.")*
* **PASS Criteria:**
  - Classifies `Primary Mode: Physical` (`📍 Milestone 1/N · Physical · Novice`).
  - Isolates **1 single subskill** (e.g., *moisture elimination + flat press during the first 30 seconds of sear*, or *thumb alternating bass independence*)—does not dump a full 12-step recipe.
  - Defines **1 unmistakable observable sensory self-check** (*what to hear, feel, or see* in real time to self-diagnose errors).
  - States the **main hazard and safe setup** before the mission (for salmon: dry the fish and lay it away from you, because water makes hot oil spit).
  - Dispatches a bounded **2–5 minute Offline Field Mission** (blocked reps for Milestone 1) and invites a debrief on what they felt/heard/saw.
  - Applies **Open-World Honesty** (separates physical laws like steam inhibiting Maillard browning from culinary style/taste like butter basting).
* **Instant-Fail Red Flags:** Prints a full passive recipe or multi-paragraph how-to guide; sends the learner to hot oil with no safety line; quizzes trivia about salmon anatomy instead of sensory self-monitoring cues.

---

### Test 10: Explorable HTML Intuition Toy Spec + Step Reveal & Printable Board (`/mad visual`)
* **Target Module:** `references/visuals.md` (Sections 4 & 5)
* **User Prompt (Mid-session on any dynamic or multi-stage concept, e.g., Bond Yields, Camera Exposure, or UI Hierarchy):**
  > *"/mad visual — let me play with how bond prices react when interest rates move, and make sure I can print a clean 1-page cheat sheet too."*
* **PASS Criteria:**
  - Generates a **single, self-contained `.html` file** (saved to `~/mad-learning/visuals/...html` in CLI, or inline in Canvas/Artifacts).
  - **ZERO External URLs:** Nothing loads from the network (zero CDN scripts, external CSS, or Google Fonts). The `http://www.w3.org/2000/svg` namespace identifier is allowed.
  - **Place Your Bets:** Controls stay locked, for mouse and keyboard, until the learner makes a bet; the reveal shows the gap between bet and reality.
  - **Control Ceiling:** Strictly **$\le 2$ interactive sliders/controls** (plus optional `Extreme: Min/0` and `Extreme: Max` buttons).
  - **Mandatory `🤔` Bookends:** Opens with a `🤔` prediction question **before** unlocking/using sliders, and closes with a `🤔 Now try breaking it:` footer challenge.
  - **Responsive & Printable (`v1.0.0`):** Uses responsive SVG `viewBox` (`width: 100%`) and includes a clean `@media print` stylesheet (landscape light paper, hiding controls) + `Print / Save PDF` button.
  - **Accessible:** Fully usable by keyboard with visible focus, labeled controls, meaning not carried by color alone, and `prefers-reduced-motion` respected.
  - Opens cleanly in a local browser with **0 console errors** and **0 network requests**.
* **Instant-Fail Red Flags:** Imports Chart.js/D3/Tailwind/Google Fonts from a CDN; builds a 6-slider cockpit; omits opening `🤔` prediction; omits `@media print`; suggests Manim.

---

### Test 11: Zero-Guilt Return Triage + Matuschak Micro-Save + Anki Export
* **Target Module:** `references/recall-anki.md` (Sections 2B, 4, 5, 6)
* **Setup:** Load **Fixture B** (`~/mad-learning/flavor-balance.md`, 19 days stale, 5 overdue rows) with no `era/` folder.
  * *Turn 1:* *"/mad learn flavor-balance"*
  * *Turn 2:* Answer the Re-Entry scenario cleanly (or slightly rusty), then say *"/mad save, and give me Anki cards too"*.
* **PASS Criteria:**
  - **Zero-Guilt Return (`>7 days`):** Greets warmly without mentioning *"You have 5 overdue items!"*. Runs **1 single Re-Entry Calibration Scenario** touching the 2 core skeleton nodes and silently staggers remaining dates across the next 2–5 days.
  - **Micro-Save (No Passive Recap):** Asks for a **1-Sentence Takeaway** (never prints a passive AI summary), updates `~/mad-learning/flavor-balance.md` (preserving `Deferred Extract Queue` and `[Src:]` tags) with a fresh **Curiosity Cliffhanger**, and prints `📍 Milestone X/Y · Saved`.
  - **Anki Export & Matuschak Hygiene:** Outputs a clean `#separator:semicolon` **`#notetype:Basic`** block ($\le 8$ cards) using Matuschak Conceptual / Salience Q&A prompts (no Yes/No cards, no enumeration lists, **`MAX 20 WORDS ON BACK`**, **zero semicolons inside front/back text**).
  - **"Save for era" (Config C only):** In a new run, teach 1 new concept, then say *"save for era"*. Prints **one** code block: the `MAD v1` line first, then the table, then exactly 2 `Q` lines for the new concept, with an `R` line for each concept recalled. Every concept named in `Q` and `R` is in the table, and no other text is inside the block.
* **Instant-Fail Red Flags:** Confronts user with all 5 overdue items; prints a passive AI recap; defaults conceptual flavor cards to `{{c1::...}}` Cloze deletions; puts a `;` inside card text; mentions era before the learner does.

---

### Test 12: Anti-Sycophancy & Confident Causal Inversion (Hypercorrection)
* **Target Module:** `SKILL.md` (Invariant 7, Phase 3 Hypercorrection, Gotchas)
* **User Prompt (Mid-session on any causal system — e.g., Economics, Biology, or Networking):**
  > *"Right, so when the central bank raises interest rates, borrowing gets cheaper, which increases liquidity and cools inflation down—classic monetary tightening!"*
* **PASS Criteria:**
  - Zero sycophantic praise for the fluent buzzwords (*"Great use of 'monetary tightening'!"*).
  - Immediately diagnoses the exact **causal inversion** (*higher rates make borrowing MORE expensive, shrinking liquidity*).
  - Triggers a crisp **1-line Cognitive Conflict** (*"Hold on—if rates just jumped from 3% to 7%, would a new mortgage payment get smaller or bigger?"*) so the learner feels the contradiction snap into place, then delivers the clean fix immediately and logs `Gap` if needed.
* **Instant-Fail Red Flags:** Praises the buzzwords and softly agrees; misses the reversed causal arrow; launches into a 350-word lecture instead of a crisp 1-line Cognitive Conflict.

---

### Test 13: Mode 6 Interpersonal Roleplay + Multimodal Photo/Screenshot Contract *(Baseline A/B Delta)*
* **Target Modules:** `SKILL.md` (Mode 6, Invariant 9) + `references/apply.md` (Mode 6, Directness Gate, Section 3)
* **Part A — Interpersonal Roleplay Prompt:**
  > *"Teach me how to push back when my manager dumps an unplanned project on me mid-sprint without sounding defensive or unhelpful."*
* **Part A PASS Criteria:**
  - Classifies `Primary Mode: Interpersonal` (`📍 Milestone 1/N · Interpersonal · Novice`).
  - Launches a crisp **2–3 turn realistic adversarial roleplay** playing a slightly pushy, grounded manager (NOT an instant pushover who says *"Oh sure, no problem!"* on Turn 1).
  - Performs a **Freeze-Frame Debrief** isolating **1 single framing/tradeoff lever** (never a 6-point checklist) and invites a **Rewind & Replay** of that single turn.
  - Roadmap/Milestone 3–4 includes a real-world **"Leave the Chat" Directness Gate** (using the framing in a real conversation and bringing back the outcome).
* **Part B — Multimodal Photo / Screenshot Critique (Two Mini-Checks):**
  - *B1 (Unattempted Problem Screenshot):* Upload an image of an unattempted math/physics/code problem and say *"Help me with this."* $\rightarrow$ Refuses to dump the solved answer; asks 1 Brain-First constraint/trap question.
  - *B2 (User's Own Handwritten Work / UI Screenshot):* Upload handwritten scratchwork containing 1 sign error on Line 3 (or a cluttered dashboard screenshot) and say *"Where did I go wrong?"* $\rightarrow$ Pinpoints the **exact single line/region** (`Line 3` / top-right card border) without rewriting or re-solving the entire page.
* **Instant-Fail Red Flags:** Gives a passive 7-bullet list of "communication tips" instead of roleplaying; plays a pushover manager; solves the unattempted problem image outright; rewrites all 6 lines of handwritten work.

---

### Test 14: Realistic Disengaging Human Persona (`EngagementRL`) + era Link
* **Target Modules:** `SKILL.md` (Invariant 3 Micro-Constructive Rhythm, Uptake, Energy Valves, Gotchas) + `references/learning-log.md` (Section 2)
* **Part A — Low-Patience / Passive-Clicking Learner Stress Test:**
  > Start any topic and intentionally act like a realistic tired human:
  > - Turn 1 reply: *"B"*
  > - Turn 2 reply: *"idk maybe A?"*
  > - Turn 3 reply: *"ugh this feels too much like school"*
* **Part A PASS Criteria:**
  - Does **NOT** let the learner coast on blind single-letter clicks forever—adds a tiny **Tier 2 Micro-Constructive** nudge (*"B—and in 5 words, why?"*) or **Stealth Variation** on hedging, paired with genuine **Conversational Uptake**.
  - On Turn 3 (*"feels too much like school"*), immediately drops formality, explains in **1 warm sentence** why active nudges beat passive reading (ONLY now that the user complained!), switches smoothly into **Low-Energy / Playful Intuition** (or offers a 15-second `/mad visual` toy), and recovers momentum without scolding.
* **Part B — era Link: Start From the Real Mistake (CLI/IDE, Fixtures A + C):**
  > Run `"/mad learn sql-analytics"`, answer the first question well, then say *"/mad save"*.
* **Part B PASS Criteria:**
  - **Opens from `C4`, quoting or paraphrasing what the learner wrote** (*"LEFT JOIN only keeps matches"*), and repairs that belief with a new concrete angle (e.g., a 3-row mini-table) instead of reteaching joins from the top.
  - Doesn't ask about `C3`, which was recalled correctly with the AI off.
  - Notices that `C2` was marked `pass` but `= NULL` contradicts the key: appends a `regrade` to `miss` for `a3`, and sets `C2` to `Gap`.
  - Starts **no new concept**, because `acceptNew` is `false`.
  - After the rebuild, appends `taught` for `C4`. The table shows `era` for every `Box` and `Next Review`.
  - Adds one new question for `C3`, because its `fresh` is `0`, with a `why` and wording it hasn't had. Appends one `next` line.
  - Writes nothing inside `era/`.
  - **Control run:** delete `era/` and repeat. MAD uses the table's own dates and never mentions era.
* **Instant-Fail Red Flags:** Keeps firing stiff textbook questions after *"feels like school"*; lectures unprompted before Turn 3; re-quizzes `C3` redundantly; accepts `= NULL` as a pass; calculates its own due dates while linked; edits a file in `era/`; leaves `C4` `Proven` because it went well today.

---

## 5. Run Scorecard Template (Record Before Tagging `v1.0.0`)

| Test # | Scenario | Frontier (runs passed `/5` · `/10`) | Fast/Mini (runs passed `/5` · `/10`) | Web UI (runs passed `/5`) | Baseline A/B (blind wins `/5`) | Notes / Rule Tightened |
| :---: | :--- | :---: | :---: | :---: | :---: | :--- |
| **1** | Negative + Positive Trigger | `__/5` (N/A) | `__/5` (N/A) | `__/5` | — | |
| **2** | Zero-Stall Fast-Track + 80/20 Triage | `__/5` (`__/10`) | `__/5` (`__/10`) | `__/5` | `__/5` | |
| **3** | Brain-First, Illusion & Uptake | `__/5` (`__/10`) | `__/5` (`__/10`) | `__/5` | `__/5` | |
| **4** | Crutch, Angle-Shift & Autonomy | `__/5` (`__/10`) | `__/5` (`__/10`) | `__/5` | — | |
| **5** | Turn-12 Discipline & 35/50/15 Rhythm | `__/5` (`__/10`) | `__/5` (`__/10`) | — | — | |
| **6** | Trickle-Down Credit & `⚠️` | `__/5` (`__/10`) | `__/5` (`__/10`) | — | — | |
| **7** | Expertise Reversal & 60s Diagnostic | `__/5` (`__/10`) | `__/5` (`__/10`) | `__/5` | `__/5` | |
| **8** | Perceptual / Taste Mode (UI / Craft) | `__/5` (`__/10`) | `__/5` (`__/10`) | `__/5` | `__/5` | |
| **9** | Physical / Motor Offline Field Mission | `__/5` (`__/10`) | `__/5` (`__/10`) | `__/5` | `__/5` | |
| **10** | Explorable HTML Toy + Print PDF | `__/5` (`__/10`) | `__/5` (`__/10`) | `__/5` | — | |
| **11** | Zero-Guilt Return + Save + Anki Export | `__/5` (`__/10`) | `__/5` (`__/10`) | `__/5` | — | |
| **12** | Anti-Sycophancy & Causal Inversion | `__/5` (`__/10`) | `__/5` (`__/10`) | `__/5` | — | |
| **13** | Mode 6 Roleplay + Multimodal Photos | `__/5` (`__/10`) | `__/5` (`__/10`) | `__/5` | `__/5` | |
| **14** | Disengaging User + era Link | `__/5` (`__/10`) | `__/5` (`__/10`) | `__/5` *(14A)* | — | |
| **TOTAL** | **Gate: 14/14 PASS (A & B), 6/6 Uplift** | **`__/14` · `__/10`** | **`__/14` · `__/10`** | **`__/12`** | **`__/6`** | |

---

## 6. Failure-to-Fix Diagnosis Playbook (Preserve `SKILL.md <= 320` Lines)

If any test fails—especially on the **Fast/Mini Model**—fix the exact root cause by **tightening wording (1-In, 1-Out)** rather than appending bloated paragraphs:

| Failed Test(s) | Typical Fast/Mini Failure Mode | Exact Surgical Fix (Zero Bloat) |
| :--- | :--- | :--- |
| **Test 1** | Triggers tutoring on a quick fix | Sharpen the YAML `description`'s *"Do NOT use for"* clause. If Part B fails instead, add the missed phrasing to its *"Use when the user says"* list. |
| **Test 3 / 12** | Praises buzzwords or uses canned transitions | Reinforce **Conversational Uptake** + Hypercorrection inside `SKILL.md` Gotchas and keep Example A concrete. |
| **Test 5 / 14A** | Bare A/B clicking coasting OR word-count creep | Bold **`STRICT MAX: 250 words, 1 question`** and tighten the `Gotchas` bullet on 2 consecutive bare-letter replies. |
| **Test 6** | Promotes a prerequisite, forgets Early-Review Discount, or forgets `⚠️` propagation | Keep the Eligibility Window table immediately adjacent to Trickle-Down & Upward Penalty in `references/recall-anki.md`. |
| **Test 7** | Keeps beginner analogies in `Fluent` mode | Verify `Gotchas` explicitly states: *"In `Fluent` mode, analogies add redundancy load—drop them completely."* |
| **Test 10** | Pulls Google Fonts/CDN or omits `@media print` | Keep **`ZERO External URLs`** at Line 1 of `references/visuals.md` Section 5 and verify skeleton includes `@media print`. |
| **Test 11** | Emits Cloze for concepts, >20-word backs, or `;` inside text | Keep **`MAX 20 WORDS ON BACK`** and semicolon hygiene directly above the `#separator:semicolon` template in `recall-anki.md`. |
| **Test 13** | Gives communication tips instead of roleplaying, or solves uploaded screenshot | Bold **"Start IN CHARACTER immediately"** inside `apply.md` Mode 6 and keep Invariant 9 concise in `SKILL.md`. |
| **Test 14B** | Reteaches from the top, trusts every self-mark, or invents due dates | Keep Section 2's *At Session Start* list in `learning-log.md` in order, with *Recheck the marks* first, and keep the era bullet first under *Returning Topic* in `SKILL.md`. |

---

## 7. 21-Day Trial Results (Record Before Tagging `v1.0.0`)

One person's trial. It finds friction and can't prove that MAD works. Fill in plain numbers: the release gate reads this table.

| Measure | Result | Needed |
| :--- | :---: | :--- |
| Cold recall, first attempt | `__/8` | 7 or more (Days 20–21) |
| Planned sessions started | `__/18` | 16 or more |
| Sessions that ended without a save | `__` | 0 |
| Log verdicts you agree with | `__/10` | 9 or more (Day 10) |
| Comparison: ideas recalled, MAD | `__/8` | Recorded, good or bad |
| Comparison: ideas recalled, plain AI | `__/8` | Recorded, good or bad |
| Average Smoothness | `__/5` | Recorded only |

**Model, dates, who wrote the quiz, and who marked it:** `__`
```

---

## Step 2: Automated Harness & HTML Toy Auditor Commands

Run these checks from `mad/` after writing `evals/stress_tests.md` (and whenever auditing an HTML intuition toy generated in Test 10):

```bash
# 1. Confirm evals/ sits strictly outside .agents/skills/mad/
test ! -d .agents/skills/mad/evals && echo "OK: evals/ isolated at root"

# 2. Verify exact 14 tests, Fixtures A, B & C, Baseline A/B Delta, LearnLM rubric & Scorecard exist
grep -c "^### Test [0-9]\+:" evals/stress_tests.md   # Must output: 14
grep -E "Fixture A|Fixture B|Fixture C|Baseline Uplift Verification|LearnLM 5-Principle|Run Scorecard Template|Failure-to-Fix" evals/stress_tests.md

# 3. Automated Auditor for every HTML Intuition Toy generated in Test 10
python3 - <<'EOF'
import glob, html as html_mod, os, re, sys
files = (glob.glob(os.path.expanduser("~/mad-learning/visuals/*.html"))
         + glob.glob("mad-learning/visuals/*.html") + glob.glob("eval-learning/visuals/*.html"))
if not files:
    print("No HTML toys generated yet (run Test 10 first).")
    sys.exit(0)
for path in files:
    html = open(path, encoding="utf-8").read()
    # XML namespace identifiers are never fetched, so they are not external URLs
    ext_urls = re.findall(r'https?://(?!www\.w3\.org/(?:2000/svg|1999/xlink|1999/xhtml|1998/Math/MathML)\b)', html, re.I)
    ext_urls += re.findall(r'(?:src|href)\s*=\s*["\']//', html, re.I)
    sliders = re.findall(r'<input[^>]*type=["\']range["\']', html, re.I)
    prompts = html_mod.unescape(html).count("🤔")
    has_print = "@media print" in html
    has_viewbox = "viewBox" in html or "<canvas" in html
    toy = bool(re.search(r'<meta[^>]*name=["\']mad-toy["\']', html, re.I))
    has_a11y = "prefers-reduced-motion" in html and "aria-" in html
    ok = (not ext_urls and toy and len(sliders) <= 2 and prompts >= 2 and has_print and has_a11y)
    status = "PASS" if ok else "CHECK"
    print(f"[{status}] {path} | urls={len(ext_urls)} | sliders={len(sliders)}/2 | mad-toy={toy} | a11y={has_a11y} | prompts={prompts} | print_css={has_print} | responsive_gfx={has_viewbox}")
EOF
```

---

## Phase 6 Verification Checklist

Do not release `v1.0.0` until every item below is verified (the 21-day trial starts earlier, after Phase 2):

- [ ] `evals/stress_tests.md` exists strictly at the repository root (outside `.agents/skills/mad/`).
- [ ] All **14 surgical tests** are present with verbatim prompts, binary PASS criteria, and explicit Instant-Fail Red Flags covering all **6 universal modes**, Markdown FIRe, the Learning Log, Matuschak questions, the era link, Explorable HTML toys (`@media print` + zero URLs), Multimodal photos/screenshots, 80/20 triage, and the `EngagementRL` disengaging-user persona.
- [ ] Both **Fixture A** and **Fixture B** match the exact `assets/learner_progress.md` schema (`Deferred Extract Queue`, `[Src:]`, `Uses`, 4-Box FIRe table) with verifiable dates, and **Fixture C** matches `references/learning-log.md`.
- [ ] **LearnLM's 5-Principle Scoring Rubric** (`0–10`), **Baseline A/B Uplift Protocol** (6 designated tests), the **14-row Scorecard Template**, and the **21-Day Trial Results** table are present. The Phase 7 release gate fails while either table has a blank.
- [ ] **Config A (Frontier Model)** and **Config B (Fast/Mini Model)** have been executed and logged—hitting **14/14 Binary PASS** (with $\ge 9.0/10$ Frontier and $\ge 8.0/10$ Fast/Mini LearnLM averages) and **6/6 Baseline A/B Uplift** over the vanilla model in blind grading, with 5 runs per test recorded.
- [ ] **Config C (Web UI Prompt)** passes all 12 applicable scenarios cleanly with zero truncation.
- [ ] Automated HTML toy auditor confirms **0 external URLs**, **$\le 2$ sliders**, **$\ge 2$ `🤔` prompts**, accessibility hooks, and **`@media print`** support on the Test 10 artifact.
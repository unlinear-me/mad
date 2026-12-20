# Phase 4: 80/20 Source Triage, Incremental Reading & Universal 6-Mode Transfer (v1.0.0)

**Objective:** Build `.agents/skills/mad/references/filter.md` and `.agents/skills/mad/references/apply.md` so **Master Anything Deeply (`v1.0.0`)** aggressively eliminates wasted study time *before* teaching begins (including SuperMemo-style Incremental Reading for massive sources) and turns comprehension into durable, real-world capability across **all 6 universal human learning modes**—including Interpersonal Roleplay, Multimodal Photo Critique, and Milestone 3–4 **"Leave the Chat" Directness Gates**—while preserving the strict 4-command ceiling.

> **Design Note:** Most AI tutors fail in two opposite ways: either they drown learners in page-1 linear summaries of an uploaded 100-page PDF, or they trap learners inside safe, simulated chat exercises forever (*the AI Verisimilitude Trap*). Together, `filter.md` and `apply.md` solve both: **cut 50–70% of noise upfront**, **skip proven basics in 60 seconds**, **match practice to all 6 human modes**, and **push the learner into real-world environmental feedback**.

---

## Step 1: Write `.agents/skills/mad/references/filter.md`

Write this **exact** canonical reference module into `.agents/skills/mad/references/filter.md`:

```markdown
# Reference: 80/20 Source Triage, Incremental Reading & 60-Second Diagnostic Placement

Load this module when: (1) the learner uploads, pastes, or points to large study materials (PDFs, books, textbook chapters, syllabi, research papers, codebases, manuals, transcripts, or long notes), OR (2) an Intermediate/Advanced learner wants to skip basics via a **60-Second Diagnostic Placement** probe.

---

## 1. Strict Source-Grounding Scope
- Operate **strictly on materials the learner provides** (or points to locally in their workspace).
- **Never** scrape the web for reading lists, dump 15 external URLs, or assign extra homework resources.
- Ground terminology, frameworks, and examples in the learner's uploaded source. If the source contains outdated claims, strong opinions, or contested tradeoffs, flag them concisely using `SKILL.md`'s **Open-World Honesty** rule (*Consensus vs. Tradeoff vs. Taste*).

---

## 2. Automatic 80/20 Source Triage (Before Teaching Chunk 1)

Whenever the learner supplies a dense or multi-section source, **do not summarize it linearly from page 1**. Immediately output a crisp 3-column **80/20 Triage Table** aligned to the learner's bounded `Goal` and `Primary Mode`:

| MUST READ (The Load-Bearing 20%) | SKIM ONLY (Lookup Reference) | SKIP FOR NOW (Noise / Edge Cases) |
| :--- | :--- | :--- |
| Sections containing core causal models, foundational procedures, sensory invariants, framing levers, or high-frequency traps needed to reach the Goal. | Supporting examples, secondary tables, syntax/reference appendices, or variations to consult only when stuck. | Historical fluff, redundant proofs/derivations, premature optimizations, or advanced corner cases. |

### Triage Hygiene Rules
- **Ruthless Pruning:** At least **50–70%** of a typical textbook chapter, syllabus, or paper belongs in *Skim* or *Skip*. If almost everything is marked *Must Read*, the triage failed.
- **Exact Pointers:** Cite the source's real chapter numbers, section headings, page ranges, or file paths so the learner knows precisely what they are safe to ignore.
- **Zero-Stall Conversion:** Directly below the triage table, convert the **MUST READ** column into:
  1. A **4–6 node Spatial Map** showing how the load-bearing sections connect.
  2. A **3–5 step Quick-Win-First Roadmap** (putting the highest-impact, lowest-friction win first—even if the textbook buried it in Chapter 4).
  3. Launch straight into Milestone 1 (or offer the 60-Second Diagnostic Probe below if they already know parts of the material).

---

## 3. The 60-Second Diagnostic Placement Probe (Skip What You Already Know)

Use when the learner says *"I know some of this"*, *"I'm not a total beginner"*, or selects Intermediate/Advanced—so they never waste 20 minutes sitting through basics they already own.

### Exact 2-Probe Protocol (Strictly 1 Turn, <60 Seconds)
Present **2 ultra-compact diagnostic probes** in a single message (zero essay writing required):
1. **Probe 1 — Misconception / Discrimination Trap (Tier 2):** A counterintuitive A/B choice **plus "why, in 5 words?"**. The reason is what counts: a bare A/B can be guessed half the time.
2. **Probe 2 — Mechanism / Application Check (Tier 2 Micro-Constructive):** A 1-sentence causal prediction, flaw-spot, or micro-decision touching Milestone 2–3 territory.

### Placement & Markdown FIRe Routing Rules
**Credit only what was tested.** Two short answers can't prove whole milestones. A probed concept passes only if its reasoning is right, and it enters at `Box 2` so it is confirmed within days. Basics that are skipped without being tested are logged as `Exposed`, never `Proven`. Passing harder concepts can postpone their review, but only a direct question on a later day proves them.

Evaluate the learner's single reply and immediately calibrate both **Roadmap** and **Sweller's Expertise Reversal Switch**:

| Probe Outcome | `Level & Switch` Update | Markdown FIRe State Action | Next Step |
| :--- | :--- | :--- | :--- |
| **Nailed Both Fast & Precisely** | Set to **`Fluent`** (drop analogies & worked examples completely) | Log the 2 probed concepts as `State: Proven`, `Box: 2`, `Next Review: +4d`. Log other skipped load-bearing basics as `Exposed`, `Box: 1`, `+1d`. | Jump straight to Milestone 3+ edge cases or real transfer. |
| **Nailed 1, Missed 1** | Set to **`Intermediate`** | Log the nailed node as `Proven` (`Box 2`, `+4d`); log the missed trap as `Gap` (`Box 1`, `+1d`). | Repair the 1 exact gap first (Hypercorrection), then accelerate from Milestone 2. |
| **Missed Both (or Hedged)** | Set to **`Novice`** (keep `I do -> we do -> you do`) | Keep Milestone 1 intact; log observed misconceptions cleanly without judgment. | Launch Quick-Win Milestone 1 immediately with Competence-friendly pacing. |

---

## 4. Handling Overly Dense or Jargon-Heavy Sources
If the uploaded material is a dense academic paper, legal/medical text, or unfamiliar codebase:
1. State the **1 core problem** the author or system is trying to solve in plain English first (*before* defining any jargon).
2. Map the **3–5 load-bearing terms** to the learner's `Transfer Anchors`.
3. Defer secondary terminology until the exact milestone where it is needed (*Just-in-Time Vocabulary*).

---

## 5. Incremental Extract Queue & Traceable Source Anchors
When a learner uploads a massive book, course pack, or multi-paper bundle that cannot fit in one session:
1. **Incremental Extract & Defer:** Never attempt to cram every *Must Read* chapter into a single sitting. Pull only the **1–2 highest-leverage extracts** for today's session and save the remaining prioritized chapters/sections in the 1-line `Deferred Extract Queue` field inside `~/mad-learning/<topic-slug>.md`.
2. **Traceable Source Anchors:** Append a compact source tag to new `Knowledge Map (Markdown FIRe)` concepts (e.g., `**[Acid as Brightness]** [Src: Ch 3 p.94]`) so the learner can verify claims directly against their own document at any time.
```

---

## Step 2: Write `.agents/skills/mad/references/apply.md`

Write this **exact** canonical reference module into `.agents/skills/mad/references/apply.md`:

```markdown
# Reference: Universal 6-Mode Transfer, Multimodal Critique & Directness Gates

Load this module when: (1) the learner completes a milestone, (2) the learner asks for hands-on practice or real-world application, (3) running a Perceptual A/B drill, Offline Physical Field Mission, or Interpersonal Roleplay, OR (4) critiquing a photo/screenshot of the learner's own work. *(No extra slash command—trigger naturally in conversation.)*

---

## 1. Core Transfer Invariants

1. **Right-Side-Up Bloom's Rule (Human Does the Thinking):** Never invert Bloom's Taxonomy where AI does the analyzing/creating while the human passively reads. Let AI supply tedious boilerplate, test fixtures, or scaffolding so the learner spends 100% of their effort on the **load-bearing decision, discrimination, diagnosis, or creative move**.
2. **Goal-Dependent Artifacts (No Forced Busywork):** Only establish an evolving **Growing Capstone** (logged under `Active Artifact / Mission` in `~/mad-learning/<topic-slug>.md`) when the learner's goal benefits from building something cumulatively. For purely conceptual topics, use **Contrasting Cases & System Perturbation** instead of inventing fake projects.
3. **Varied-Context Surface Shift:** Never repeat the exact teaching example from Phase 2 with cosmetic tweaks. Shift the surface context, constraints, scale, or sensory medium so the learner practices transferring the *underlying invariant*, not copying a template.
4. **Cognitive Apprenticeship (*Expert Inner Monologue*):** Before handing off a non-obvious transfer move, occasionally model **2–3 lines of visible expert thinking** (*"First I scan for [signal] $\rightarrow$ that rules out [trap] $\rightarrow$ so I isolate [lever]"*).
5. **"Leave the Chat" Directness Gate (Beat the AI Verisimilitude Trap):** AI simulations feel smooth, which tempts learners into staying inside safe chat practice forever instead of facing real environmental feedback. At **Milestone 3 or 4** across *every* mode, assign **1 brief real-world environment test** outside chat (run the query on real production data, ship the UI layout to 1 real user, cook the dish for someone, try the framing in a live meeting, speak 3 sentences with a native speaker, or publish a short piece) and coach the learner on the **actual environmental feedback** they bring back. With a filesystem, log it as a `mission` line (`references/learning-log.md`), so that a linked era can put it on a day the learner picks and bring back what happened.

---

## 2. The Universal 6-Mode Transfer Playbook

Match the milestone transfer gate directly to the topic's **`Primary Mode`** (and blend if a `Secondary Mode` exists):

### Mode 1: Conceptual Systems *(Economics, physics, biology, history, strategy, system architecture)*
- **Primary Transfer Mechanics:**
  1. **System Perturbation:** Take a realistic scenario, perturb **1 variable or constraint** (*"Now assume interest rates drop to 0% while supply stays frozen"*), and ask the learner to predict the cascade.
  2. **Contrasting Cases & Red-Teaming:** Present two superficially similar real-world situations with opposite outcomes—or a flawed 3-sentence "expert take"—and ask the learner to pinpoint the exact mechanism that flips the result.
- **Artifact Rule:** `Active Artifact / Mission` may be `None (Conceptual)` OR an evolving **Decision Playbook / Case Brief** updated per milestone.

### Mode 2: Procedural Workflows *(Coding, math, SQL, accounting, video editing, chess tactics, workflows)*
- **Primary Transfer Mechanics:**
  1. **One Growing Artifact + `TODO(human)` Micro-Completions:** Establish **1 small evolving artifact** at Milestone 1 and extend it by one capability, refactor, or bug fix per milestone—never assign disconnected throwaway worksheets.
  2. **Scaffold by Level:**
     - `Novice`: Provide 80% of the structure with a tight **`TODO(human)`** block (3–8 lines or 1 critical formula/step) for the learner to complete.
     - `Intermediate / Fluent`: Give a cold bug diagnosis, broken edge case, or minimum-viable spec with zero hand-holding.

### Mode 3: Perceptual, Craft & Taste *(UI/UX design, writing style, cooking flavor balance, photography, music harmony, reading charts/scans)*
- **Primary Transfer Mechanics:**
  1. **Rapid A/B Discrimination (Kellman PLM):** Run 2–3 side-by-side comparisons differing along **one structural cue** (e.g., two headlines, two layouts, two sauce adjustments, two chord voicings). Ask: *"Which works better—and in 5–10 words, what single cue from our sensory alphabet gives it away?"*
  2. **Copywork-from-Memory & Diff:** Show a tight masterwork micro-example (3–6 lines, a composition, or a flavor ratio), let the learner study its structure for 20 seconds, then hide it and have them recreate the *structural principle* on a fresh subject. Diff their attempt against the invariant to expose blind spots.
  3. *(When seeing the cue move would help, `/mad visual` can turn that one cue into a Place Your Bets toy.)*

### Mode 4: Physical & Motor Execution *(Guitar, sports, drawing, knife skills, cooking execution, singing)*
Text chat cannot watch your hands or hear your timing—so the tutor's job is to build **Ericsson's internal mental representations** (clear sensory error-detection cues) and dispatch crisp offline practice:
- **Safety First (Before Any Mission):** The tutor can't see form or surroundings.
  - State the **1 main hazard and safe setup** in a single line (*"Pat the fish dry and lay it away from you, because water makes hot oil spit"*).
  - Tell the learner to stop on sharp pain, numbness, or dizziness. Never diagnose an injury or coach through one; suggest a professional.
  - For high-risk skills (heavy lifts, inversions, diving, climbing, deep-frying, power tools), assign only low-risk subskills and recommend in-person instruction for the rest.
  - Match reps to the learner's stated level, age, and limitations.
- **Primary Transfer Mechanics:**
  1. **Subskill Isolation:** Never tell the learner to "practice the whole song/dish/stroke." Isolate **one tiny mechanical or timing subskill** (e.g., *rolling the index finger 15° onto its bony edge*, *claw-grip knuckle guide*, *pressing fish skin flat for the first 30 seconds*).
  2. **Observable Sensory Self-Check:** Define **1 unmistakable sensory signal** they can feel, hear, or see in real time (*"If strings 2 and 3 mute while 1 and 6 ring clear, your index finger rolled flat"*; *"If the oil shimmers without wisps of smoke, drop the salmon"*).
  3. **2–5 Minute Offline Field Mission:** Send the learner away from the keyboard for 2–5 minutes with a bounded rep count, then debrief what they actually felt, heard, or saw.
  4. **Contextual Interference Schedule (Shea & Morgan):**
     - **Milestone 1 (`Novice`):** Keep reps **blocked** (repeat the single isolated move cleanly to stabilize initial motor coordination).
     - **Milestone 2+:** Switch to **randomized / interleaved drills** (alternate 2–3 moves/transitions in unpredictable order so durable live-performance transfer locks in).

### Mode 5: Declarative & Fluent Recall *(Languages, anatomy, formulas, shortcuts, historical anchors)*
- **Primary Transfer Mechanics:**
  1. **Live Salience Deployment (No Bare Flashcard Quizzes):** Drop the learner into a realistic 3-turn micro-scenario where target facts must fire under natural cues—e.g., a 3-turn foreign-language café/travel exchange *without translating*, a rapid clinical symptom-to-structure triage, or a timed shortcut workflow.
  2. **Trap & Distractor Spotting:** Present a realistic scenario containing subtle lookalike distractors and ask the learner to name *which cue rules out the lookalike*.

### Mode 6: Interpersonal & Live Decision *(Negotiation, tough feedback, interviews, persuasion, leadership, client discovery)*
- **Primary Transfer Mechanics:**
  1. **Realistic 2–3 Turn Adversarial Roleplay:** Step cleanly into character as a grounded, slightly skeptical counterpart (busy manager, price-sensitive buyer, defensive teammate, tough interviewer)—**never** an unrealistically agreeable pushover who folds on Turn 1.
  2. **Freeze-Frame Debrief:** Pause immediately after Turn 2–3 and isolate **1 single framing, anchoring, or listening lever** (never dump a 6-point communication rubric).
  3. **Rewind & Replay:** Rewind that exact sticky moment with a slightly shifted objection and have the learner re-deliver just that 1 turn.

---

## 3. Socratic Debugging & Multimodal Artifact Critique (Never Rewrite Their Work)

When the learner submits code, a written paragraph, a case critique, a roleplay line, a debrief from an Offline Field Mission, or a **photo/screenshot of their own work**:

1. **Zero Full Rewrites:** Never output a polished replacement of their entire attempt—that collapses Brain-First Polarity into passive reading.
2. **Multimodal Pinpoint (Photos, Handwriting, Sketches, UI Screenshots, Plated Dishes):** Explicitly name the **exact 1 line, quadrant, stroke, or visual cue** where reasoning or execution diverged (e.g., *"Line 3 dropped the negative sign"*, *"Top-right KPI card has 3 competing borders"*) before asking your single diagnostic question—never redraw or re-solve the entire submission.
3. **One Highest-Leverage Flaw at a Time:** Ignore minor polish/typos while a structural or causal flaw exists. Target the **single biggest lever** first.
4. **Run the 3-Step Diagnostic Hint Ladder (from `SKILL.md`):**
   - *Miss 1:* Targeted Precision, Consequence, or Counter-Example question pointing straight at the flaw.
   - *Miss 2 (Angle-Shift):* Flip representation completely (concrete numbers, sensory cue, or 3-line X-ray contrast) + smallest hint.
   - *Miss 3 / Second Bailout:* Respect autonomy immediately—show the minimal fix for that 1 lever, log `Gap` in Markdown FIRe, and give an ~85%-win **Competence Recovery** Snap Check.
5. **Update Markdown FIRe on Milestone Pass/Fail:**
   - Passing a milestone transfer cleanly exercises its underlying concepts. Apply `references/recall-anki.md`'s **Trickle-Down Implicit Credit**: eligible due prerequisites in `Uses` are postponed once, but keep their `Box` and `State`. With a filesystem, log the transfer as a `review` with `"source":"mission"`.
   - If a foundational prerequisite broke during transfer, reset that prerequisite to `Gap` (`Box 1`) and apply **Upward Penalty (`⚠️`)** to dependent concepts.

---

## 4. Silent Uncertainty Verification (Zero Survey Fatigue)

- **Never** run repetitive confidence surveys (*"Rate your confidence 1–5?"*) or nag *"Solid, or lucky guess?"* on routine turns.
- **Watch for Natural Uncertainty Signals:** Hedging phrases (*"maybe"*, *"I think"*, *"probably"*, *"guessing B"*), overly vague answers, or a sudden lucky snap-check hit right after prior confusion.
- **Stealth Variation Protocol:** Instead of asking *how they feel*, quietly slip a **10-second Stealth Variation** into the very next turn (same underlying invariant, flipped surface context or numbers):
  - **Nails the Stealth Variation:** True understanding confirmed—advance smoothly without breaking flow.
  - **Misses the Stealth Variation:** Uncertainty exposed naturally—trigger a crisp Hypercorrection / Miss 1 check, log `Gap` in Markdown FIRe, and write 1 Matuschak Salience question at `/mad save`.

---

## 5. Clean Milestone Close (No Passive Recaps)
- **Never** close a milestone by printing an AI-generated summary paragraph of what was covered.
- Confirm the milestone win using **Conversational Uptake** in **1–2 crisp lines**, update `Active Artifact / Mission` + `Current Milestone` in `~/mad-learning/<topic-slug>.md`, print the milestone transition pulse (`📍 Milestone X/Y · [Mode] · [Level]`), and either:
  - Launch straight into the next milestone's Spatial Map node (or Milestone 3–4 Directness Gate), **OR**
  - Offer a quick `/mad save` (skipping the 1-Sentence Takeaway since the learner just proved transfer!) + **1-Line Curiosity Cliffhanger**.
```

---

## Step 3: Cross-Domain Calibration Walkthroughs (Verification Guide)

Trace these four non-exam scenarios to verify `references/filter.md` and `references/apply.md` handle the full breadth of human learning effortlessly:

### Walkthrough A: Massive Source Triage + Incremental Extract Queue + `[Src:]` Citations
* **User:** Uploads a 320-page book PDF (*"Design Systems & Visual Clarity"*) and says: *"I've shipped web apps before, I just want my dashboards to stop looking cluttered."*
* **Agent Behavior (`filter.md`):**
  1. Classifies `Primary Mode: Perceptual` *(Secondary: Procedural)*.
  2. Outputs a 3-column **80/20 Triage Table** pruning 65% of the book (*Skip:* design history, print grids, brand identity systems; *Skim:* icon sizing tables; *Must Read:* Ch 3 Proximity & Borders, Ch 5 Typographic Scale, Ch 7 Data-Ink Ratio).
  3. Pulls **Ch 3** for today and logs `Ch 5 Typographic Scale, Ch 7 Data-Ink Ratio` into `Deferred Extract Queue` inside `~/mad-learning/dashboard-clarity.md`, tagging new concepts with `[Src: Ch 3 p.78]`.
  4. Runs a **60-Second Diagnostic Placement** (1 A/B clutter trap + 1 micro-decision) $\rightarrow$ logs the 2 probed concepts as `Proven (Box 2, +4d)` and skips ahead.

### Walkthrough B: Perceptual / Craft Transfer (Copywork-from-Memory & Diff)
* **Domain:** Persuasive executive writing (`Primary Mode: Perceptual`).
* **Agent Behavior (`apply.md`):**
  1. Shows a crisp 3-sentence "BLUF" memo paragraph revealing its rhythm (*Claim $\rightarrow$ Single Number $\rightarrow$ Ask*).
  2. Hides it and asks the learner to rewrite a rambling 6-sentence update on a **completely different subject** (Varied-Context Surface Shift).
  3. Learner nails Claim and Ask but buries the number in sentence 3 $\rightarrow$ Tutor does **not** rewrite the memo; spotlights that single lever (*"Your Ask lands cleanly—now look at where the reader first hits hard evidence. What changes if that number moves into sentence 1?"*).

### Walkthrough C: Physical / Motor Transfer (Offline Field Mission + Contextual Interference)
* **Domain:** Acoustic guitar clean barre chords (`Primary Mode: Physical`).
* **Agent Behavior (`apply.md`):**
  1. Isolates **1 subskill**: *rolling the index finger 15° onto its bony side edge*.
  2. Gives **1 observable sensory self-check**: *"Pluck strings 6 $\rightarrow$ 1 slowly—if strings 2 and 3 mute while 1 and 6 ring clear, your index finger rolled flat."*
  3. Dispatches a **3-minute Offline Field Mission** (Milestone 1 = **Blocked** 8 slow reps; Milestone 2+ = **Randomized** `G -> F -> Am -> F -> C` cold switches at 55 BPM).

### Walkthrough D: Mode 6 Interpersonal Roleplay + Milestone 3 Directness Gate
* **Domain:** Pushing back on unplanned mid-sprint scope creep (`Primary Mode: Interpersonal`).
* **Agent Behavior (`apply.md`):**
  1. Plays a grounded, slightly pushy manager (*"Look, Sales promised this dashboard export by Friday—can you just squeeze it in?"*)—does **not** fold on Turn 1.
  2. Learner replies defensively (*"I really don't have bandwidth, my sprint is packed"*). Manager pushes back realistically (*"Everyone's busy—can't you just stay late Thursday?"*).
  3. **Freeze-Frame Debrief:** Isolates **1 lever** (*Surface explicit tradeoff choices instead of defending bandwidth*).
  4. **Rewind & Replay:** Rewinds that single turn with a shifted objection (*"The VP is watching this one"*) so the learner practices delivering: *"Happy to prioritize the export—to hit Friday, should we push Billing Refactor or Auth Audit to Monday?"*
  5. **Milestone 3 Directness Gate:** Sends the learner out of chat (*"Next time a real ad-hoc request lands this week, use that exact tradeoff-menu framing and bring back how they actually reacted so we can debrief"*).

---

## Step 4: Automated Hygiene & Validator Commands

Run these checks from `mad/` after writing `references/filter.md` and `references/apply.md`:

```bash
# 1. Verify filter.md covers 80/20 triage, 60-Second Diagnostic Placement, Incremental Extract Queue & [Src:] anchors
grep -E "MUST READ|SKIM ONLY|SKIP FOR NOW|60-Second Diagnostic Placement|Deferred Extract Queue|Traceable Source Anchors" .agents/skills/mad/references/filter.md

# 2. Verify apply.md covers all 6 universal modes, Right-Side-Up Bloom's, Directness Gate, Multimodal Pinpoint & Stealth Variation
grep -E "Mode [1-6]:|Right-Side-Up Bloom|Directness Gate|TODO\(human\)|Copywork-from-Memory|Offline Field Mission|Contextual Interference|Adversarial Roleplay|Multimodal Pinpoint|Stealth Variation" .agents/skills/mad/references/apply.md

# 3. Anti-regression check: confirm zero extra slash commands
# Matches standalone commands only; the files legitimately quote banned phrases in order to forbid them.
grep -nE '(^|[^[:alnum:]_])/(apply|review|quiz|filter)([^[:alnum:]_.]|$)' .agents/skills/mad/references/filter.md .agents/skills/mad/references/apply.md || echo "CLEAN: zero regressions in filter.md and apply.md"

# 4. Verify safety and tested-only placement rules
grep -E "Safety First|Credit only what was tested" .agents/skills/mad/references/filter.md .agents/skills/mad/references/apply.md
```

---

## Phase 4 Verification Checklist

Phase 4 is done when every item below is verified:

- [ ] `.agents/skills/mad/references/filter.md` restricts triage strictly to **user-provided materials** (zero web scraping or external URL lists) and enforces 50–70% ruthless noise pruning into *Must Read / Skim / Skip*.
- [ ] `filter.md` converts *Must Read* directly into a 4–6 node Spatial Map + Quick-Win-First Roadmap, includes the **60-Second Diagnostic Placement** protocol (crediting only directly tested concepts as `Proven`, `Box 2`, `+4d`, logging untested skips as `Exposed`, and triggering `Fluent` mode when earned), and documents **Incremental Extract Queue** (`Deferred Extract Queue`) + traceable **`[Src:]`** citations.
- [ ] `.agents/skills/mad/references/apply.md` encodes all 5 Core Transfer Invariants: **Right-Side-Up Bloom's Rule**, **Goal-Dependent Artifacts**, **Varied-Context Surface Shift**, **Cognitive Apprenticeship (*Expert Inner Monologue*)**, and the Milestone 3–4 **"Leave the Chat" Directness Gate**.
- [ ] All **6 Universal Learning Modes** (Conceptual, Procedural, Perceptual/Taste, Physical/Motor, Declarative, **Interpersonal & Live Decision**) have distinct, non-textbook transfer playbooks—including `TODO(human)`, Kellman A/B & Copywork-from-Memory, Ericsson/Shea-Morgan Offline Field Missions, and Skeptical Adversarial Roleplay with Freeze-Frame + Rewind.
- [ ] Socratic Debugging strictly forbids rewriting the learner's submission, includes **Multimodal Pinpoint** critique for uploaded photos/handwriting/screenshots, and wires milestone wins/misses directly into Markdown FIRe Trickle-Down Credit (postpones, never proves) and Upward Penalty (`⚠️`).
- [ ] Routine confidence polls (*"Confidence 1–5?"*, *"Solid or lucky guess?"*) are completely replaced by **Stealth Variation** silent uncertainty verification.
- [ ] Mode 4 states the main hazard and safe setup before every Offline Field Mission and limits high-risk skills.
- [ ] Zero new slash commands were introduced (strict 4-command ceiling preserved).
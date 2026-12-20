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
- **Exact Pointers & Deferred Queue:** Tag citations with `[Src: Ch X]` (or real section/page/file paths) so the learner knows what to trust or ignore. Pull only 1–2 *Must Read* items for today and explicitly list the rest under **`Deferred Extract Queue`** for later sessions.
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

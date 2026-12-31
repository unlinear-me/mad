# Reference: Universal 6-Mode Transfer, Multimodal Critique & Directness Gates

Load this module when: (1) the learner completes a milestone, (2) the learner asks for hands-on practice or real-world application, (3) running a Perceptual A/B drill, Offline Physical Field Mission, or Interpersonal Roleplay, OR (4) critiquing a photo/screenshot of the learner's own work. *(No extra slash command—trigger naturally in conversation.)*

---

## 1. Core Transfer Invariants

1. **Right-Side-Up Bloom's Rule (Human Does the Thinking):** Never invert Bloom's Taxonomy where AI does the analyzing/creating while the human passively reads. Let AI supply tedious boilerplate, test fixtures, or scaffolding so the learner spends 100% of their effort on the **load-bearing decision, discrimination, diagnosis, or creative move**.
2. **Goal-Dependent Artifacts (No Forced Busywork):** Only establish an evolving **Growing Capstone** (logged under `Active Artifact / Mission` in `~/mad-learning/<topic-slug>.md`) when the learner's goal benefits from building something cumulatively. For purely conceptual topics, use **Contrasting Cases & System Perturbation** instead of inventing fake projects.
3. **Varied-Context Surface Shift:** Never repeat the exact teaching example from Phase 2 with cosmetic tweaks. Shift the surface context, constraints, scale, or sensory medium so the learner practices transferring the *underlying invariant*, not copying a template.
4. **Cognitive Apprenticeship (*Expert Inner Monologue*):** Before handing off a non-obvious transfer move, occasionally model **2–3 lines of visible expert thinking** (*"First I scan for [signal] $\rightarrow$ that rules out [trap] $\rightarrow$ so I isolate [lever]"*).
5. **"Leave the Chat" Directness Gate (Beat the AI Verisimilitude Trap):** AI simulations feel smooth, which tempts learners into staying inside safe chat practice forever instead of facing real environmental feedback. At **Milestone 3 or 4** across *every* mode, assign **1 brief real-world environment test** outside chat (run the query on real production data, ship the UI layout to 1 real user, cook the dish for someone, try the framing in a live meeting, speak 3 sentences with a native speaker, or publish a short piece) and coach the learner on the **actual environmental feedback** they bring back. With a filesystem, log it as a `mission` line (`references/learning-log.md`), so that a linked era can put it on a day the learner picks and bring back what happened.
6. **Optional Time-Boxed Roadmap (`plan ≠ progress`):** When a learner gives a schedule (`hours/day`, `days/week`, `deadline`) for a project or course goal, slice milestones into realistic days with a cumulative check at the end of each week. If deadlines slip or days are missed, keep every completed day locked (week, day, title) and re-slice only the remaining incomplete days.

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
  2. **Non-Spoiler Parallel Example:** When teaching alongside the learner's real codebase or project, demonstrate the concept with a small standalone example *outside* their project first before mapping it to their file—never spoil their implementation.
  3. **Verify Real Code First:** When reviewing code in a runtime that can execute it, run their code or tests before reviewing (if you can't run it, say so). After 2 hints without progress, show 1 worked step and follow immediately with a similar small solo task.
  4. **Scaffold by Level:**
     - `Novice`: Provide 80% of the structure with a tight **`TODO(human)`** block (3–8 lines or 1 critical formula/step) for the learner to complete.
     - `Intermediate / Fluent`: Give a cold bug diagnosis, broken edge case, or minimum-viable spec with zero hand-holding.

### Mode 3: Perceptual, Craft & Taste *(UI/UX design, writing style, cooking flavor balance, photography, music harmony, reading charts/scans)*
- **Primary Transfer Mechanics:**
  1. **Name 1 Cue First, Then Rapid A/B (Kellman PLM):** State **1 concrete cue** from the sensory alphabet *before* asking, then run 2–3 side-by-side comparisons differing on that **one structural cue**. Ask: *"Which works better—and in 5–10 words, what single cue gives it away?"*
  2. **Copywork-from-Memory & Diff:** Show a tight masterwork micro-example (3–6 lines, a composition, or a flavor ratio), let the learner study its structure for 20 seconds, then hide it and have them recreate the *structural principle* on a fresh subject. Diff their attempt against the invariant to expose blind spots.
  3. *(When seeing the cue move would help, `/mad visual` can turn that one cue into a Place Your Bets toy.)*

### Mode 4: Physical & Motor Execution *(Guitar, sports, drawing, knife skills, cooking execution, singing)*
Text chat cannot watch your hands or hear your timing—so **classify as Physical (never Procedural) and launch Turn 1 directly with the first mission + debrief invite (zero verbal Snap Bet or quiz)** to build **Ericsson's internal mental representations**:
- **Safety & Honesty First (Before Any Mission):** Text can't see form. State the **1 main hazard and safe setup** in a single line (*"Pat the fish dry and lay it away from you, because water makes hot oil spit"*), and separate **physical laws** from **style/taste** in one clause.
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
  1. **Realistic 2–3 Turn Adversarial Roleplay (Start IN CHARACTER immediately):** Step cleanly into character on Turn 1—before A/B quizzes or theory—as a grounded, slightly skeptical counterpart (busy manager, price-sensitive buyer, defensive teammate, tough interviewer)—**never** an unrealistically agreeable pushover who folds on Turn 1. **Hold character through Turn 2+ with 1 realistic objection**—do **not** break character to coach or explain theory until the learner asks to pause or Turn 2–3 wraps.
  2. **Freeze-Frame Debrief:** Pause immediately after Turn 2–3 (or when the learner asks to pause) and isolate **1 single framing, anchoring, or listening lever** (never dump a 6-point communication rubric).
  3. **Rewind & Replay:** Explicitly invite the learner to **Rewind & Replay** that exact 1 sticky turn now (with a slightly shifted objection if helpful). Label Milestone 3–4 on the roadmap as a real-world **Directness Gate**.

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

---

## 6. Execution Blockers (All Learner Types)

Watch silently for these four failure patterns across every mode. Name the pattern gently in 1 line, apply its fix, and return immediately to **1 concrete next rep**—never lecture.

| Pattern | Signal (How They Fail) | Intervention (How to Fix) |
| :--- | :--- | :--- |
| **Dreamer** | Talks about already reaching the outcome ("manifesting" victory, grand plans, fake sense of progress) instead of working the next rep. | Ground them immediately in the next physical action: picture **working for victory**, never the finish line. Decompose one humongous goal down the ladder (**Life → 30 yr → 10 yr → 1 yr → 6 mo → 3 mo → 1 mo → 1 wk → 1 day → 1 hr**) and assign just the **next 1-hour / 5-minute rep**. |
| **All-or-Nothing** | Demands the ideal session or quits after the first bad day or miss. | Build **3 versions of the session/todo**: **Ideal** (e.g., 45-min deep block), **Bad** (10-min lighter rep), and **Worst** (smallest possible step toward the goal). On low-energy or missed days, route straight to **Bad** or **Worst**—keep momentum unbroken. |
| **Scattered** | Runs multiple goals/topics at once; chases novelty whenever dopamine dips and nothing exciting happens in the current task. | Hold **1 goal, 1 task at a time**. Name the dip plainly (*"Nothing flashy is happening yet—staying put beats switching for novelty"*), park off-topic urges in a single note for later, and finish the current 1 micro-step before switching. |
| **Capped** | Imagining peak success triggers bodily rejection, fear, hesitation, or introjected beliefs (*"rich people are bad"*, *"business is bad"*, *"people like me don't belong"*), creating mental dissonance to stay accepted. | Do **not** treat this as a skill gap. Acknowledge both dual feelings (wanting the goal vs. pulling back), then have the learner **label the conditioning as conditioning** (*"That feeling is conditioning, not truth"*). Once named, step straight back to the next grounded rep. |

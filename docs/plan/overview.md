# Master Anything Deeply (v1.0.0) — Master Overview & Execution Guide

## 1. Project Identity & North Star

* **Project Name:** Master Anything Deeply (`unlinear-me/mad`)
* **Version:** `v1.0.0` (Universal 6-Mode Mastery, Markdown FIRe Memory, Learning Log & Optional era Link)
* **Type:** Universal `agentskills.io`-Compliant Agent Skill + Zero-Setup Local State + Optional Link to the era Desktop App (modeled in epistemic rigor, honest scope boundaries, and viral clarity after *Reverse Engineer Anything* / `morluto/rea`).
* **Target Domains:** **True All-Rounder Human Skill Acquisition.** Not an exam crammer, not a coding-only tutor, and not a flashcard factory. Engineered to accelerate mastery across **6 Universal Learning Modes**:
  1. *Conceptual Systems* (economics, physics, biology, history, system architecture)
  2. *Procedural Workflows* (coding, math, SQL, accounting, video editing, chess tactics)
  3. *Perceptual, Craft & Taste* (UI design, writing style, cooking flavor balance, photography, music harmony)
  4. *Physical & Motor Execution* (guitar, sports, drawing, knife skills, cooking execution, singing)
  5. *Declarative & Fluent Recall* (languages, anatomy, formulas, shortcuts, historical anchors)
  6. *Interpersonal & Live Decision* (negotiation, tough feedback, interviews, persuasion, leadership)
* **Core Mission:** Turn any AI into a personal mastery engine - build deep intuition and lock it into long-term memory without feeling like homework. Runs across any interface (Claude Code, Antigravity CLI, Codex, Cursor, DeepSeek Harness, ChatGPT Web, Gemini Web, Claude Web) and is designed to beat built-in study modes on three dimensions (a claim to prove, not assume):
  1. **Less Wasted Study Time:** Reduces study waste via 80/20 source triage, Incremental Reading queues, 60-second diagnostic skip-ahead, spatial schema-first encoding, and single-file explorable HTML intuition toys.
  2. **Lasting Retention of the Load-Bearing 20%:** Keeps a per-concept record of what the learner has actually proven, using zero-code **Markdown FIRe** (Hierarchical Spaced Repetition with Implicit Credit & Upward Penalty) plus an append-only **Learning Log**. With [era](https://github.com/unlinear-me/era) installed, era brings the learner back on time and tests them **with the AI off**.
  3. **Zero "Homework" Fatigue & Zero Passive-Click Trap:** Avoids both exhausting essay interrogation and shallow multiple-choice clicking via a **3-Tier Micro-Constructive Rhythm** (35% Snap Checks, 50% Micro-Constructive, 15% Deep Retrieval), **Conversational Uptake**, **Curiosity Cliffhangers**, **Zero-Guilt Return Triage**, and **"Leave the Chat" Directness Gates**.

### How MAD and era Share the Work

**MAD does what needs judgment. era does what needs a clock, a database, or a screen without AI.** A review date in a file does nothing until the learner opens the agent. Some chat apps can now send a reminder at a set time (ChatGPT, Gemini, and Claude's Cowork, checked 2026-12-20), and MAD offers one when era isn't installed. But a reminder only says *come back*: it keeps no record and opens a chat with the AI on. era is already open all day, knows what is due, and asks without AI. Each product works fully without the other.

| Job | MAD alone | MAD + era |
| :--- | :--- | :--- |
| Explaining, questioning, visuals, missions, finding misconceptions | MAD | MAD |
| Writing recall questions **and their answer keys**, before anyone is asked | MAD | MAD |
| Deciding when a concept is due | MAD's boxes | era, the only scheduler |
| Bringing the learner back | The chat app's own reminder, if it has one | era, as a task on today's board |
| Offering the next lesson and real-world missions | MAD's `Resume Hook`, once the learner returns | MAD writes them; era offers them and the learner picks the day |
| Fixing a small slip | MAD | era shows a 1-line reason MAD wrote in advance |
| Recall with the AI off | Offered by MAD, not enforced | era |
| Rebuilding an idea missed on two days in a row, or missed while sure | MAD | era sends the learner back; MAD starts from the actual wrong answer |
| Holding back new ideas when reviews pile up | MAD: none while more than 6 ideas stay due | era measures, MAD obeys |
| Practice that is done, not typed | MAD, as a mission in chat | era times it and asks for 1 sign |
| Noticing that an idea needs new questions | MAD | era counts, MAD writes |
| Showing what the learner still knows | — | era, from answers given without AI |
| Focus time, breaks, sync, history | — | era |

**On the web,** where MAD can't reach the learner's files, they connect by copy and paste: *"save for era"* prints a block for era's **Import from MAD**, and era's **Copy for MAD** sends misses back (era `SPEC-005`).

On a computer, they share one opt-in folder, `~/mad-learning/`, with **one writer per file**, and no code (MAD is MIT, era is AGPL-3.0-only). MAD's side of the contract is `references/learning-log.md` (Phase 2). era's side is `SPEC-001` to `SPEC-006` in the era repository's `docs/specs/`. `SPEC-006` (next lessons, missions, reasons, Sure / Not sure, do-it practice, fresh questions, and the *What you still know* page) is built last, so MAD must work with an era that lacks it. Only learning data crosses: era never shares its general activity log, because whatever MAD reads goes to the model's provider.

---

## 2. Core Cognitive & Product Architecture (The 7 Pillars)

Every rule across `phase_0.md` through `phase_7.md` directly operationalizes one of these seven research-backed pillars. If a rule does not measurably improve one of these pillars (or pass a Without-Skill vs. With-Skill baseline delta), it does not belong in the skill.

| Pillar | Scientific & Product Foundation | Concrete Implementation in *Master Anything Deeply* | Primary Files |
| :--- | :--- | :--- | :--- |
| **1. Brain-First Polarity, Micro-Constructive Rhythm & Uptake** | Bastani et al. (PNAS 2025) field experiment on AI as a crutch; MIT Media Lab EEG preprint (2025, preliminary); Chi & Wylie ICAP; Engagement RL (2026) on passive student messages; Demszky Conversational Uptake. | Always trigger a 5–15s human brain impulse before explaining mechanisms or solving uploaded screenshots. Rotate **35% Tier 1 Snap Checks $\rightarrow$ 50% Tier 2 Micro-Constructive** (*"A or B—and in 5 words, why?"*, `TODO(human)`) $\rightarrow$ **15% Tier 3 Deep Retrieval**. Mirror and build on the learner's own phrasing in sentence 1. | `SKILL.md`, `web-ui/mad-prompt.md` |
| **2. Universal 6-Mode Auto-Router & Directness** | Gagné's outcomes; Kellman's Perceptual Learning Modules (PLMs); Ericsson's mental representations; Shea & Morgan Contextual Interference; Cognitive Apprenticeship; Scott Young's Directness, including his warning that realistic AI practice can replace the real thing. | Silently classify any skill into **Conceptual**, **Procedural**, **Perceptual/Taste**, **Physical/Motor**, **Declarative**, or **Interpersonal** and run its native loop—including offline Field Missions, A/B copywork, and skeptical 2–3 turn roleplays. Enforce a Milestone 3–4 **"Leave the Chat" Directness Gate** so real-world feedback replaces endless AI simulation. | `SKILL.md`, `references/apply.md` |
| **3. Mastery Evidence Contract & Zero-Code Markdown FIRe** | *Reverse Engineer Anything* epistemic separation; Math Academy's Fractional Implicit Repetition (FIRe), Compression & Upward Penalty; Bjork's New Theory of Disuse (Storage vs. Retrieval Strength). | Strictly separate **`Exposed`** (seen today) vs. **`Proven`** (retrieved/applied on a later day, or directly tested in a Diagnostic Placement) vs. **`Gap`** (observed error). Track dependencies (`Uses`) in one unified Markdown table where passing an advanced concept **postpones** the review of eligible prerequisites but never proves them, failing a foundation flags dependents (`⚠️`), and Box 4 (`+45d`) passes archive into a compressed `Permanent Vault` (re-checked every ~6 months; a miss returns the concept to the table as `Gap`). | `assets/learner_progress.md`, `SKILL.md`, `references/recall-anki.md`, `references/learning-log.md` |
| **4. Questions With Keys, AI-Off Recall & the era Link** | Andy Matuschak's Mnemonic Medium (Focused, Precise, Consistent, Tractable, Effortful); Salience/Trigger prompts; Rawson & Dunlosky's successive relearning (recall until correct, then again on later days). | Default to crisp **Conceptual Q&A** across 5 lenses + real-world **Salience Triggers**; restrict **Cloze** to raw syntax/vocab/formulas. Write each question's key before anyone is asked, and log the learner's own words, the verdict, and the hints used. When era is linked, start each session from the answers the learner missed with the AI off. One-way Anki `.txt` export for people who prefer Anki. | `references/recall-anki.md`, `references/learning-log.md`, `README.md` |
| **5. Explorable Intuition Toys, Step-by-Step Reveal & Multimodal Critique** | Ausubel's Spatial Advance Organizers; Paivio's Dual Coding; Bret Victor's *Explorable Explanations*; Nicky Case's *Place Your Bets* & Micro-Puzzles; multimodal pen-and-paper tutoring. | Open every topic with a 10-second **Spatial Map**. Render inline 3–5 line visuals automatically. On `/mad visual`, build one single-file zero-CDN **Interactive HTML Toy** type, ***Place Your Bets*** ($\le 2$ controls, opening `🤔` prediction, optional `Prev/Next` step reveal, and `@media print` 1-page PDF export). Pinpoint single errors on uploaded photos/handwriting without rewriting. | `references/visuals.md`, `SKILL.md`, `references/apply.md` |
| **6. Adaptive Load, Source Triage & Motivation Engineering** | Sweller's Expertise Reversal Effect (Tetzlaff et al., 2025 meta-analysis); SuperMemo Incremental Reading; Self-Determination Theory; Loewenstein's Information Gap & Zeigarnik Effect. | Prune 50–70% of uploaded PDFs/books into *Must Read / Skim / Skip* + `Deferred Extract Queue` with traceable `[Src:]` anchors. Flip `Novice -> Fluent` via **Expertise Reversal Switch** (dropping analogies/hints). Sustain momentum with **Competence Recovery**, **Curiosity Tangents**, **Zero-Guilt Return Triage**, and **Curiosity Cliffhangers**. | `SKILL.md`, `references/filter.md`, `assets/learner_progress.md` |
| **7. `agentskills.io` Craft & Baseline-Delta Validation** | Official `agentskills.io` progressive-disclosure & reasoning-rule standards; Google LearnLM 5-principle rubric; `EngagementRL` disengaging-user testing. | Use reasoning-based rules (*"Do X because Y"*) + explicit `Gotchas` in `SKILL.md` ($\le 320$ lines). Bundle state template inside `assets/` for 1-command `npx skills add` portability. Verify uplift on a **14-Scenario Suite** comparing **Without-Skill Baseline vs. With-Skill** across Frontier, Fast/Mini, and Web UI tiers. | `SKILL.md`, `evals/stress_tests.md`, `README.md` |


### Evidence Notes (What the Research Does and Does Not Show)

Checked 2026-12-20. The last seven rows come from the papers, reports, or guides themselves; the rest from abstracts, project pages, and search summaries, not full reviews of each paper. Do not state these more strongly anywhere in the repo, and do not publish a speed or retention multiplier unless the Phase 6 delayed-quiz comparison has measured it.

| Source | What it supports | Limit |
| :--- | :--- | :--- |
| [Bastani et al., PNAS 2025](https://ideas.repec.org/a/nas/journl/v122y2025pe2422633122.html) | With an unrestricted AI tutor, practice scores rose 48%, but later unassisted exam scores fell 17% against control; a guardrailed tutor largely avoided the harm. | One school, math only. It supports guardrails, not a learning *gain*. |
| [MIT Media Lab preprint, 2025](https://www.media.mit.edu/projects/your-brain-on-chatgpt/overview/) | Suggestive: people who wrote unaided first showed higher recall and connectivity when later given an LLM. | Not peer reviewed; 54 participants, 18 in the final session; essay writing only. |
| [Engagement RL, arXiv 2612.14193](https://arxiv.org/abs/2612.14193) | Says as many as 72% of student messages to Khanmigo were passive short responses or similar; tutors trained on eager simulated students give away solutions to less cooperative ones. | The figure is about *messages*, not multiple-choice clicks. |
| [Tetzlaff et al., *Learning and Instruction* 98, 2025](https://d-nb.info/1398457086/34) | Meta-analysis (5,924 participants): assistance helps novices and can hinder advanced learners. | Secondary coverage reports a weaker effect in language and humanities. |
| [LearnLM / Eedi trial, arXiv 2512.23633](https://arxiv.org/abs/2512.23633) | LearnLM support did about as well as human tutors in a 165-student trial. | Human tutors supervised the AI's messages. |
| [Gollwitzer & Sheeran, 2006](https://cancercontrol.cancer.gov/brp/research/constructs/goal_intent_attain.pdf) | Over 94 tests, deciding in advance when and where to act made people clearly more likely to do it (d = 0.65). It is why the learner picks a day for the next lesson. | Mostly not about studying. |
| [Butler, Fazio & Marsh, 2011](https://pubmed.ncbi.nlm.nih.gov/21989771/) | Confident mistakes are corrected easily at first, but tend to return within a week if the correction is forgotten. It is why a confident miss goes to MAD after one miss. | Lab study with general-knowledge questions. |
| [Butler et al., 2017](https://scholars.duke.edu/publication/1292911) | In four experiments, practising an idea with different questions led to better use in new situations than repeating one question. It is why used-up questions are replaced. | Lab studies. A 2026 classroom study was mixed. |
| [Deslauriers et al., 2019](https://pubmed.ncbi.nlm.nih.gov/31484770/) | Students in active classes learned more but felt they learned less. It is why session smoothness is recorded but doesn't decide the release. | University physics. |
| [Google / Eedi trial, October 2026](https://services.google.com/fh/files/misc/learnlm_oct26.pdf) | 1,179 students in 10 UK schools over 10 weeks. With AI tutoring, about 57% fixed their mistake, against 43% with standard hints and videos, and about 59% against 48% on similar questions more than a week later (exploratory). | **A broad maths test showed no gain,** and tutored students finished 25% fewer units. People approved every AI message. Adding the student's history made no difference, though a bug may explain that, so never present MAD's memory of the learner as a proven benefit. |
| [Oreopoulos et al., 2026](https://edworkingpapers.com/sites/default/files/ai26-1552.pdf) | With 6,000+ pupils, requiring three correct answers in a row raised practice performance by 28.7 points, but gave no gain of its own on a test one week later. AI plus mastery gained about 3 points. AI helped most after mistakes. | The 3-point gain is only marginally significant. It is why MAD counts later-day recall, not same-day streaks. |
| [Liu et al., 2026](https://edworkingpapers.com/sites/default/files/ai26-1598.pdf) | Among 2,379 undergraduates, access to an AI tutor lowered grades by 0.37 SD, and only about 15% used it. | The cause is unclear. It warns that a tutor nobody opens teaches nothing, which is the job era takes on. |
| [Mazza et al., 2016](https://www.gwern.net/doc/psychology/spaced-repetition/2016-mazza.pdf) | Learning in the evening and relearning after sleep halved the relearning trials (3.05 vs 5.80) and left more recalled at six months (8.67 vs 3.35 of 16). | 60 people, word pairs only. |
| [Successive relearning guide (Rawson et al., 2013)](https://www.unh.edu/teaching-learning-resource-hub/sites/default/files/media/2023-06/itow-successive-relearning-dunlosky-greve-badali-wissman-rawson.pdf) | Recalling ideas correctly across several spaced days left over 60% remembered 24 days after an exam, against under 20% for usual study. | Course definitions, in one research programme. |
| [Cepeda et al., 2008](https://escholarship.org/uc/item/0kp5q19x) | With study time equal, the best gap between two sessions was 1 day for a test a week later and 21 days for one a year later. Too long a gap cost much less than too short a one. | Trivia facts, and one review only. It supports waits that start short and grow, not our exact numbers. |
| [Pan & Rickard, 2018](https://sc-pan.github.io/pdf/PR_2018.pdf) | 192 effects: practice questions help with new problems too (d = 0.40), most when early answers are mostly right and feedback explains why. | Without those conditions there was often no benefit. Mostly lab studies. |

**Self-marking is generous.** Adults counted 55% of their wrong answers as right without feedback, and 25% when shown the full definition (Rawson & Dunlosky, 2007, as reported by [Van Loon & Roebers, 2017](https://boris.unibe.ch/108582/8/Van%20Loon%20%26%20Roebers%202017%20ACP.pdf); we haven't read the original). This is why keys are written in advance, and why MAD rechecks answers marked in era.

The other frameworks named above (ICAP, FIRe, Leitner boxes, Matuschak prompts, PLMs, contextual interference) are design inspiration. The 35/50/15 rhythm, the box intervals, and the eligibility windows are our own defaults, not published findings.

**Interval check (a model, not learner data):** simulating 20,000 ideas with FSRS-6's default forgetting curve, recall after one year was about 44% with no review, 69% with reviews on days 1, 7 and 30 only, and 92% with MAD's boxes (about 7 reviews per idea in the first year). It assumes every review is a real attempt to recall.

**Session check (same model):** a learner without era who does 5 sessions a week for a year. *As first planned* (up to 4 new ideas and about 3 checks a session), recall ended at 61%, against 54% with no checks at all, because reviews piled up. With up to 6 checks and no new ideas while more than 6 were due, it was 94%. The cost is fewer ideas taught: about 290 instead of 1,044. **Ideas remembered per study hour stayed about the same**, so this rule makes what is taught last. It doesn't make learning faster, and nothing in the repo may say it does.

---

## 3. Hard Rules for Any AI Model Executing This Plan

Follow these ten non-negotiable engineering constraints across all phases:

1. **Zero Custom Application Software:** Do NOT build React/Next.js apps, local HTTP servers, SQLite/Postgres databases, custom SRS engines, authentication layers, or background daemons. Work that needs a clock or a database belongs to era, which already has both. Dynamic visuals are standalone, zero-dependency `.html` files generated on demand via `references/visuals.md`.
2. **Zero-Reinvention Tool Stack:**
   * **State & Hierarchical Memory:** Native local Markdown stored per topic at `~/mad-learning/<topic-slug>.md` (plus lightweight cross-topic `Permanent Vault` glances across sibling `~/mad-learning/*.md` files).
   * **Learning Log:** Append-only `~/mad-learning/log/<topic-slug>.jsonl`, holding each question, its key, and the learner's own answer.
   * **Scheduling, Reminders & AI-Off Recall (Optional):** The era desktop app, linked only through files in `~/mad-learning/`. Without era, MAD's own boxes run the schedule.
   * **Anki (Optional, One-Way):** `.txt` export (`#separator:semicolon`) on request. No AnkiConnect and no reading back: era does that job without a second scheduler.
   * **Visuals & Explorables:** Self-contained Vanilla HTML/CSS/SVG/Canvas (with `@media print`), Mermaid diagrams, comparison tables, and $\le 80$-char ASCII.
3. **Strict Anti-Bloat & Validator Hygiene (`agentskills.io` Compliant):**
   * `.agents/skills/mad/SKILL.md` **strictly $\le 320$ lines** (target ~160–185 lines) so fast/mini models hold every invariant past Turn 15.
   * YAML frontmatter must include `name: mad`, `license: MIT`, `metadata: version: "1.0.0"`, and `description` **strictly $\le 200$ characters** with the phrases learners actually type (*"teach me"*, *"help me learn"*) plus an explicit negative trigger.
   * `web-ui/mad-prompt.md` **strictly $< 4,000$ characters** (for ChatGPT and Claude Projects and Gemini skills, where the full skill can't be uploaded; their instruction limits aren't published, so it stays short).
   * Zero prompt duplication across IDE configs—`.cursor/rules/mad.mdc` and `.claude-plugin/plugin.json` must remain thin pointers to `.agents/skills/mad/`.
   * Bundle the canonical state template inside `.agents/skills/mad/assets/learner_progress.md` so `npx skills add` ships everything self-contained.
4. **Natural Language Primary + Strict 4-Command Ceiling:** Natural language must always work as the primary interface—never force beginners to memorize commands. Only **4 quiet power-user shortcuts** are permitted across the entire project: `/mad learn`, `/mad visual`, `/mad test`, `/mad save`. They are words after the skill name because installing a skill called `mad` registers only `/mad`; a bare `/learn` would be an unknown command.
5. **Graceful Degradation Everywhere:** Every core feature must work cleanly in *both* stateful CLI/IDE agents (filesystem + optional era link) *and* stateless Web UIs (copy-paste Markdown/Anki blocks + native Canvas/Artifacts). A missing, stale, or broken era file must never stall a session or dump a raw error.
6. **One Private Learner Home:** All learner state lives in `~/mad-learning/`, so progress follows the person rather than the open project, and personal data doesn't land in someone's code repo. The only automatic fallback is `./mad-learning/`, excluded through `.git/info/exclude`.
7. **Silent Self-Check (Zero Setup Nagging):** On first run, the agent checks its runtime capabilities silently (filesystem write access, sibling `~/mad-learning/*.md` files, a live `~/mad-learning/era/schedule.json`) and adapts without lecturing the user about missing plugins.
8. **Reasoning Over Rigid Shouting:** Write instructions explaining *why* a rule exists (*"Do X because Y"*) paired with a crisp `Gotchas` section—models follow reasoned rules with far less drift than walls of all-caps bans.
9. **Build the Smallest Useful Version First:** Follow the four stages in Section 6. Start the 21-day trial as soon as Phases 0–2 pass, so real use decides what the later phases need. A phase counts as done only when every checkbox in its Verification Checklist passes, and nothing ships until all of them do.
10. **No Regression into Rejected Anti-Patterns:** Never re-introduce any item listed in Section 4B below.

---

## 4. Scope Boundaries & Deliberately Rejected Anti-Patterns

### A. In Scope vs. Out of Scope

| WILL BUILD (In Scope) | WON'T BUILD (Out of Scope) |
| :--- | :--- |
| 1 canonical `SKILL.md` ($\le 320$ lines) + 5 progressive-disclosure references (`recall-anki`, `learning-log`, `visuals`, `filter`, `apply`) + bundled `assets/learner_progress.md` | Custom web app, SaaS backend, local Studio server, telemetry, cloud sync, or paid tiers |
| Unified **Markdown FIRe** state (`~/mad-learning/<topic-slug>.md`) with 4-Box + `Permanent Vault`, `[Src:]` anchors, `Deferred Extract Queue` & Cross-Topic Transfer Anchors | Custom Python/JS FSRS engines, two-way Anki sync, Obsidian vault MCP integrations, or sprawling per-concept note folders |
| Universal **6-Mode Auto-Router** (Conceptual, Procedural, Perceptual/Taste, Physical/Motor, Declarative, Interpersonal) + Sweller's Expertise Reversal + Directness Gate | Hardcoded exam-only tracks (SAT/MCAT/Bar), language-only vocab apps, or coding-only curricula |
| 1 zero-CDN **Interactive HTML Toy** type (*Place Your Bets*) + `Prev/Next` Step Reveal + `@media print` PDF export + Mermaid/ASCII fallback | More toy types before the trial shows they are missed, Manim renderers, external CDN JS/CSS libraries, or crowded 10-slider dashboards |
| **Matuschak Conceptual/Salience Q&A** with keys written in advance + append-only **Learning Log** + optional **era link** (due dates, AI-off answers) + one-way Anki `.txt` export | AnkiConnect/MCP sync, NotebookLM briefs, multi-part list flashcards, or cloze-by-default decks |
| Universal packaging (`npx skills add`, Paste-to-Setup agent prompt, 1-level symlink guide, thin Cursor/Claude pointers, `< 4k` Web UI prompt) + REA-grade `README.md` | Duplicated prompt copies across configs, 20+ slash commands, or web-scraping external URL lists |
| LearnLM-graded **14-Scenario Stress Test Suite** (with Without-Skill Baseline A/B Delta & Disengaging User persona) + 21-day cross-domain dogfooding | Automated cloud CI evaluation pipelines or fine-tuning custom model weights |

### B. Deliberately Rejected Anti-Patterns (Do NOT Re-Introduce)

* **No Passive-Click Overload (60%+ Bare Multiple-Choice):** Never let learners coast on single-letter clicking without micro-justification (`Tier 2 Micro-Constructive` is the 50% default).
* **No Every-Turn Essay Interrogation:** Never force paragraph-length typing every turn either—keep Tier 3 Deep Retrieval strictly to ~15% of turns (load-bearing skeleton & resolved `Gap` items).
* **No Split State Lists:** Never maintain separate `Concept Skeleton` and `Active Review Queue` tables—they drift out of sync and break Markdown FIRe dependency tracking. The same goes for due dates: they live in era when it is linked, and in MAD's table when it isn't, never in both.
* **No Turn-1 Meta-Lectures on Pedagogy:** Never preach *"Pulling answers from memory feels harder and that's why it works"* unprompted. Explain in 1 warm sentence *only* if the learner complains.
* **No Every-Turn `📍` Status Banner Spam:** Print `📍` *only* at Session Start, Milestone transitions, and `/mad save`.
* **No Mandatory 3-Question Intake Wall:** Never block learning behind an onboarding form—use a **Zero-Stall Default** and launch straight into a 10-second Spatial Map + Concept 1.
* **No Pedantic "Weasel-Word Blacklists":** Never scold learners for conversational fillers (*"basically"*, *"kind of"*); probe the missing causal link directly.
* **No Mandatory *"Where this analogy breaks down"* Boilerplate:** Include analogy boundaries *only* when the analogy risks a concrete misconception.
* **No Passive AI Recaps or Bulky End-of-Session Brain Dumps:** Never print passive summaries and never demand multi-bullet essays before `/mad save`. Use a frictionless **1-Sentence Takeaway** (skipped after milestone transfer) + **Curiosity Cliffhanger**.
* **No Cloze-By-Default Cards, Box-3 Ceilings, or Survey Fatigue:** Default conceptual cards to Matuschak Q&A (`Basic`), use 4 Boxes (`+1d/+4d/+14d/+45d -> Permanent Vault`), and verify uncertainty silently via **Stealth Variation** instead of *"Confidence 1–5?"* polls. (era's **Sure** and **Not sure** buttons replace its Submit button, so they add no step.)
* **No Credit Without Direct Evidence:** Never mark a concept `Proven` because a harder one that uses it was passed, or because the learner got it right several times on the same day.

---

## 5. Complete Canonical Repository Blueprint (14 Files)

```text
mad/
├── README.md                                  # Outcome-first pitch, 4 example sessions, 3 paths + Paste-to-Setup, era link & Honest Scope
├── LICENSE                                    # MIT License
├── .gitignore                                 # Ignores fallback mad-learning/ state & OS clutter
├── .agents/
│   └── skills/
│       └── mad/
│           ├── SKILL.md                       # Canonical core engine (<= 320 lines, YAML desc <= 200 chars, v1.0.0)
│           ├── assets/
│           │   └── learner_progress.md        # Bundled unified Markdown FIRe state template + Permanent Vault
│           └── references/
│               ├── visuals.md                 # Spatial maps, inline dual-coding, Place Your Bets toy + Step Reveal + Print PDF + ASCII
│               ├── recall-anki.md             # Markdown FIRe engine, Matuschak questions & cards, /mad save, one-way Anki .txt export
│               ├── learning-log.md            # Append-only log format + era link contract (one writer per file)
│               ├── filter.md                  # 80/20 source triage, Incremental Extract Queue, [Src:] citations & 60s Diagnostic Placement
│               └── apply.md                   # Universal 6-Mode Transfer, Multimodal Photo Critique & Milestone 3-4 Directness Gate
├── .cursor/
│   └── rules/
│       └── mad.mdc                 # Thin <=15-line pointer to .agents/skills/mad/SKILL.md (zero duplication)
├── .claude-plugin/
│   └── plugin.json                            # Minimal Claude Code plugin manifest pointing to ./.agents/skills/mad
├── web-ui/
│   └── mad-prompt.md               # Single-file condensed prompt (< 4,000 chars) for web chats that can't take the full skill
└── evals/
    └── stress_tests.md                        # LearnLM-graded 14-scenario suite + Baseline A/B Delta (kept outside .agents/)
```

> **Runtime User Workspace Convention (Generated Locally During Use, Outside Any Repo):**
> * Per-topic hierarchical state: `~/mad-learning/<topic-slug>.md`
> * Append-only learning log (CLI/IDE): `~/mad-learning/log/<topic-slug>.jsonl`
> * Due dates and AI-off answers, written only by era: `~/mad-learning/era/`
> * Generated interactive HTML intuition toys (CLI/IDE): `~/mad-learning/visuals/<topic-slug>-<concept-slug>.html`

---

## 6. Master Phase Index (`phase_0.md` through `phase_7.md`)

Build in four stages, so real use starts early:

| Stage | Build | Why now |
| :---: | :--- | :--- |
| **1** | Phases 0, 1, 2, then **start the Phase 7 trial, with its comparison against plain AI** | `SKILL.md`, one state file, and the recall rules are the smallest version that can teach something and check it a week later. The comparison gives a first real number while changes are still cheap. |
| **2** | Phases 3, 4, 5, in the order the trial shows they are missed. In era: `SPEC-001` and `SPEC-002` | Friction found in week one is cheaper to fix than a module nobody needed. era's two changes help even without MAD. |
| **3** | Phase 6, finish Phase 7, release `v1.0.0`. In era: `SPEC-003` (the folder link), then `SPEC-006` (next lessons, missions, do-it practice, and *What you still know*), and `SPEC-005` (copy and paste for web users) | MAD's release doesn't wait for era. Test 14B covers MAD's side of the link with fixture files. |
| **4** | The delayed-quiz comparison (Phase 6 *Claims Rule*; era `SPEC-004`) | The one-person comparison in Stage 1 can't prove anything; this is the only thing that can show MAD works. The result becomes the README headline, good or bad. |

The phases:

| Phase File | Title | Primary Deliverables | Core Exit Gate |
| :--- | :--- | :--- | :--- |
| **`phase_0.md`** | **Foundation, `agentskills.io` Skeleton & Markdown FIRe Schema** | Full 14-file directory tree, `LICENSE`, `.gitignore`, the shared-folder convention, and bundled `.agents/skills/mad/assets/learner_progress.md` (Unified FIRe table, 6 Modes, `[Src:]` anchors, `Deferred Extract Queue`, 4-Box + `Permanent Vault`, Cliffhanger `Resume Hook`). | Exact `agentskills.io` layout verified; `evals/` isolated at root; bundled `assets/learner_progress.md` passes full schema check. |
| **`phase_1.md`** | **Core Pedagogical Engine (`SKILL.md`)** | `.agents/skills/mad/SKILL.md` ($\le 320$ lines, `v1.0.0`): Reasoning-based Hard Invariants (Brain-First Polarity, Mastery Evidence Contract, 35/50/15 Micro-Constructive Rhythm + Conversational Uptake, Expertise Reversal Switch, Interference Guard, Open-World Honesty, Multimodal Photo/Screenshot Contract), Universal 6-Mode Auto-Router, Zero-Stall Session Loop, `Gotchas`, 4 quiet shortcuts, 2 few-shot dialogues. | YAML validator-safe (`description` $\le 200$ chars, `license: MIT`, `metadata.version: 1.0.0`); all 5 `references/` and `assets/` linked cleanly; zero anti-patterns. |
| **`phase_2.md`** | **Markdown FIRe Engine, Learning Log & era Link** | `.agents/skills/mad/references/recall-anki.md`: Deterministic Markdown FIRe (Trickle-Down Credit that postpones but never proves, Early-Review Discount, Upward Penalty `⚠️`, Stealth Knock-Out, Zero-Guilt Return Triage), Matuschak's 5 Card Properties + 5 Lenses + Salience Triggers, and one-way Anki `.txt` export. `.agents/skills/mad/references/learning-log.md`: append-only log format, era link detection, AI-off miss follow-up, regrading, and unlinking. | Traces A–C are deterministic; every log example is valid JSON; Q&A prioritized over Cloze; MAD works the same with no era folder. |
| **`phase_3.md`** | **Interactive Visuals, Explorable HTML Toys & Printable Boards** | `.agents/skills/mad/references/visuals.md`: 10-second Spatial Advance Organizer, Inline Micro-Dual-Coding defaults, the engineering spec for one toy type, ***Place Your Bets*** + **`Prev/Next` Step Reveal** + **`@media print` 1-Page PDF Board Export** + Mermaid/80-char ASCII fallback. | Toy + Step Reveal + Print PDF specified with zero external resources, $\le 2$ controls, keyboard access, and `🤔` bookends; terminal ASCII $\le 80$ chars. |
| **`phase_4.md`** | **80/20 Source Triage, Incremental Reading & 6-Mode Transfer** | `.agents/skills/mad/references/filter.md` + `.agents/skills/mad/references/apply.md`: Automatic 50–70% pruning triage, `Deferred Extract Queue`, `[Src:]` citations, 60-Second Diagnostic Placement, **Universal 6-Mode Transfer** (Conceptual, Procedural `TODO(human)`, Perceptual A/B & Copywork, Physical Offline Field Missions, Declarative Salience, **Interpersonal Skeptical Roleplay**), Multimodal Photo Critique, Milestone 3–4 **"Leave the Chat" Directness Gate**, and Silent Stealth Variation. | Covers all 6 modes without exam/coding bias; preserves 4-command ceiling; Socratic debugging never rewrites learner artifacts. |
| **`phase_5.md`** | **Web UI Engine, Cross-Platform Packaging & REA-Grade `README.md`** | `web-ui/mad-prompt.md` (`< 4,000` chars), thin `.cursor/rules/mad.mdc` pointer, `.claude-plugin/plugin.json`, and `README.md` (Outcome-first hero, 4 example sessions labeled as examples, 3 paths + **Copy-Paste Agent Self-Setup**, **1-Level-Depth Symlink Guide**, the optional era link, and **Honest Scope Boundaries**). | Web UI prompt strictly `< 4,000` chars; zero prompt duplication across IDE adapters; `README.md` passes 60-second cold-reader setup test. |
| **`phase_6.md`** | **LearnLM-Graded 14-Scenario Suite & Baseline A/B Delta** | `evals/stress_tests.md`: Dual-layer harness (Binary Invariants + LearnLM 5 Principles) across **14 surgical scenarios**—adding **Without-Skill vs. With-Skill Baseline Delta** (6 key tests), **Test 13 (Mode 6 Interpersonal Roleplay + Multimodal Photo/Screenshot)**, and **Test 14 (`EngagementRL` Disengaging Human Persona + era Link)**. | 14/14 Binary PASS on both Frontier and Fast/Mini models + verified Baseline uplift + Web UI pass + clean HTML toy audit. |
| **`phase_7.md`** | **21-Day Cross-Domain Dogfooding, Surgical Pruning & `v1.0.0` Release** | Structured 21-day live validation across 2 contrasting tracks (including Day 7 **Directness Gate**, Day 10 **Multimodal Photo Critique**, Day 13 `>7`-day **Zero-Guilt Return**, and Day 20 **Box 3 cold recall**), 1-in/1-out pruning pass, cold-install smoke test, automated all-in-one release gate script, and `v1.0.0` release tag. | At least 16 of 18 planned sessions started; Day-20/21 recall $\ge 85\%$; the comparison with plain AI recorded, good or bad; 14/14 evals hold after pruning; all automated release checks exit `0`, with the scorecard and trial results filled in; tagged `v1.0.0`. |

---

## 7. Global Definition of Done (`v1.0.0` Release Gate)

- [ ] **True All-Rounder Mastery:** Proves native, non-textbook loops across all **6 Universal Modes** (Conceptual, Procedural, Perceptual/Taste, Physical/Motor, Declarative, Interpersonal) plus Multimodal photo critique and Milestone 3–4 real-world **Directness Gates**.
- [ ] **Zero-Bloat `agentskills.io` Hygiene:** `SKILL.md` $\le 320$ lines; YAML `description` $\le 200$ chars; `assets/learner_progress.md` bundled cleanly; `web-ui/mad-prompt.md` $< 4,000$ chars; strictly 4 quiet shortcuts; zero duplicated IDE rules; zero servers or external JS CDNs.
- [ ] **Hierarchical Memory & Honest Evidence:** Markdown FIRe, Early-Review Discount, Upward Penalty (`⚠️`), `Permanent Vault`, the Learning Log, Matuschak Q&A questions, and offline `.txt` export all verified end-to-end. Nothing is `Proven` without a direct, unassisted, later-day recall (or a direct placement test).
- [ ] **Works With and Without era:** Test 14B passes on fixture files, and deleting `~/mad-learning/era/` leaves MAD fully working on its own boxes.
- [ ] **Proven Uplift Over Baseline & Cross-Model Resilience:** **14/14 PASS** in `evals/stress_tests.md` on both Frontier and Fast/Mini models (each test run 5 times, $\ge 4/5$ to pass), with blind-graded Without-Skill vs. With-Skill uplift.
- [ ] **Smooth-as-Butter Live Proof:** 21 days of cross-domain dogfooding completed with at least 16 of 18 planned sessions started, the plain-AI comparison recorded, zero passive-click drift, zero homework dread, and clean 1-command `npx skills add` + symlink verification.
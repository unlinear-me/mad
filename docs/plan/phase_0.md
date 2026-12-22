# Phase 0: Foundation, `agentskills.io` Skeleton & Markdown FIRe State Schema (v1.0.0)

**Objective:** Establish the exact `agentskills.io`-compliant 14-file repository skeleton, packaging isolation hygiene, runtime workspace conventions, and the canonical bundled **Markdown FIRe** learner state template (`.agents/skills/mad/assets/learner_progress.md`). Every downstream phase (`phase_1.md` through `phase_7.md`) builds directly on the directory paths, epistemic states, and data contracts defined here.

---

## Step 1: Create the Canonical 14-File Directory Tree

Initialize a new repository named `mad/` with the exact structure below. Do not alter folder names or nesting:

- `npx skills add` and 1-level-depth agent runtimes (Claude Code, Codex, DeepSeek Harness, Antigravity CLI, Cursor) discover skills cleanly at `.agents/skills/mad/SKILL.md`.
- Bundling `learner_progress.md` inside `.agents/skills/mad/assets/` (per the `agentskills.io` specification) ensures the canonical state template ships automatically on install.
- Keeping `evals/` strictly at the repository root prevents evaluation fixtures from polluting agent context during installation.

```text
mad/
├── README.md                                  # Populated in Phase 5
├── LICENSE                                    # MIT License (Step 5 below)
├── .gitignore                                 # Ignores fallback mad-learning/ state & OS clutter (Step 5 below)
├── .agents/
│   └── skills/
│       └── mad/
│           ├── SKILL.md                       # Populated in Phase 1 (<= 320 lines, v1.0.0)
│           ├── assets/
│           │   └── learner_progress.md        # Canonical unified Markdown FIRe template (Step 3 below)
│           └── references/
│               ├── visuals.md                 # Populated in Phase 3
│               ├── recall-anki.md             # Populated in Phase 2
│               ├── learning-log.md            # Populated in Phase 2
│               ├── filter.md                  # Populated in Phase 4
│               └── apply.md                   # Populated in Phase 4
├── .cursor/
│   └── rules/
│       └── mad.mdc                 # Thin <=15-line pointer (populated in Phase 5)
├── .claude-plugin/
│   └── plugin.json                            # Minimal Claude Code plugin manifest (populated in Phase 5)
├── web-ui/
│   └── mad-prompt.md               # < 4,000-char Web UI prompt (populated in Phase 5)
└── evals/
    └── stress_tests.md                        # LearnLM-graded 14-scenario suite (populated in Phase 6)
```

### Bootstrap Command

Run this inside your workspace root to scaffold all directories and all 14 placeholder files cleanly:

```bash
mkdir -p mad/.agents/skills/mad/assets \
         mad/.agents/skills/mad/references \
         mad/.cursor/rules \
         mad/.claude-plugin \
         mad/web-ui \
         mad/evals

touch mad/README.md \
      mad/LICENSE \
      mad/.gitignore \
      mad/.agents/skills/mad/SKILL.md \
      mad/.agents/skills/mad/assets/learner_progress.md \
      mad/.agents/skills/mad/references/visuals.md \
      mad/.agents/skills/mad/references/recall-anki.md \
      mad/.agents/skills/mad/references/learning-log.md \
      mad/.agents/skills/mad/references/filter.md \
      mad/.agents/skills/mad/references/apply.md \
      mad/.cursor/rules/mad.mdc \
      mad/.claude-plugin/plugin.json \
      mad/web-ui/mad-prompt.md \
      mad/evals/stress_tests.md
```

---

## Step 2: Define Runtime Workspace & Capability Conventions

These four runtime conventions govern how **Master Anything Deeply** operates inside a learner's local workspace (and are enforced across `SKILL.md` and `references/` in Phases 1–4):

### 1. Per-Topic File Naming & Anti-Sprawl Rule

- **Learner Home:** `~/mad-learning/`, one private folder per person, shared by every project. Storing state in the current directory would split a learner's progress across projects and could commit personal study data to a work repo.
  - If the learner names another folder, use it.
  - If the home folder isn't writable (for example, a sandboxed agent), say so once and use `./mad-learning/`. era can't see that folder unless the learner selects it there, so mention that too. Inside a git repo, also add `mad-learning/` to `.git/info/exclude`, never to the project's tracked `.gitignore`.
- **Learner State Path:** `~/mad-learning/<topic-slug>.md` (strictly lowercase kebab-case, e.g., `~/mad-learning/bond-yields.md`, `~/mad-learning/ui-visual-hierarchy.md`, `~/mad-learning/cooking-flavor-balance.md`, `~/mad-learning/executive-negotiation.md`).
- **Interactive Visuals Path (CLI/IDE only):** `~/mad-learning/visuals/<topic-slug>-<concept-slug>.html` (single-file, zero-dependency HTML intuition toys generated on demand via `/mad visual`).
- **Learning Log Path (CLI/IDE only):** `~/mad-learning/log/<topic-slug>.jsonl` (append-only; see convention 4).
- **Anti-Sprawl Invariant:** Maintain **one** Markdown file and **one** log per topic. Never auto-generate sprawling per-concept note folders, daily journals, or Obsidian-style wikilink vaults unless the learner explicitly requests them.

### 2. Cross-Topic Latticework Scanning (Transfer Anchor Auto-Discovery)

- When starting a brand-new topic in a filesystem-enabled environment, the agent may list filenames inside `~/mad-learning/` and inspect **only** the `Goal`, `Permanent Vault`, and top `Proven` concepts of up to **3 sibling topic files**.
- **Purpose:** Automatically surface verified **Transfer Anchors** from domains the learner has _actually mastered_ (e.g., mapping _audio EQ contrast_ onto _cooking flavor balance_, or _musical tension & resolution_ onto _executive storytelling_).
- **Token Guard:** Never read full tables or histories of unrelated topics—limit cross-topic scanning to filenames + `Permanent Vault` / `Goal` lines only.

### 3. Silent Self-Check & Graceful Capability Tiers (REA Readiness Model)

At session start, the agent silently detects its runtime tier without printing setup warnings or nagging the learner about optional plugins:

| Runtime Tier                  | Detected Capabilities                                                                                                                                                                                                                                               | State, Memory & Visual Behavior                                                                                                                                                                                                                                                                                       |
| :---------------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | :-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Tier A (CLI/IDE + era)**    | Local filesystem read/write + a live `~/mad-learning/era/schedule.json` (convention 4)                                                                                                                                                                              | Everything in Tier B, except that due dates come from era. Starts from the answers the learner missed in era with the AI off.                                                                                                                                                                                         |
| **Tier B (Standard CLI/IDE)** | Local filesystem read/write; no live era link                                                                                                                                                                                                                       | Reads/writes `~/mad-learning/<topic-slug>.md` with full built-in **4-Box Markdown FIRe** scheduling; appends to the Learning Log; writes HTML toys locally; prints an Anki `#separator:semicolon` `.txt` import block when the learner asks for one.                                                                  |
| **Tier C (Stateless Web UI)** | No access to the learner's own files (Claude, ChatGPT, or Gemini on the web), whether MAD was uploaded there as a skill or pasted as a prompt. A web sandbox that can write files still counts as this tier, because those files never reach the learner's computer | Renders interactive HTML toys inline via Canvas/Artifacts (or Mermaid/ASCII); on `/mad save`, prints a clean copy-paste `~/mad-learning/<topic-slug>.md` block + optional Anki `.txt` import block. No Learning Log and no folder link; _"save for era"_ prints a block the learner pastes into era (its `SPEC-005`). |

### 4. Learning Log & the era Link (One Writer per File)

The state file says what MAD currently believes. The log says **why**: each question, the key written before it was asked, and the learner's own words. It is also everything era needs to take over the schedule.

```text
~/mad-learning/
├── <topic-slug>.md          MAD writes    current state, for people
├── visuals/                 MAD writes
├── log/<topic-slug>.jsonl   MAD appends   what was taught, asked and answered
└── era/
    ├── schedule.json        era writes    boxes and due dates
    └── answers.jsonl        era writes    answers given with the AI off
```

- **One writer per file:** MAD never writes inside `era/`, and era never writes outside it. Two programs editing one file would lose data.
- **MAD always writes the log** when it has a filesystem, with or without era, so linking later loses no history.
- **The link is live** only when `era/schedule.json` exists, parses, has `"v": 1` and `"linked": true`, and its `writtenAt` is at most 14 days old. Otherwise MAD behaves exactly as if era didn't exist, and says nothing about it.
- **Dates live in one place:** era's file when linked, MAD's table when not.
- **Private by design:** only learning data goes in this folder. era never puts its general activity log here, because what MAD reads goes to the model's provider.
- **The exact format** is in `references/learning-log.md` (Phase 2), and matches era's `SPEC-003`. Changing a field's meaning raises `v` in both.

---

## Step 3: Populate `.agents/skills/mad/assets/learner_progress.md`

Write this **exact** canonical unified **Markdown FIRe** template into `.agents/skills/mad/assets/learner_progress.md`:

> **Design Rationale:** Keeping concepts, dependency edges (`Uses`), optional source citations (`[Src:]`), epistemic states (`Exposed / Proven / Gap / ⚠️`), 4-Box Leitner dates, and exact misconceptions inside **one unified table** eliminates dual-list state drift on smaller models and unlocks zero-code **Trickle-Down Implicit Credit**, **Early-Review Discount**, and **Upward Penalty Propagation**.

````markdown
# Learner Progress — [Topic Name]

- **Goal:** [Concrete, bounded, verifiable outcome — e.g., "Diagnose & fix flavor imbalance in any home dish by taste"]
- **Primary Mode:** [Conceptual | Procedural | Perceptual | Physical | Interpersonal | Declarative] _(Secondary: [Optional or None])_
- **Level & Switch:** [Novice | Intermediate | Fluent]
- **Transfer Anchors:** [Domains/skills the learner already knows well — auto-enriched from sibling ~/mad-learning/*.md files]
- **Active Artifact / Mission:** [Goal-dependent: Growing Capstone, Copywork Set, Offline Field Mission, Roleplay Script, or "None (Conceptual)"]
- **Deferred Extract Queue:** [Optional: prioritized chapters/excerpts saved from uploaded sources for future sessions, or "None"]
- **Current Milestone:** [Milestone 1 of 4]
- **Resume Hook:** [Exact next micro-step] | **Cliffhanger:** [1-line intriguing paradox or open question for next session]
- **Last Session:** [YYYY-MM-DD]

## Spatial Map (Advance Organizer)

```text
[Root Concept A] ──▶ [Core Mechanism B] ──▶ [Applied Outcome D]
                           │
                           ▼
                    [Edge Case / Trap C]
```
````

## 80/20 Roadmap (Quick-Win First)

- [ ] Milestone 1: [High-impact, low-friction quick win]
- [ ] Milestone 2: [Core mechanism, perceptual cue, or key framing lever]
- [ ] Milestone 3: [Edge cases, contrasting traps, or subskill integration + Directness check]
- [ ] Milestone 4: [Real-world transfer / mastery verification]

## Knowledge Map (Markdown FIRe)

<!-- Active skeleton concepts only (no row limit; past about 40, start a new topic file). Graduate Box 4 passes into Permanent Vault below. -->
<!-- Optional Source Anchor: append [Src: Ch 3 p.42] to Concept when grounded in user-uploaded materials. -->
<!-- States: Exposed (not yet proven) | Proven (recalled/applied directly on a later day) | Gap (observed error) | Append ⚠️ if a prerequisite failed -->
<!-- Boxes: 1 (+1d) | 2 (+4d) | 3 (+14d) | 4 (+45d) -> Permanent Vault | Append "~" to a date postponed by Trickle-Down Credit | If era is linked, Box and Next Review both say "era" -->

| ID  | Concept & 1-Line Mental Model                       | Uses |  State  | Box | Next Review | Gap / Trap |
| :-- | :-------------------------------------------------- | :--- | :-----: | :-: | :---------: | :--------- |
| C1  | **[Concept Name]** — [Crisp <=12-word mental model] | —    | Exposed |  1  | YYYY-MM-DD  | —          |

## Analogies & Sensory Hooks That Clicked

- **[Concept]:** [Analogy, mnemonic, or sensory cue] _(Limit: [Only include if analogy risks a concrete misconception])_

## Permanent Vault (Graduated Concepts)

<!-- Archival compression: once a concept passes Box 4 (+45d), delete its table row and append "ID (Name; Uses IDs; checked YYYY-MM-DD)" here. Never reuse IDs. -->
<!-- Re-check after ~180 days. On any miss, restore the row with the same ID as Gap, Box 1. -->

_(None yet)_

````

---

## Step 4: Canonical Schema Data Dictionary & Epistemic Invariants

Every downstream module (`SKILL.md`, `recall-anki.md`, `filter.md`, `apply.md`, and `web-ui/mad-prompt.md`) **must** obey this exact data contract:

### A. Header Fields
| Field | Allowed Values / Format | Operational Role |
| :--- | :--- | :--- |
| **`Goal`** | 1 bounded, verifiable sentence | Anchors 80/20 pruning and Milestone 3–4 Directness Gates. Replaces vague wishes (*"learn negotiation"*) with testable outcomes (*"push back on mid-sprint scope creep while preserving alignment"*). |
| **`Primary Mode`** | `Conceptual`, `Procedural`, `Perceptual`, `Physical`, `Interpersonal`, `Declarative` (+ optional secondary) | Drives the **Universal 6-Mode Auto-Router** in `SKILL.md` and mode-matched transfer loops in `references/apply.md`. |
| **`Level & Switch`** | `Novice`, `Intermediate`, `Fluent` | Controls **Sweller's Expertise Reversal Switch**. Flipping to `Fluent` immediately strips away analogies, worked examples, and beginner hints in favor of terse canonical edge cases. |
| **`Transfer Anchors`** | Comma-separated known domains | Enables cross-domain mapping from real prior knowledge (auto-enriched from sibling `~/mad-learning/*.md` files). |
| **`Active Artifact / Mission`** | Concrete evolving artifact/mission OR `None (Conceptual)` | Prevents forced busywork on pure conceptual topics while maintaining continuity on capstones, copywork sets, physical drills, or roleplay scripts. |
| **`Deferred Extract Queue`** | 1-line prioritized list OR `None` | Enables SuperMemo-style **Incremental Reading** when a learner uploads a massive book, syllabus, or multi-paper bundle that spans multiple sessions. |
| **`Resume Hook`** | `[Next step] \| Cliffhanger: [Paradox]` | Eliminates cold-start friction and harnesses the **Zeigarnik Effect** so returning feels intriguing rather than obligatory. |
| **`Last Session`** | `YYYY-MM-DD` (ISO 8601) | Always read from the system clock, never guessed. Enforces the $\ge 24$h delayed-recall gate (`Exposed -> Proven`) and triggers **Zero-Guilt Return Triage** automatically whenever $>7$ days have elapsed. |

### B. Knowledge Map (Markdown FIRe) Columns
| Column | Exact Rules & Valid Values |
| :--- | :--- |
| **`ID`** | Monotonic short IDs (`C1`, `C2`, `C3`...). **Never reuse a retired ID** after graduation to `Permanent Vault`, so `Uses` dependency edges remain permanently valid. |
| **`Concept & 1-Line Mental Model`** | `**[Canonical Term]** — [<=12-word core causal/structural model]` (optionally followed by `[Src: Ch 3 p.42]` when grounded in uploaded study files). Always use real field terminology. |
| **`Uses`** | Comma-separated prerequisite IDs (`C1, C2`) or `—` for root primitives. May reference active table rows or graduated IDs in `Permanent Vault`. Powers **Trickle-Down Implicit Credit** and **Upward Penalty Propagation**. |
| **`State`** | Strict **Mastery Evidence Contract** (never equate "explained" with "known"):<br>• `Exposed` — Taught, but not yet recalled directly on a later day (unproven).<br>• `Proven` — Retrieved cleanly or applied unassisted on a **later calendar day** than it was last taught or reviewed (written as "$\ge 24$h" elsewhere; the file stores dates, not times), OR directly tested and passed in a 60-Second Diagnostic Placement. Passing a harder concept that uses it never counts.<br>• `Gap` — Observed causal inversion, confusable mix-up, or a missed review. Stays `Gap` until disproven by fresh varied retrieval.<br>• `⚠️` modifier (e.g., `Proven ⚠️`) — Appended automatically to any concept whose prerequisite in `Uses` regressed to `Gap`. |
| **`Box`** | Integer `1` through `4` mapping to **4-Box Leitner + Archival Graduation**:<br>• `Box 1` $\rightarrow$ `+1 day`<br>• `Box 2` $\rightarrow$ `+4 days`<br>• `Box 3` $\rightarrow$ `+14 days`<br>• `Box 4` $\rightarrow$ `+45 days` (passing Box 4 graduates the concept into `Permanent Vault`).<br>• `era` when the link is live, because era keeps the box. |
| **`Next Review`** | ISO date `YYYY-MM-DD`. Append `~` (e.g., `2026-12-24 ~`) when Trickle-Down Credit postponed it; a postponed date can't be postponed again until the concept is recalled directly. Write `era` when the link is live, so the date is never kept in two places. |
| **`Gap / Trap`** | Crisp 3–8 word note capturing the *exact* observed misconception or confusable pair (e.g., *"Assumed acid = sour only; missed fat balance"*), or `—` when clean. |

### C. Archival Compression Invariant (Context-Rot Prevention)
* Keep the active `Knowledge Map (Markdown FIRe)` table to load-bearing ideas. It has no fixed limit: a concept needs at least 64 days to reach the Vault, so steady learners pass 20 rows within weeks. Past about 40 active rows, start the next part of the subject as its own topic file.
* Once a concept passes `Box 4 (+45d)`, delete its active row and append `ID (Concept Name; Uses IDs; checked YYYY-MM-DD)` to `## Permanent Vault (Graduated Concepts)`.
* The Vault is an archive, not proof of permanent memory. Follow the **Vault Re-Check & Return** rule in `references/recall-anki.md`: re-check after ~180 days, and on any miss restore the row with its original ID and `Uses` as `Gap`, `Box 1`.
* Log **only the load-bearing 20% skeleton**—never clutter the FIRe table with lookup trivia or throwaway syntax.

---

## Step 5: Populate `.gitignore` and `LICENSE`

### 1. Write `.gitignore`
Ensure personal study files, generated HTML toys, dogfood logs, and OS clutter are never committed accidentally:

```gitignore
# Fallback learner state, generated HTML toys & dogfood logs (normally in ~/mad-learning/)
mad-learning/

# OS & Editor clutter
.DS_Store
Thumbs.db
*.swp
.vscode/
.idea/
````

### 2. Write `LICENSE`

Populate `LICENSE` with the standard MIT License text (matching `license: MIT` in `SKILL.md` and `.claude-plugin/plugin.json`):

```text
MIT License

Copyright (c) 2026 Unlinear

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## Reference Illustration: Populated All-Rounder State File (Verification Guide Only)

Do **not** commit this sample to the repository—use it to confirm how `assets/learner_progress.md` supports non-coding, multi-mode, source-grounded learning cleanly:

````markdown
# Learner Progress — Cooking Flavor Balance

- **Goal:** Taste any home-cooked soup, sauce, or stir-fry and fix flatness in under 30 seconds without a recipe
- **Primary Mode:** Perceptual _(Secondary: Physical)_
- **Level & Switch:** Intermediate
- **Transfer Anchors:** Audio mixing (EQ lows/mids/highs), Photography contrast
- **Active Artifact / Mission:** Weekly 3-minute Tasting Calibration (2-spoon A/B adjustment before serving dinner)
- **Deferred Extract Queue:** Salt Fat Acid Heat — Ch 4 Heat (Browning vs. Steaming), Ch 5 Balancing Emulsions
- **Current Milestone:** Milestone 3 of 4
- **Resume Hook:** Balancing bitterness vs. sweetness in charred vegetables | **Cliffhanger:** Why does a tiny pinch of salt make bitter coffee taste _sweeter_ instead of salty?
- **Last Session:** 2026-12-18

## Spatial Map (Advance Organizer)

```text
[Salt: Volume Knob] ──▶ unlocks aroma & suppresses bitterness
        │
        ▼
[Fat: Coat & Carry] ◀── balanced by ──▶ [Acid: Brighten & Cut]
                                                │
                                                ▼
                                    [Heat / Sweet: Contrast]
```
````

## 80/20 Roadmap (Quick-Win First)

- [x] Milestone 1: Diagnose "flat" vs. "under-salted" using the 2-spoon Acid/Salt split test
- [x] Milestone 2: Fat vs. Acid tension (cutting richness without turning a dish sour)
- [ ] Milestone 3: Bitterness, Sweetness & Maillard depth + Directness test (cook & adjust for 1 real diner)
- [ ] Milestone 4: Live multi-lever rescue across 3 mystery imbalance scenarios

## Knowledge Map (Markdown FIRe)

| ID  | Concept & 1-Line Mental Model                                                   | Uses   |  State  | Box | Next Review | Gap / Trap                      |
| :-- | :------------------------------------------------------------------------------ | :----- | :-----: | :-: | :---------: | :------------------------------ |
| C2  | **Acid as Brightness** [Src: Ch 3 p.94] — Sharpens muted flavors like treble EQ | C1     | Proven  |  3  | 2027-01-01  | —                               |
| C3  | **Fat Coats Palate** [Src: Ch 2 p.61] — Carries aromatics; excess needs acid    | C1     | Proven  |  2  | 2026-12-22  | Added more salt instead of acid |
| C4  | **Acid-Fat Equilibrium** — Heavy cream/oil dishes taste flat without acid       | C2, C3 | Exposed |  1  | 2026-12-19  | Over-corrected with vinegar     |
| C5  | **Salt Suppresses Bitterness** — Sodium ions block bitter taste receptors       | C1     |   Gap   |  1  | 2026-12-19  | Thought sugar was only fix      |

## Analogies & Sensory Hooks That Clicked

- **Salt vs. Acid:** Salt is the master volume knob; acid is the high-shelf EQ boost.
- **2-Spoon Test:** Pull two spoonfuls into small bowls—add 1 drop lemon to A, 1 pinch salt to B, taste side-by-side before touching the pot.

## Permanent Vault (Graduated Concepts)

C1 (Salting in Layers; Uses —; checked 2026-12-18)

````

---

## Step 6: Phase 0 Automated Verification Commands

> **Windows:** Run every command block in these specs from Git Bash. If `python3` opens the Microsoft Store or isn't found, use `python` instead, and set `PYTHONIOENCODING=utf-8` so emoji output doesn't crash the script.

Run these checks from `mad/` before moving to Phase 1:

```bash
# 1. Verify all 14 canonical files exist
find . -maxdepth 5 -type f -not -path '*/.git/*' | sort

# 2. Verify packaging isolation: evals/ outside .agents/, learner_progress.md bundled in assets/
test ! -d .agents/skills/mad/evals && echo "OK: evals/ isolated at root"
test -f .agents/skills/mad/assets/learner_progress.md && echo "OK: template bundled in assets/"
test ! -d templates && echo "OK: no orphaned root templates/ folder"

test -f .agents/skills/mad/references/learning-log.md && echo "OK: learning-log.md placeholder present"
test ! -d mcp-configs && echo "OK: no mcp-configs/ (era link uses files, not MCP)"

# 3. Verify all 6 Modes, Deferred Extract Queue, [Src:], FIRe columns & Permanent Vault exist in asset template
grep -E "Interpersonal|Deferred Extract Queue|\[Src:|Knowledge Map \(Markdown FIRe\)|Permanent Vault|Cliffhanger" .agents/skills/mad/assets/learner_progress.md
````

---

## Phase 0 Verification Checklist

Do not advance to `phase_1.md` until every item below is verified:

- [x] Exact 14-file directory tree matches Step 1 (`.agents/skills/mad/assets/learner_progress.md` bundled cleanly; all 5 `references/` placeholders present).
- [x] `evals/` sits strictly at the repository root (outside `.agents/skills/mad/`).
- [x] `.cursor/rules/mad.mdc` and `.claude-plugin/plugin.json` placeholders exist in the exact paths required for thin-pointer packaging.
- [x] `.agents/skills/mad/assets/learner_progress.md` uses the **unified Markdown FIRe table** (no split Concept Skeleton / Active Review Queue), includes all **6 Universal Modes**, `Deferred Extract Queue`, `[Src:]` citation note, `Spatial Map`, `Cliffhanger` `Resume Hook`, 4-Box Leitner notes, `Exposed / Proven / Gap / ⚠️` states, the `~` postponed mark, the `era` value for linked topics, and `Permanent Vault`.
- [ ] The shared-folder layout in Step 2 (convention 4) matches era's `SPEC-003`: same paths, one writer per file, same 14-day limit.
- [x] `.gitignore` excludes the fallback `mad-learning/` so personal dogfooding files and HTML toys are never committed.
- [x] `LICENSE` contains the full MIT License text.
- [x] Zero custom application code (`.js`, `.ts`, `.py`, `.tsx`, database files, or local servers) exists anywhere in the repository.

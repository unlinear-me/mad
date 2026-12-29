# Baseline High-Level Design (HLD) — As-Built Architecture

> **Status:** Baseline reverse-engineered from repository state on `2026-12-29` (`v1.0.0` pre-release, HEAD `b048053`). Describes how `unlinear-me/mad` **actually works today**.

---

## 1. System Purpose & Architectural Style

**Master Anything Deeply (`unlinear-me/mad`)** is a **zero-server, zero-application-code, `agentskills.io`-compliant AI Agent Skill** that turns general-purpose AI coding agents and web chats into a 6-mode personal mastery tutor with Markdown-based spaced repetition, an append-only learning log, zero-CDN interactive HTML intuition toys, and an optional file-based integration with the sibling desktop app [`unlinear-me/era`](https://github.com/unlinear-me/era).

**Architectural style:** Prompt-driven modular skill with **progressive disclosure** + **local flat-file state** + **one-writer-per-file cross-app contract**.

There is **no** HTTP server, database, REST/GraphQL API, authentication layer, frontend framework, or build pipeline in this repository.

---

## 2. System Context & Component Boundaries

```mermaid
flowchart TD
    subgraph Repo["unlinear-me/mad (MIT — Pure Markdown + JSON)"]
        Skill[".agents/skills/mad/SKILL.md\n(Core Engine, 162/320 lines)"]
        Asset[".agents/skills/mad/assets/\nlearner_progress.md"]
        Refs[".agents/skills/mad/references/\nrecall-anki | learning-log | visuals | filter | apply"]
        Adapters["Distribution Adapters\nweb-ui/mad-prompt.md (<4k chars)\n.cursor/rules/mad.mdc (8 lines)\n.claude-plugin/plugin.json"]
        Evals["evals/ (Excluded from installs)\nstress_tests.md + test-*/ + RUBRIC.md"]
    end

    subgraph Runtime["Learner Home: ~/mad-learning/ (Private, Untracked)"]
        State["<topic-slug>.md\n(MAD writes)"]
        Visuals["visuals/<topic>-<concept>.html\n(MAD writes, zero-CDN)"]
        Log["log/<topic-slug>.jsonl\n(MAD appends)"]
        EraDir["era/\nschedule.json & answers.jsonl\n(era writes ONLY)"]
    end

    Adapters -. "Thin pointers / distilled prompt" .-> Skill
    Skill -- "Loads on demand" --> Refs
    Skill -- "Initializes new topic" --> Asset
    Refs -- "Reads / writes" --> State
    Refs -- "Writes HTML toys" --> Visuals
    Refs -- "Appends events" --> Log
    Refs -. "Read-only (if live <=14d)" .-> EraDir
    EraApp["unlinear-me/era (AGPL-3.0-only)"] -- "Writes" --> EraDir
    EraApp -. "Reads" .-> Log
```

### Key Boundary Principles
1. **Packaging isolation:** Only `.agents/skills/mad/` ships via `npx skills add unlinear-me/mad` and `mad.zip` (`git archive --prefix=mad/ HEAD:.agents/skills/mad`). Repo docs (`docs/`), evals (`evals/`), agent harness (`.ai/`), and verification scripts (`scripts/`) live strictly outside `.agents/skills/mad/`.
2. **MIT ↔ AGPL-3.0-only isolation:** `mad` (MIT) and `era` (AGPL-3.0-only) share **zero source code** — only documented flat-file formats under `~/mad-learning/` (`SPEC-003`, `SPEC-005`, `SPEC-006`).
3. **One writer per file:** MAD never writes inside `~/mad-learning/era/`; `era` never writes outside it.
4. **No prompt duplication across IDE configs:** `.cursor/rules/mad.mdc` and `.claude-plugin/plugin.json` are thin pointers to `.agents/skills/mad/`.

---

## 3. Core Runtime Subsystems

| Subsystem | Canonical File(s) | Responsibility |
| :--- | :--- | :--- |
| **Core Pedagogical Engine** | [SKILL.md](../../.agents/skills/mad/SKILL.md) | 9 Hard Invariants (Brain-First Polarity, Mastery Evidence Contract, 35/50/15 Rhythm + Uptake, Turn Discipline, Expertise Reversal, Honesty & Interference Guard, Cognitive Apprenticeship & Anti-Sycophancy, Pacing & Pulse Hygiene, Multimodal Capture), 6-Mode Auto-Router, Zero-Stall Session Loop, Gotchas, 4 quiet shortcuts (`/mad learn`, `visual`, `test`, `save`). |
| **Memory & Spaced Repetition** | [learner_progress.md](../../.agents/skills/mad/assets/learner_progress.md), [recall-anki.md](../../.agents/skills/mad/references/recall-anki.md) | Unified Markdown FIRe table (`Exposed` / `Proven` / `Gap` / `⚠️`), 4-Box Leitner (`+1d`, `+4d`, `+14d`, `+45d` → `Permanent Vault`), Early-Review Discount, Trickle-Down Credit (`~`, postpones without proving), Upward Penalty (`⚠️`), Stealth Knock-Out (max 6 checks/session), Zero-Guilt Return (`>7d`), Matuschak Q&A + one-way Anki `.txt` export. |
| **Learning Log & `era` Link** | [learning-log.md](../../.agents/skills/mad/references/learning-log.md) | Append-only `jsonl` audit trail (`concept`, `question`, `review`, `implied`, `taught`, `regrade`, `next`, `mission`), live-link validation (`v: 1`, `linked: true`, `writtenAt` ≤ 14d), AI-off miss follow-up, `regrade`, linking/unlinking, and `MAD v1` stateless copy-paste export. |
| **Visuals & Intuition Toys** | [visuals.md](../../.agents/skills/mad/references/visuals.md) | Environment-aware rendering ladder, 4–6 node Spatial Advance Organizer, inline micro-dual-coding, single-file zero-CDN *Place Your Bets* HTML toy spec (≤ 2 sliders, `🤔` bookends, a11y, `@media print` landscape PDF), Mermaid & ≤ 80-char ASCII fallback. |
| **Source Triage & Placement** | [filter.md](../../.agents/skills/mad/references/filter.md) | 80/20 `MUST READ / SKIM ONLY / SKIP FOR NOW` triage (pruning 50–70%), `Deferred Extract Queue`, `[Src:]` anchors, and 2-probe 60-Second Diagnostic Placement. |
| **Transfer & Critique** | [apply.md](../../.agents/skills/mad/references/apply.md) | 6-mode transfer playbooks (incl. Mode 4 Offline Field Missions + safety rules, Mode 6 skeptical roleplay + Freeze-Frame/Rewind), Socratic debugging, Multimodal single-region critique, and Milestone 3–4 "Leave the Chat" Directness Gates. |
| **Web UI Distilled Engine** | [mad-prompt.md](../../web-ui/mad-prompt.md) | `< 4,000`-char standalone prompt for ChatGPT Projects / Claude Projects where full skill upload isn't available. |

---

## 4. Runtime Capability Tiers

| Tier | Runtime Environment | State & Scheduling | Visuals | Log / `era` |
| :---: | :--- | :--- | :--- | :--- |
| **A** | CLI/IDE agent with filesystem + live `era/schedule.json` | `era` owns Box & Next Review; MAD owns `State`, `⚠️`, `Gap / Trap` | Local `.html` in `~/mad-learning/visuals/` | Appends `log/<slug>.jsonl`; reads `era/` |
| **B** | CLI/IDE agent with filesystem, no live `era` link | Built-in 4-Box Markdown FIRe in `~/mad-learning/<slug>.md` (fallback `./mad-learning/` + `.git/info/exclude`) | Local `.html` in `~/mad-learning/visuals/` | Appends `log/<slug>.jsonl` |
| **C** | Stateless Web UI (Claude, ChatGPT, Gemini web) | Copy-paste Markdown table on `/mad save`; optional one-way Anki `.txt` | Inline Canvas/Artifacts or Mermaid/ASCII | No log; `"save for era"` emits `MAD v1` block |

---

## 5. Key Architectural Bottlenecks & Design Trade-offs

- **Token/attention budget vs. completeness:** Keeping `SKILL.md` at `162 / 320` lines prevents context rot past Turn 10 on Fast/Mini models; specialized details are deferred into `references/*.md`.
- **No custom app code vs. automation ergonomics:** Banning `.py`/`.js`/`.ts`/`.sqlite` guarantees zero install friction and clean `agentskills.io` packaging, at the cost of no built-in CLI server or native JS test runner. Verification scripts use shell/PowerShell wrappers (`scripts/verify.sh`, `scripts/verify.ps1`).
- **Date accuracy:** LLMs miscount dates; `recall-anki.md` mandates computing intervals via the system shell (`date` / PowerShell `Get-Date`) whenever available.
- **Self-marking bias & AI-off recall:** Answer keys are written in advance at `/mad save` (never right before asking), and `era` handles timed AI-off recall.
- **Cross-model drift:** Fast/Mini models (`Config B`) and Lite endpoints tend to slip into binary A/B checks, premature praise, or > 250-word lectures without tight reasoning-based rules and `Gotchas`.
- **Historical spec size:** Original build specs under `docs/plan/` (~230 KB) are rich but heavy for agent context — mitigated by scoped docs under `docs/context/` and `docs/INDEX.md`.

---

## 6. Historical Design Origin

The original build plan and evidence citations live untouched under `docs/plan/`:
- [overview.md](../plan/overview.md) — 7 cognitive pillars, evidence notes table, 10 hard engineering rules, rejected anti-patterns.
- [phase_0.md](../plan/phase_0.md)–[phase_7.md](../plan/phase_7.md) — Original phased build specs and release gate criteria.

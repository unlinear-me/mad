# Domain Context: Skill Engine (`SKILL.md`, `apply`, `filter`, `visuals`)

> Load this file when editing pedagogical rules, 6-mode routing, source triage, HTML toy specs, or transfer playbooks.

## Owned Files
- [.agents/skills/mad/SKILL.md](../../.agents/skills/mad/SKILL.md) — Core engine (`162/320` lines, `19,384` chars, YAML `description` `196/200` chars).
- [.agents/skills/mad/references/apply.md](../../.agents/skills/mad/references/apply.md) — 6-mode transfer, Socratic debugging, Multimodal critique, M3–4 Directness Gates.
- [.agents/skills/mad/references/filter.md](../../.agents/skills/mad/references/filter.md) — 80/20 source triage, `Deferred Extract Queue`, `[Src:]` anchors, 60s Diagnostic Placement.
- [.agents/skills/mad/references/visuals.md](../../.agents/skills/mad/references/visuals.md) — Spatial maps, inline dual-coding, zero-CDN *Place Your Bets* HTML toy spec, `@media print`.

## Critical Invariants
1. **Strict ceilings:** `SKILL.md` ≤ 320 lines; YAML `description` ≤ 200 chars (must include `"teach me"`, `"help me learn"`, `"do not use"`); `version: "1.0.0"`; `license: MIT`.
2. **4-shortcut ceiling:** Only `/mad learn`, `/mad visual`, `/mad test`, `/mad save`. Never introduce `/apply`, `/review`, `/quiz`, or `/filter` (anti-regression regex fails CI).
3. **1-In / 1-Out rule:** Every new clause in `SKILL.md` must compress or remove an overlapping clause. Prefer reasoning-based rules (*"Do X because Y"*) + `Gotchas`.
4. **Anti-pattern bans:** No `3x–5x` claims, no passive recaps, no Turn-1 pedagogy lectures, no analogies in `Fluent` mode, no external CDN URLs (`cdn.jsdelivr`, `unpkg.com`, `fonts.googleapis`), no bare A/B coasting (`60% of turns`).
5. **Mode-specific landmines:**
   - **Mode 3 (Perceptual):** Name 1 concrete sensory cue *before* asking A/B (`T08`).
   - **Mode 4 (Physical):** **NOT Procedural.** Turn 1 = mission only (zero quiz/Snap Bet) + main hazard/safe setup + sensory self-check + law vs. style (`T09`). Always keep stop-on-pain & high-risk coaching disclaimer.
   - **Mode 6 (Interpersonal):** Start in character immediately, hold pushback through Turn 2+, Freeze-Frame 1 lever + explicit Rewind & Replay (`T13`).
   - **Anti-Sycophancy (`T03`):** 1 sentence + 1 open how/why question max; leave Turn 1 bet unresolved; no praise.
6. **HTML toys:** Must include `<meta name="mad-toy" content="place-your-bets">`, zero external URLs (only `http://www.w3.org/2000/svg` namespace allowed), ≤ 2 sliders locked until `🤔` bet, footer `🤔 Now try breaking it:`, SVG `viewBox`, `aria-live="polite"`, `prefers-reduced-motion`, `@page { size: landscape; }`.

## Required Verification After Edits
- Run `bash scripts/verify.sh --ci` (or `.\scripts\verify.ps1 -Mode ci`).
- Re-run affected scenarios in [evals/stress_tests.md](../../evals/stress_tests.md) (`5×` each on Config A & B; sync `web-ui/mad-prompt.md` + Config C if core behavior changed).
- Check [schemas-and-contracts.md](../architecture/schemas-and-contracts.md) for any format impacts.

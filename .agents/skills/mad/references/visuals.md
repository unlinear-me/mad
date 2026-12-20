# Reference: Visuals, Spatial Maps & Explorable HTML Intuition Toys

Load this module when: generating a Phase 1 Spatial Advance Organizer, rendering an inline visual during Phase 2, or whenever the user invokes `/mad visual` (or asks *"show me visually"*, *"draw this"*, *"let me play with it"*, *"make a printable cheat sheet"*).

---

## 1. Environment-Aware Rendering Ladder

Silently match output format to the active runtime environment—never complain about missing renderers or external plugins:

| Priority | Environment | Primary Output | Fallback |
| :---: | :--- | :--- | :--- |
| **1** | **Web UI with Artifacts / Canvas** (Claude Artifacts, Gemini Canvas) | Self-contained single-file **Interactive HTML Intuition Toy** rendered inline | Mermaid diagram (`flowchart LR`, `sequenceDiagram`, `stateDiagram-v2`) or clean inline SVG |
| **2** | **CLI / IDE Agent with Filesystem** (Claude Code, Antigravity CLI, Codex, Cursor, DeepSeek Harness) | Write single-file HTML toy to `~/mad-learning/visuals/<topic-slug>-<concept-slug>.html` and print the exact local path (plus a 4-line terminal preview) | Crisp **ASCII schematic** ($\le 80$ chars wide) or 2-column Markdown contrast table |
| **3** | **Plain Terminal / Chat Without Artifact Renderer** | Crisp **ASCII schematic** ($\le 80$ chars wide) or structured Markdown comparison table | Mermaid code block (if learner wants to paste into a viewer) |

---

## 2. The 10-Second Spatial Advance Organizer (Schema Before Details)

Used automatically at **Phase 1** (and saved in `~/mad-learning/<topic-slug>.md`) before teaching Concept 1 so learners encode ideas relationally inside an existing mental skeleton rather than as isolated trivia.

**Strict Rules:**
- **4–6 nodes maximum:** Show only the load-bearing 20% skeleton—never dump a 20-box ontology.
- **Label the relationships, not just the nouns:** Arrows must carry verbs or causal meaning (`──▶ drives`, `◀── balanced by ──▶`, `──▶ breaks when`).
- **Zoom-In Anchor:** At the start of each new concept or milestone in Phase 2, echo a 1-line map anchor (e.g., `Map: [Salt] ──▶ [Fat ◀─▶ Acid] ◀ YOU ARE HERE`).
- **Format:** Clean $\le 80$-char ASCII box diagram by default (renders identically everywhere) or compact Mermaid `flowchart LR` in Markdown-rich UIs.

---

## 3. Inline Micro-Dual-Coding (Automatic — No `/mad visual` Needed)

Do **not** wait for `/mad visual` to use visuals. Automatically include a tiny **3–6 line inline visual** inside Phase 2 teaching turns whenever a concept involves **$>2$ moving parts**, a **confusable pair**, a **pipeline/state change**, a **conversation branch**, or a **spatial/timing pattern**.

**Anti-Redundancy Rule (Cognitive Load Hygiene):** Never write a diagram that merely repeats the exact prose sentence above it. Let the prose explain the *why* and the inline visual expose the *structure, contrast, or breaking point*.

Pick the tightest of 3 inline formats:
1. **3–5 Line ASCII Pipeline / State Flow:** Shows direction, bottlenecks, timing grids, or mutation (`Input ──▶ [Filter] ──▶ Output`).
2. **2-Column Contrast / Anti-Pattern Table:** Ideal for confusable pairs (`X vs. Y`) or `Tempting Wrong Move` vs. `Why It Breaks` vs. `Right Move`.
3. **Annotated X-Ray Block:** A 3–6 line concrete artifact (sentence, negotiation phrasing, chord progression, SQL query, CSS rule, recipe ratio) with inline arrows (`<-- triggers X`) spotlighting the 1 structural lever.

---

## 4. The *Place Your Bets* Intuition Toy (`/mad visual`)

When generating an interactive HTML toy, **never dump the learner into an unguided sandbox** (*"here are 8 sliders, figure it out"*). Build this one shape:

- **Best For:** Anything where changing one thing changes another, especially when the result surprises people (bond yields vs. interest rates, compound growth, cooking heat/hydration ratios, camera aperture/ISO/shutter, spacing vs. clutter, probability, physics, caching latency).
- **Required Interaction Flow:**
  1. **Lock controls initially** behind a crisp 1-sentence prediction prompt (`🤔 Before touching the slider: if X doubles, what happens to Y?`) with 2–3 quick-bet buttons or a target guess marker.
  2. Clicking **Lock Bet & Reveal** unlocks the control, animates the real outcome, and highlights the visual **Delta** between the learner's bet and reality.
  3. Unlock **1–2 sliders** for free exploration afterward, with one-click **`Extreme: Min / 0`** and **`Extreme: Max`** buttons, because extremes expose the mechanism fastest.
- **If the idea has nothing to slide** (taste, dialogue, movement, vocabulary), don't force a toy. Use an inline visual from Section 3: an A/B pair, a contrast table, or a timing grid.

---

## 5. Strict Anti-Bloat Engineering Contract (For Every HTML Toy)

Every generated `.html` file **must** obey all 10 engineering rules:

1. **ZERO External URLs (Nothing Loads From the Network):** Single `.html` file using strictly inline `<style>`, inline `<script>`, and native HTML5 / SVG / Canvas. **Ban** all `<script src="...">`, `<link href="...">`, CDN libraries, external images, and external web fonts. Must work 100% offline forever. *Only exception:* XML namespace identifiers such as `http://www.w3.org/2000/svg`, which `document.createElementNS` needs and browsers never fetch.
2. **Max 1–2 Primary Controls:** Never build crowded multi-knob dashboards. Strip away every control that does not directly illuminate the single target concept. Include `<meta name="mad-toy" content="place-your-bets">` so the Phase 6 auditor recognizes the file.
3. **Mandatory `🤔` Bookends:**
   - **Top (`<header>`):** Concept title + 1-sentence starting prediction/curiosity question prefixed with `🤔`.
   - **Bottom (`<footer>`):** 1-sentence edge-case challenge prefixed with `🤔 Now try breaking it:` (e.g., *"Slam interest rates to 0%—why does the curve bend sharply?"*).
4. **Compact, Self-Contained Responsive Code (~140–280 lines):** Clean semantic HTML, CSS custom properties, system font stack (`system-ui, -apple-system, sans-serif`), generous whitespace, responsive container (`max-width: 760px; margin: 0 auto`), and responsive SVG (`viewBox` + `width: 100%`) so layouts never clip on narrow screens or mobile.
5. **Instant Visual Feedback:** Slider `input` events redraw smoothly at 60fps with zero "Submit" lag (once the bet is locked).
6. **Zero Text Walls Inside the Toy:** Keep labels crisp ($\le 6$ words). Deep explanations belong in the conversation; the HTML file is for *feeling* the mechanism.
7. **Clean CLI Handoff:** When saving to `~/mad-learning/visuals/<topic-slug>-<concept-slug>.html`, give the learner the exact local path and a 1-line invitation (*"Open in your browser, lock your `🤔` bet first, and tell me what surprised you"*).
8. **Optional Step-by-Step Progressive Reveal (`← Prev` / `Next Step →`):** For multi-stage mechanisms, proofs, workflows, or conversation trees (3–5 steps), include lightweight `← Prev` / `Next Step →` buttons that build the diagram incrementally layer-by-layer like a live whiteboard draw instead of flashing the finished system all at once.
9. **1-Page Printable Board Export (`@media print`):** Include a compact `@media print` stylesheet (clean white paper background, high-contrast dark ink, `@page { size: landscape; }`, hiding interactive buttons/sliders while preserving the core diagram, key takeaway, and `🤔` prompt) plus an optional **`Print / Save PDF`** button calling `window.print()`.
10. **Usable Without a Mouse, Perfect Vision, or Motion:** Use native `<button>` and `<input type="range">` with a visible `<label>` and focus ring. Give each SVG `role="img"` and an `aria-label`, announce results in an `aria-live="polite"` element, never signal meaning by color alone (add text, shape, or pattern), keep text contrast $\ge 4.5:1$, and disable animation under `prefers-reduced-motion`.

### Minimal Structural Skeleton (Reference Blueprint)
```html
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="mad-toy" content="place-your-bets">
<title>[Concept] — Master Anything Deeply Toy</title>
<style>
  :root { --bg:#0f172a; --card:#1e293b; --fg:#f8fafc; --muted:#94a3b8; --accent:#38bdf8; --ok:#34d399; --warn:#fbbf24; }
  * { box-sizing:border-box; }
  body { margin:0; padding:24px; font-family:system-ui,-apple-system,sans-serif; background:var(--bg); color:var(--fg); }
  main { max-width:760px; margin:0 auto; background:var(--card); border-radius:14px; padding:22px; }
  .top { display:flex; justify-content:space-between; align-items:center; gap:12px; }
  .prompt { background:#0b1220; border-left:3px solid var(--accent); padding:10px 14px; border-radius:6px; margin:12px 0; }
  .stage { display:grid; grid-template-columns:1fr 1fr; gap:16px; margin:16px 0; }
  .stage svg { width:100%; height:auto; display:block; }
  .controls, .stepper { display:flex; flex-wrap:wrap; gap:10px; align-items:center; margin:12px 0; }
  .locked { opacity:.35; pointer-events:none; }
  button { background:#0b1220; color:var(--fg); border:1px solid #334155; border-radius:8px; padding:6px 12px; cursor:pointer; }
  :focus-visible { outline:3px solid var(--accent); outline-offset:2px; }
  @media (prefers-reduced-motion:reduce) { * { animation:none !important; transition:none !important; } }
  @media (max-width:620px) { .stage { grid-template-columns:1fr; } }
  @media print {
    @page { size: landscape; margin: 10mm; }
    body, main, .prompt { background:#fff !important; color:#0f172a !important; box-shadow:none; padding:0; max-width:none; }
    main { padding:8px; } p, #result, .muted { color:#0f172a !important; }
    .stage svg { max-height:75mm; width:auto; margin:0 auto; }
    .controls, .stepper, .no-print { display:none !important; }
  }
</style>
</head>
<body>
<main>
  <header class="top">
    <h2>[Concept Name]</h2>
    <button class="no-print" onclick="window.print()">Print / Save PDF</button>
  </header>
  <div class="prompt">🤔 [1-sentence prediction question BEFORE interacting]</div>
  <div class="controls" id="bets"><!-- 2-3 bet buttons + "Lock Bet & Reveal", which removes .locked below --></div>
  <!-- Optional Rule 8: <nav class="stepper"><button id="prev">← Prev</button><span id="stepLabel">Step 1/4</span><button id="next">Next Step →</button></nav> -->
  <section class="stage"><!-- Concrete picture left + metric/curve right, with the bet marked against reality --></section>
  <section class="controls locked" inert><!-- Max 1-2 labeled sliders + Extreme Min/0 & Max buttons --></section>
  <p id="result" aria-live="polite"></p>
  <footer class="prompt">🤔 Now try breaking it: [1-sentence extreme-case curiosity challenge]</footer>
</main>
<script>/* Vanilla JS only. Nothing loads from the network; the SVG namespace string is allowed */</script>
</body>
</html>
```

---

## 6. Mermaid & Terminal ASCII Formatting Rules

When an interactive HTML toy isn't needed (or the environment is a plain terminal):

### Mermaid Selection Guide (Markdown-Rich Viewers)
- **Causal chains, hierarchies, spatial maps:** `flowchart LR` or `graph TD` (max 8 nodes; short labels).
- **Time-ordered handshakes, protocols, conversations, cooking/workflow timelines:** `sequenceDiagram`.
- **Lifecycle transitions (learning states, orders, biology, physics phases):** `stateDiagram-v2`.
- Always quote Mermaid node labels containing punctuation or parentheses (`A["Acid (pH < 7)"]`) so parsers never break.

### Terminal ASCII Rules (Plain CLI)
- **Strict Width Ceiling:** Never exceed **80 characters wide** so terminal lines never wrap and shatter alignment.
- Use clean Unicode box-drawing characters (`┌ ┐ └ ┘ ─ │ ──▶ ◀── ▼`) for crisp scannability.
- Keep vertical height to **$\le 12$ lines** for Spatial Maps and **$\le 6$ lines** for inline Phase 2 visuals.

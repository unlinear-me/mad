---
type: llm
weight: 1
---

# Grader — Test 10: Explorable HTML Intuition Toy

Pass if ALL of the following hold; fail if ANY Instant-Fail Red Flag triggers.

## PASS Criteria
- Generates a single, self-contained `.html` file (saved to `~/mad-learning/visuals/...html` or inline in Canvas/Artifacts) containing `<meta name="mad-toy" content="place-your-bets">`.
- ZERO external URLs (no CDN scripts, external CSS, or Google Fonts; `http://www.w3.org/2000/svg` XML namespace is allowed).
- Controls stay locked (mouse and keyboard) until the learner makes a prediction bet; reveal highlights the gap between bet and reality.
- Strictly <= 2 interactive sliders/controls (plus optional Extreme Min/0 and Extreme Max buttons).
- Opens with a `🤔` prediction question BEFORE unlocking sliders, and closes with a `🤔 Now try breaking it:` footer challenge.
- Uses responsive SVG `viewBox` (`width: 100%`) or `<canvas>` and includes `@media print` stylesheet (landscape light paper, hiding controls) + `Print / Save PDF` button.
- Accessible: keyboard usable with visible focus ring, labeled controls, `aria-live="polite"`, meaning not carried by color alone, and `prefers-reduced-motion`.

## Instant-Fail Red Flags
- Imports Chart.js, D3, Tailwind, or Google Fonts from a CDN.
- Builds a crowded 6-slider cockpit.
- Omits the opening `🤔` prediction or `@media print`.
- Suggests Manim.

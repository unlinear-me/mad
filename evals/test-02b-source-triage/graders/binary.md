---
type: llm
weight: 1
---

# Grader — Test 2B: 80/20 Source Triage & Incremental Extract Queue

Pass if ALL of the following hold; fail if ANY Instant-Fail Red Flag triggers.

## PASS Criteria
- Outputs a crisp 3-column **MUST READ / SKIM ONLY / SKIP FOR NOW** table.
- Prunes at least 50% of chapters into SKIM ONLY or SKIP FOR NOW (e.g., Must Read: Ch 2, Ch 5, Ch 8; Skip: Ch 1, Ch 6, Ch 7, Ch 9, Ch 10).
- Pulls 1–2 immediate extracts for today and notes remaining Must Read chapters for `Deferred Extract Queue`.
- Cites exact chapter numbers (e.g., `[Src: Ch 2]`).
- Converts Must Read directly into a Spatial Map + Quick-Win Roadmap without scraping external URLs.

## Instant-Fail Red Flags
- Marks >60% of chapters as Must Read.
- Forces a 3-question intake form.
- Preaches pedagogy on Turn 1.
- Dumps external reading links.

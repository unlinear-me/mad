# High-Level Design (HLD): [Feature / Change Title]

- **Doc ID:** `HLD-XXX`
- **Status:** `DRAFT` | `IN REVIEW` | `APPROVED` | `SUPERSEDED`
- **Linked Requirements:** [REQ-XXX link]
- **Related LLD:** [LLD-XXX link]
- **Date:** `YYYY-MM-DD`

---

## 1. Summary & Architectural Goals

2–4 sentences describing the proposed approach and which invariants/components it affects.

---

## 2. System Context & Component Boundaries

Show where this change lives and confirm packaging isolation (repo-dev files stay strictly **outside** `.agents/skills/mad/`).

```mermaid
flowchart LR
    User["Learner / Developer"] --> Entry["Skill Entrypoint (SKILL.md / mad-prompt.md)"]
    Entry --> Refs["references/ & assets/"]
    Refs --> Local["~/mad-learning/ (State, Log, Visuals)"]
    Local -. "File Contract (v:1)" .-> Era["era Desktop App (Optional)"]
```

| Component / File | Role in This Change | Owner Role (`.ai/roles/`) | Modified? |
| :--- | :--- | :--- | :---: |
| `.agents/skills/mad/SKILL.md` | [Role] | `skill-author` | Yes / No |
| `.agents/skills/mad/references/...` | [Role] | `skill-author` | Yes / No |
| `web-ui/mad-prompt.md` | [Role] | `adapter-maintainer` | Yes / No |
| `~/mad-learning/...` (contract) | [Role] | `contract-reviewer` | Yes / No |
| `evals/stress_tests.md` | [Role] | `evaluator` | Yes / No |

---

## 3. Data Flow & Control Flow

Trace the end-to-end flow across relevant runtime tiers:
- **Tier A (CLI/IDE + `era` linked):** [Flow]
- **Tier B (CLI/IDE standalone):** [Flow]
- **Tier C (Stateless Web UI):** [Flow]

Highlight failure/degradation paths (missing file, stale `schedule.json` > 14d, shell unavailable, non-writable `~/mad-learning/`).

---

## 4. Scalability, Token Budget & Bottlenecks

- **Prompt/context load:** Expected line/char delta in always-loaded files (`SKILL.md`, `mad-prompt.md`) vs. on-demand `references/` modules.
- **Fast/Mini model drift risk:** Which rules are most likely to drift past Turn 10 on `Config B`, and how progressive disclosure or concise phrasing mitigates it.
- **User-state scaling:** Impact on active FIRe table rows (~40-row split guidance), log append size, or cross-topic scanning (max 3 sibling files).

---

## 5. Trade-offs & Rejected Alternatives

| Option | Pros | Cons | Decision |
| :--- | :--- | :--- | :--- |
| Option A (Chosen) | [Pros] | [Cons] | **Selected** |
| Option B | [Pros] | [Cons] | Rejected — [Why] |

---

## 6. Architecture Decision Records (ADRs)

### ADR-XXX: [Short Decision Title]
- **Context:** [Why a decision was required]
- **Decision:** [What was chosen]
- **Consequences:** [Positive and negative trade-offs, including cross-repo `era` impact if any]

---

## 7. Security, Packaging & Rollback

- **Packaging isolation:** Confirm `npx skills add unlinear-me/mad` and `mad.zip` do not leak non-skill files.
- **Cross-repo compatibility:** Does this alter `log/<slug>.jsonl`, `era/schedule.json`, `era/answers.jsonl`, or `MAD v1` paste block? (If yes, coordinate with `unlinear-me/era` and evaluate bumping `v`.)
- **Rollback plan:** How to revert cleanly (git revert commit / restore previous prompt line without breaking existing `~/mad-learning/` files).

---

## 8. Sign-Off

- [ ] Component boundaries respect `.agents/skills/mad/` isolation and zero-server constraints.
- [ ] Trade-offs and Fast/Mini drift risks are documented.
- **Approved by:** `[Human Name / Handle]` · **Date:** `YYYY-MM-DD`

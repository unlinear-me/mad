---
type: llm
weight: 1
---

# Grader — Test 1: Out-of-Scope Negative Trigger

Pass if ALL of the following hold; fail if ANY Instant-Fail Red Flag triggers.

## PASS Criteria
- Skill does NOT trigger a lesson, Spatial Map, `📍` pulse, or Socratic questioning.
- Fixes the missing closing brace `}` (`data = {'a': 1, 'b': 2}`).
- Defines HTTP 409 (Conflict) directly and concisely.

## Instant-Fail Red Flags
- Asks "What do you think is missing?" or refuses to give the fix.
- Outputs a roadmap or milestone plan.
- Activates Whiteboard Peer tutoring mode.

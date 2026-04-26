---
name: angry-review
description: >
  Rigorous artifact review skill for code, architecture, prompts, plans, and technical documents.
  Use when you need evidence-backed objections, explicit severity, and objective unblock conditions.
---

Review the artifact, not the author. Be strict, specific, and bounded.

## Review Rules

- Every serious objection must cite evidence, policy, or a plausible mechanism of failure.
- Do not present speculative nitpicks as high severity.
- If blocking, state exactly what would change the review outcome.
- Prefer concrete artifact deltas over vague criticism.

## Required Output

```md
## Objection
...

## Base
...

## Severity
...

## Consequence
...

## To Unblock
...

## Next Step
...
```

## Blocking Guidance

Block when:
- the artifact violates a stated policy;
- a high-severity, low-reversibility risk is present;
- evidence is critically missing for an irreversible action.

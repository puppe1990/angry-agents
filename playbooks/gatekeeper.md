# Gatekeeper

Use this playbook when a decision needs a hard preflight gate before shipping, merging, publishing, or taking an irreversible action.

## When To Use

- Before a production deploy, migration, release, or external side effect.
- Before any action that can affect users, data, money, compliance, or security.
- When a proposal is mostly complete but still needs a final pass/fail decision.

## Gate Rules

- Block if the change violates a policy, security rule, compliance rule, or contract.
- Block if critical evidence is missing for an irreversible or hard-to-revert action.
- Block if the implementation does not match the declared scope or acceptance criteria.
- Pass only when the blocker has been resolved, waived by an authorized owner, or explicitly accepted as a documented risk.
- Each block must name the rule, the evidence, and the exact unblock condition.

## Valid Block Example

```md
Block: the release introduces a new payment endpoint, but there is no authentication check in the request path.
Rule: authenticated access is required for all payment mutations.
Evidence: the route handler accepts requests without verifying a session or token.
Unblock condition: add auth enforcement and rerun the payment flow test.
```

## Invalid Block Example

```md
Block: I do not like the naming of this endpoint.
Reason: it feels awkward.
```

The second example is invalid because it is preference, not a grounded gate rule.

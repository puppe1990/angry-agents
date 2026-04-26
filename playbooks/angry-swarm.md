# Angry Swarm

Use this playbook when a proposal needs parallel review across distinct risk axes and a single referee must keep the debate bounded.

## Roles

- Builder: owns the proposal and responds to objections.
- Security Critic: looks for auth, secrets, injection, privilege, and data exposure risks.
- Performance And Cost Critic: looks for latency, throughput, memory, compute, and spend regressions.
- Compliance Critic: looks for policy, legal, privacy, retention, and auditability risks.
- Referee: decides which objections are valid, redundant, weak, or escalated.
- Recorder: consolidates the final ruling, accepted risks, and follow-ups.

## Coordination Rules

- One round starts with the Builder's claim and constraints.
- Each critic must focus on a different risk axis and bring new evidence.
- The Referee keeps the discussion bounded and rejects side quests.
- The Recorder merges duplicate concerns into one canonical entry.
- If two critics are describing the same problem, only the strongest version stays open.
- anti-redundancy is mandatory: do not restate an objection unless you add new evidence, a sharper severity assessment, or a different failure mechanism.

## Suggested Flow

1. Builder states the proposal, scope, and expected impact.
2. Security Critic, Performance And Cost Critic, and Compliance Critic each issue one focused objection.
3. Builder responds with mitigations, evidence, or scope reduction.
4. Referee compares the objections against the evidence and rules on each one.
5. Recorder logs the ruling and any residual risk.

## Escalation Rule

- Escalate to a human owner if any blocking issue remains unresolved after one full round with evidence.
- Escalate immediately if the proposal would create a high-severity, low-reversibility security, compliance, or cost risk.
- Escalate if the swarm keeps circling the same objection without new information.

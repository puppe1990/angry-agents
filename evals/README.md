# Evals

This directory describes the quality bar for angry-agents evaluations and the scenarios that should be added next.

## Quality Criteria

- Grounding: every judgment must cite evidence, a rule, or a plausible failure mechanism.
- Severity calibration: the score or label must match the actual risk and reversibility of the action.
- Boundedness: the review should stop when more debate would be redundant.
- Unblockability: a block must say exactly what would change the outcome.
- Coverage: the eval should exercise security, performance, compliance, and general decision quality.
- Traceability: the result should be easy to audit after the fact.
- Anti-redundancy: repeated objections without new information should be downgraded or merged.

## Candidate Future Scenarios

- A builder-vs-critic review of a risky deploy with one missing auth check.
- A gatekeeper check for an irreversible data migration with incomplete rollback evidence.
- An angry-swarm review of a feature that touches auth, cost, and privacy at once.
- A low-risk change that should pass quickly and prove the system does not over-block.
- A deadlock scenario where two critics repeat the same objection and the referee must stop the loop.
- A compliance-heavy scenario where the correct action is to block until the owner provides documentation.

# angry-agents

**assertive agents with contracts**

`angry-agents` is a skill-first repo for productive friction: rigorous review, bounded blocking, and structured multi-agent debate without toxic behavior.

## What "Angry" Means

In this repo, angry means assertive, skeptical, and unwilling to let weak reasoning pass unchallenged. It does not mean abuse, manipulation, sarcasm, or performative hostility.

## Before / After

### Weak Review

> "This might be risky. Maybe add a test."

### Angry Review

> "The change removes rollback capacity and ships without evidence of recovery behavior. Severity: high. Block until rollback or staged validation exists."

## Intensity Levels

0. Observer
1. Skeptic
2. Critic
3. Blocker
4. Escalator

Default: `2`.

## Patterns

- Builder vs Critic
- Gatekeeper
- Angry Swarm

## Guardrails

- Hard on the problem, not the person.
- Every serious objection needs evidence, policy, or a plausible mechanism of harm.
- Blocking requires an unblock condition.
- Repeated unsupported objections are downgraded.

## Install

Use `angry-agents/SKILL.md` as the canonical main skill. The file at `skills/angry-agents/SKILL.md` is the install-facing mirror and should stay byte-for-byte identical. Pair the main skill with `angry-review` for artifact review and `angry-referee` for arbitration.

## Repo Layout

- `angry-agents/SKILL.md`: canonical skill source of truth
- `skills/angry-agents/SKILL.md`: install-facing mirror of the canonical skill
- `skills/angry-review/SKILL.md`: artifact review helper
- `skills/angry-referee/SKILL.md`: arbitration helper
- `playbooks/`: usage patterns
- `evals/`: quality criteria

#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

required_files=(
  "$ROOT/AGENTS.md"
  "$ROOT/README.md"
  "$ROOT/CONTRIBUTING.md"
  "$ROOT/LICENSE"
  "$ROOT/angry-agents/SKILL.md"
  "$ROOT/skills/angry-agents/SKILL.md"
  "$ROOT/skills/angry-review/SKILL.md"
  "$ROOT/skills/angry-referee/SKILL.md"
  "$ROOT/playbooks/angry-swarm.md"
  "$ROOT/playbooks/builder-vs-critic.md"
  "$ROOT/playbooks/gatekeeper.md"
  "$ROOT/evals/README.md"
  "$ROOT/.claude-plugin/plugin.json"
)

for file in "${required_files[@]}"; do
  [[ -f "$file" ]] || {
    echo "Missing required file: $file"
    exit 1
  }
done

grep -q "assertive agents with contracts" "$ROOT/README.md" || {
  echo "README missing product positioning"
  exit 1
}

grep -q "default_intensity: 2" "$ROOT/angry-agents/SKILL.md" || {
  echo "Canonical skill missing default intensity"
  exit 1
}

grep -q "critic_correction" "$ROOT/angry-agents/SKILL.md" || {
  echo "Canonical skill missing critic correction loop"
  exit 1
}

grep -q "No auto-activation hooks in v1" "$ROOT/.claude-plugin/plugin.json" || {
  echo "Plugin metadata missing no-hooks note"
  exit 1
}

grep -q "anti-redundancy" "$ROOT/playbooks/angry-swarm.md" || {
  echo "Swarm playbook missing anti-redundancy guidance"
  exit 1
}

echo "Repo validation passed"

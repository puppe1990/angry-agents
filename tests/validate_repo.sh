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

cmp -s "$ROOT/angry-agents/SKILL.md" "$ROOT/skills/angry-agents/SKILL.md" || {
  echo "Main skill and install copy are out of sync"
  exit 1
}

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

python3 - "$ROOT/.claude-plugin/plugin.json" <<'PY' || {
import json
import sys

path = sys.argv[1]
with open(path, "r", encoding="utf-8") as fh:
    data = json.load(fh)

expected = {
    "name": "angry-agents",
    "notes": "No auto-activation hooks in v1",
}

for key, value in expected.items():
    if data.get(key) != value:
        print(f"Plugin metadata missing expected {key}: {value}")
        raise SystemExit(1)
PY
  exit 1
}

expected_agents_refs=$'@./skills/angry-agents/SKILL.md\n@./skills/angry-review/SKILL.md\n@./skills/angry-referee/SKILL.md'
actual_agents_refs="$(grep '^@' "$ROOT/AGENTS.md" || true)"
[[ "$actual_agents_refs" == "$expected_agents_refs" ]] || {
  echo "AGENTS.md does not contain the exact expected skill references"
  exit 1
}

grep -q "anti-redundancy" "$ROOT/playbooks/angry-swarm.md" || {
  echo "Swarm playbook missing anti-redundancy guidance"
  exit 1
}

echo "Repo validation passed"

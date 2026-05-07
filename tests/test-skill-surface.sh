#!/usr/bin/env bash
set -euo pipefail

required_skills=(
  skills/ba-do/SKILL.md
  skills/ba-next/SKILL.md
  skills/ba-status/SKILL.md
  skills/ba-start/SKILL.md
  skills/ba-start/steps/intake.md
  skills/ba-start/steps/backbone.md
  skills/ba-start/steps/stories.md
  skills/ba-start/steps/srs-lite.md
)

for file in "${required_skills[@]}"; do
  [[ -f "$file" ]] || {
    echo "missing skill file: $file"
    exit 1
  }
done

if rg -q 'ba-collab|ba-notion|wireframes|package' skills; then
  echo "paid-only skill wording leaked into community skills"
  exit 1
fi

echo "community skill surface ok"

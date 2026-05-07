#!/usr/bin/env bash
set -euo pipefail

required_files=(
  skills/ba-do/SKILL.md
  skills/ba-next/SKILL.md
  skills/ba-status/SKILL.md
  skills/ba-start/SKILL.md
  skills/ba-start/steps/intake.md
  skills/ba-start/steps/backbone.md
  skills/ba-start/steps/stories.md
  skills/ba-start/steps/srs-lite.md
)

for file in "${required_files[@]}"; do
  [[ -f "$file" ]] || {
    echo "missing skill file: $file"
    exit 1
  }
done

rg -q 'input -> intake -> backbone -> stories -> srs-lite' skills/ba-do/SKILL.md
rg -q 'docs/upgrade.md' skills/ba-do/SKILL.md

rg -q 'PROJECT-HOME.md' skills/ba-next/SKILL.md
rg -q 'srs-lite.md' skills/ba-next/SKILL.md

rg -q 'Recommended next step' skills/ba-status/SKILL.md
rg -q 'docs/upgrade.md' skills/ba-status/SKILL.md

rg -q 'templates/project-home-template.md' skills/ba-start/steps/intake.md
rg -q 'templates/intake-form-template.md' skills/ba-start/steps/intake.md
rg -q 'templates/requirements-backbone-template.md' skills/ba-start/steps/backbone.md
rg -q 'templates/user-story-template.md' skills/ba-start/steps/stories.md
rg -q 'templates/srs-lite-template.md' skills/ba-start/steps/srs-lite.md

if rg -qi 'ba-collab|ba-notion|module|delegation|review packet|packaging|publish|Notion' skills/ba-do/SKILL.md skills/ba-next/SKILL.md skills/ba-status/SKILL.md skills/ba-start/SKILL.md skills/ba-start/steps/*.md; then
  echo "paid-only language leaked into community skills"
  exit 1
fi

echo "skill surface ok"

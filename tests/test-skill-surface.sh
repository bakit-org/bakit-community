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

rg -qi 'modules?' skills/ba-do/SKILL.md
rg -q 'docs/comparison.md' skills/ba-do/SKILL.md
rg -q 'docs/upgrade.md' skills/ba-do/SKILL.md
rg -q 'plans/\{slug\}-\{date\}/PROJECT-HOME.md' skills/ba-next/SKILL.md
rg -q 'plans/\{slug\}-\{date\}/srs-lite.md' skills/ba-next/SKILL.md
rg -q 'plans/\{slug\}-\{date\}/PROJECT-HOME.md' skills/ba-status/SKILL.md
rg -q 'plans/\{slug\}-\{date\}/srs-lite.md' skills/ba-status/SKILL.md

if rg -qi 'ba-collab|ba-notion' skills; then
  echo "paid-only skill wording leaked into community skills"
  exit 1
fi

boundary_guarded_files=(
  skills/ba-next/SKILL.md
  skills/ba-status/SKILL.md
  skills/ba-start/SKILL.md
  skills/ba-start/steps/intake.md
  skills/ba-start/steps/backbone.md
  skills/ba-start/steps/stories.md
  skills/ba-start/steps/srs-lite.md
)

if rg -ni 'modules?|collaboration|packag(?:e|es|ed|ing)|publish(?:es|ed|ing)?|client delivery|delegation|wireframes?|compiled html|notion|governance|review packets?|stakeholder-ready|agency|multiple contributors' "${boundary_guarded_files[@]}" \
  | rg -vi 'Do not|Never emit'; then
  echo "paid-only skill wording leaked into community skills"
  exit 1
fi

echo "community skill surface ok"

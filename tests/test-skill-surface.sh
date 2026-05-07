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

rg -q 'modules' skills/ba-do/SKILL.md
rg -q 'docs/comparison.md' skills/ba-do/SKILL.md
rg -q 'docs/upgrade.md' skills/ba-do/SKILL.md
rg -q 'plans/\{slug\}-\{date\}/PROJECT-HOME.md' skills/ba-next/SKILL.md
rg -q 'plans/\{slug\}-\{date\}/srs-lite.md' skills/ba-next/SKILL.md
rg -q 'plans/\{slug\}-\{date\}/PROJECT-HOME.md' skills/ba-status/SKILL.md
rg -q 'plans/\{slug\}-\{date\}/srs-lite.md' skills/ba-status/SKILL.md

if rg -q 'ba-collab|ba-notion' skills; then
  echo "paid-only skill wording leaked into community skills"
  exit 1
fi

if rg -ni 'wireframes?|packag(?:e|es|ed|ing)|publish(?:es|ed|ing)?' skills/ba-do/SKILL.md skills/ba-next/SKILL.md skills/ba-status/SKILL.md skills/ba-start/SKILL.md skills/ba-start/steps/*.md \
  | rg -vi 'outside Community scope|point to `docs/upgrade.md`|Do not|Never emit'; then
  echo "paid-only skill wording leaked into community skills"
  exit 1
fi

echo "community skill surface ok"

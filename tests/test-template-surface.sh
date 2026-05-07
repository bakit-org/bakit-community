#!/usr/bin/env bash
set -euo pipefail

required_templates=(
  templates/project-home-template.md
  templates/intake-form-template.md
  templates/requirements-backbone-template.md
  templates/user-story-template.md
  templates/srs-lite-template.md
)

for file in "${required_templates[@]}"; do
  [[ -f "$file" ]] || {
    echo "missing template: $file"
    exit 1
  }
done

if rg -qi 'modules?|collaboration|packag(?:e|es|ed|ing)|publish(?:es|ed|ing)?|client delivery|delegation|wireframes?|compiled html|notion|governance|review packets?|stakeholder-ready|agency|multiple contributors' templates/*.md; then
  echo "paid-only wording leaked into community templates"
  exit 1
fi

echo "community templates ok"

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

rg -q '^# PROJECT-HOME' templates/project-home-template.md
rg -q '`intake.md`' templates/project-home-template.md
rg -q '`backbone.md`' templates/project-home-template.md
rg -q '`user-stories.md`' templates/project-home-template.md
rg -q '`srs-lite.md`' templates/project-home-template.md

rg -q '^# Intake Form' templates/intake-form-template.md
rg -q '^## Raw Request' templates/intake-form-template.md
rg -q '^## Open Questions' templates/intake-form-template.md

rg -q '^# Requirements Backbone' templates/requirements-backbone-template.md
rg -q '^## Functional Requirements' templates/requirements-backbone-template.md
rg -q '^## Non-Functional Requirements' templates/requirements-backbone-template.md

rg -q '^# User Stories' templates/user-story-template.md
rg -q '^### US1' templates/user-story-template.md
rg -q '^Acceptance Criteria' templates/user-story-template.md

rg -q '^# SRS-lite' templates/srs-lite-template.md
rg -q '^## Functional Requirements' templates/srs-lite-template.md
rg -q '^## User Stories Reference' templates/srs-lite-template.md

if rg -qi 'COLLAB-HOME|MODULE-HOME|delegation|Notion|wireframe|packaging|published|compiled' templates/*.md; then
  echo "paid-only language leaked into templates"
  exit 1
fi

echo "template surface ok"


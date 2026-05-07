#!/usr/bin/env bash
set -euo pipefail

rg -q 'project_root: "plans/\{slug\}-\{date\}"' core/contract.yaml
rg -q 'project_home: "plans/\{slug\}-\{date\}/PROJECT-HOME.md"' core/contract.yaml
rg -q 'intake: "plans/\{slug\}-\{date\}/intake.md"' core/contract.yaml
rg -q 'backbone: "plans/\{slug\}-\{date\}/backbone.md"' core/contract.yaml
rg -q 'stories: "plans/\{slug\}-\{date\}/user-stories.md"' core/contract.yaml
rg -q 'srs_lite: "plans/\{slug\}-\{date\}/srs-lite.md"' core/contract.yaml

if rg -q 'module_root|compiled_root|delegation_root|collab_home|wireframe_' core/contract.yaml; then
  echo "paid-only path leaked into community contract"
  exit 1
fi

echo "community contract ok"

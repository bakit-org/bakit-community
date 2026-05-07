#!/usr/bin/env bash
set -euo pipefail

required_files=(
  docs/getting-started.md
  docs/methodology.md
  docs/comparison.md
  docs/upgrade.md
  tests/fixtures/sample-input.md
)

for file in "${required_files[@]}"; do
  [[ -f "$file" ]] || {
    echo "missing required file: $file"
    exit 1
  }
done

rg -q "solo" docs/getting-started.md
rg -q "non-commercial" docs/getting-started.md
rg -q "client work" docs/getting-started.md

rg -q "input -> intake -> backbone -> stories -> srs-lite" docs/methodology.md
rg -q "one operator" docs/methodology.md
rg -q "small to medium" docs/methodology.md

rg -q "BA-kit Community" docs/comparison.md
rg -q "Paid" docs/comparison.md
rg -q "team" docs/comparison.md
rg -q "governance" docs/comparison.md
rg -q "client work" docs/comparison.md

rg -q "upgrade" docs/upgrade.md
rg -q "team" docs/upgrade.md
rg -q "governance" docs/upgrade.md
rg -q "client" docs/upgrade.md
rg -q "packaging" docs/upgrade.md

rg -q "^# Sample Input" tests/fixtures/sample-input.md
rg -q "solo consultant" tests/fixtures/sample-input.md
rg -q "non-commercial" tests/fixtures/sample-input.md

if rg -qi "unlimited|full feature parity|same repo as paid" docs/*.md; then
  echo "docs leak the wrong product framing"
  exit 1
fi

echo "boundary docs ok"

#!/usr/bin/env bash
set -euo pipefail

required_files=(
  README.md
  LICENSE
  AGENTS.md
  CLAUDE.md
)

for file in "${required_files[@]}"; do
  [[ -f "$file" ]] || {
    echo "missing required file: $file"
    exit 1
  }
done

blocked_paths=(
  03_modules
  04_compiled
  COLLAB-HOME.md
  skills/ba-collab/SKILL.md
  skills/ba-notion/SKILL.md
  designs
  delegation
)

for path in "${blocked_paths[@]}"; do
  [[ ! -e "$path" ]] || {
    echo "blocked paid-only path exists: $path"
    exit 1
  }
done

echo "repo shape ok"

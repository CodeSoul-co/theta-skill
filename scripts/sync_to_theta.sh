#!/usr/bin/env bash
set -euo pipefail

theta_repo="${1:-../THETA-main}"
src="theta-workflow"
dest="${theta_repo%/}/skills/theta-workflow"

if [[ ! -f "$src/SKILL.md" ]]; then
  echo "Missing standalone skill source: $src" >&2
  exit 1
fi

mkdir -p "$dest"
rsync -a --delete \
  --exclude '__pycache__/' \
  --exclude '*.pyc' \
  "$src/" "$dest/"

echo "Synced $src -> $dest"

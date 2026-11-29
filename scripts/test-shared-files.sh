#!/usr/bin/env bash
# Fail when the copies of a shared reference differ. Skills install one folder at a time, and the
# installer drops symlinks that leave the folder, so each skill carries its own copy.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

first=skills/review-code/references/writing-style.md
failed=0
for skill in git-workflow issue-workflow; do
  cmp "$first" "skills/$skill/references/writing-style.md" || failed=1
done
if ((failed)); then
  echo "FAIL: make the copies identical" >&2
  exit 1
fi
echo "PASS: shared files are identical"

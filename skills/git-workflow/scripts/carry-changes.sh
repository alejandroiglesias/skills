#!/usr/bin/env bash
# Carry uncommitted edits to tracked files onto a new branch.
#   carry-changes.sh <branch> <base-ref>
# Untracked files, secrets included, stay where they are and never enter the stash.
set -euo pipefail
[ $# -eq 2 ] || { echo "usage: carry-changes.sh <branch> <base-ref>" >&2; exit 2; }
git rev-parse --verify --quiet "$2^{commit}" >/dev/null || { echo "unknown base: $2" >&2; exit 1; }

entry() { git stash list --format='%H %gd' | sed -n "s/^$1 //p"; }
top() { git rev-parse --verify --quiet refs/stash || true; }

before=$(top)
git stash push --quiet -m "git-workflow: $1"
sha=$(top)
[ "$sha" != "$before" ] || { echo "nothing to carry: use git switch" >&2; exit 1; }
changed=$(git diff --name-only "$sha^1" "$sha" | sort)

if ! git switch --quiet --no-track -c "$1" "$2"; then
  git stash apply --quiet --index "$sha" && git stash drop --quiet "$(entry "$sha")"
  echo "could not create $1, the edits are back in place" >&2
  exit 1
fi
if ! git stash apply --quiet --index "$sha"; then
  # git refuses --index on a conflict before it writes anything. Show the conflict in the files.
  git stash apply --quiet "$sha" || true
  echo "conflict on $1. The edits are safe in $(entry "$sha"). Resolve before dropping it." >&2
  exit 3
fi
git stash drop --quiet "$(entry "$sha")"
echo "on $1, edits carried over"
# An edit the base already has drops out of the changes.
comm -23 <(echo "$changed") <(git diff --name-only HEAD | sort) | sed 's/^/already in the base: /'

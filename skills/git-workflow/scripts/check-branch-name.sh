#!/usr/bin/env bash
# Check a branch name against the git-workflow skill's naming patterns.
# Usage: bash check-branch-name.sh [name]   (defaults to the current branch)
name=${1:-$(git branch --show-current)}
types='feat|fix|perf|revert|docs|style|refactor|test|build|ci|chore'

fail() { echo "INVALID: $name ($1)"; exit 1; }

case "$name" in
  master|main|develop) fail "protected branch, create a support branch" ;;
esac

if [[ $name =~ ^(release|hotfix)/ ]]; then
  [[ $name =~ ^(release|hotfix)/[0-9]+\.[0-9]+\.[0-9]+$ ]] || fail "use release/x.x.x or hotfix/x.x.x"
  echo "ok: $name"; exit 0
fi

# Feature branch: [{type}/][{issue-number}-]description
rest=$name
if [[ $rest == */* ]]; then
  [[ $rest =~ ^($types)/ ]] || fail "prefix must be a commit type: ${types//|/, }"
  rest=${rest#*/}
fi
[[ $rest =~ ^([0-9]+-)?[a-z0-9]+(-[a-z0-9]+)*$ ]] || fail "use lowercase words separated by hyphens"
desc=${rest#"${BASH_REMATCH[1]}"}
[[ $desc =~ [a-z] ]] || fail "missing description"
echo "ok: $name"

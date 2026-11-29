#!/usr/bin/env bash
# Snapshot a change into its own worktree, without touching the user's tree, index, stash or branches.
#   snapshot.sh local  <base>                 commits since <base>, plus staged, unstaged and untracked work
#   snapshot.sh branch <branch> <base>        a pushed branch
#   snapshot.sh pr     <number> <base>        a GitHub PR of the remote
#   snapshot.sh clean  <dir>                  remove what one snapshot made
# Run it inside the repo, except clean. REVIEW_REMOTE names the remote (default: origin).
# Prints dir=, worktree=, diff=, base= and head= lines. An empty diff or a bad ref is an error.
set -euo pipefail

remote=${REVIEW_REMOTE:-origin}
die() { echo "snapshot.sh: $*" >&2; exit 1; }

clean() {
  local dir=$1 ref repo
  [[ $dir == */review-code.* && -f $dir/.review-code ]] || die "not a snapshot folder: $dir"
  ref=$(cat "$dir/.review-code")
  repo=$(cat "$dir/.repo")
  [ -d "$dir/worktree" ] && git --git-dir="$repo" worktree remove --force "$dir/worktree"
  [ -n "$ref" ] && git --git-dir="$repo" update-ref -d "$ref"
  rm -rf "$dir"
}

commit_of() { git rev-parse --verify --quiet "$1^{commit}"; }

# The remote's copy of a branch, freshly fetched, else any local ref.
base_commit() {
  git fetch --quiet "$remote" "+refs/heads/$1:refs/remotes/$remote/$1" 2>/dev/null || true
  commit_of "refs/remotes/$remote/$1" || commit_of "$1" || die "unknown base: $1"
}

mode=${1:-}
case "$mode:$#" in
  clean:2) clean "$2"; exit 0 ;;
  local:2) base_name=$2 ;;
  branch:3 | pr:3) base_name=$3 ;;
  *) sed -n '2,8p' "$0" >&2; exit 2 ;;
esac

top=$(git rev-parse --show-toplevel) || die "not inside a git repository"
cd "$top"
base_tip=$(base_commit "$base_name")
dir=$(mktemp -d /tmp/review-code.XXXXXX)
: > "$dir/.review-code"
(cd "$(git rev-parse --git-common-dir)" && pwd) > "$dir/.repo"
trap '[ $? -eq 0 ] || clean "$dir"' EXIT

case "$mode" in
  local)
    # A copy of the index collects the working state as a commit that no ref points to.
    index=$(git rev-parse --git-path index)
    [ -f "$index" ] && cp "$index" "$dir/index"
    GIT_INDEX_FILE="$dir/index" git add -A
    tree=$(GIT_INDEX_FILE="$dir/index" git write-tree)
    rm -f "$dir/index"
    head=$(commit_of HEAD)
    if [ "$tree" != "$(git rev-parse 'HEAD^{tree}')" ]; then
      head=$(git -c user.name=review-code -c user.email=review-code@localhost commit-tree "$tree" -p HEAD -m snapshot)
    fi
    ;;
  branch)
    git fetch --quiet "$remote" "+refs/heads/$2:refs/remotes/$remote/$2" || die "cannot fetch branch $2"
    head=$(commit_of "refs/remotes/$remote/$2")
    ;;
  pr)
    ref="refs/review-code/$(basename "$dir")"
    echo "$ref" > "$dir/.review-code"
    git fetch --quiet "$remote" "+refs/pull/$2/head:$ref" || die "cannot fetch PR $2"
    head=$(commit_of "$ref")
    ;;
esac

base=$(git merge-base "$base_tip" "$head") || die "no common history with $base_name"
git diff --no-ext-diff --no-textconv "$base" "$head" > "$dir/change.diff"
[ -s "$dir/change.diff" ] || die "the change is empty"
git -c core.hooksPath=/dev/null worktree add --quiet --detach "$dir/worktree" "$head"

printf 'dir=%s\nworktree=%s\ndiff=%s\nbase=%s\nhead=%s\n' "$dir" "$dir/worktree" "$dir/change.diff" "$base" "$head"

#!/usr/bin/env bash
# Behavioral test for skills/review-code/scripts/snapshot.sh, in throwaway repositories.
set -uo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SNAP="$REPO/skills/review-code/scripts/snapshot.sh"
T="$(mktemp -d "${TMPDIR:-/tmp}/test-review-snapshot.XXXXXX")"
trap 'rm -rf "$T"' EXIT
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
failures=0

ok() { if eval "$2"; then echo "ok: $1"; else echo "FAIL: $1"; failures=$((failures + 1)); fi; }
field() { sed -n "s/^$1=//p" <<<"$out"; }
git_q() { git -c user.name=T -c user.email=t@example.com "$@" >/dev/null 2>&1; }

git init -q --bare -b main "$T/origin.git"
git clone -q "$T/origin.git" "$T/r" 2>/dev/null
cd "$T/r" || exit 1
git switch -qc main 2>/dev/null
printf 'a\n' >a; printf 'gone\n' >gone; printf 'ignored\n' >.gitignore
git add . && git_q commit -m base && git push -q -u origin main
git switch -qc feat/x
echo stashed >>a; git_q stash push -m precious
echo committed >>a; git_q commit -am work
echo staged >>a; git add a; echo unstaged >>a
echo new >"un tracked"; echo ita >ita; git add -N ita; rm gone; echo no >ignored
before="$(git status --porcelain; git stash list; git rev-parse HEAD; git ls-files -s; shasum .git/index; git for-each-ref)"

out="$(bash "$SNAP" local main)"; ok "local succeeds" "[ $? -eq 0 ]"
diff="$(field diff)"; tree="$(field worktree)"; dir="$(field dir)"
for line in '+committed' '+staged' '+unstaged' '+new' '+ita' '-gone'; do
  ok "local diff has $line" "grep -qxF -- '$line' '$diff'"
done
ok "local diff omits ignored and stashed work" "! grep -qE '^\+(no|stashed)$' '$diff'"
ok "worktree holds the working state" "cmp -s a '$tree/a' && [ ! -e '$tree/gone' ] && [ -e '$tree/un tracked' ]"
out2="$out"; out="$(bash "$SNAP" local main)"; dir2="$(field dir)"
ok "two snapshots never share a folder" "[ -n '$dir2' ] && [ '$dir' != '$dir2' ]"
bash "$SNAP" clean "$dir" >/dev/null; bash "$SNAP" clean "$dir2" >/dev/null
ok "clean removes folders and worktrees" "[ ! -e '$dir' ] && [ \$(git worktree list | wc -l) -eq 1 ]"
after="$(git status --porcelain; git stash list; git rev-parse HEAD; git ls-files -s; shasum .git/index; git for-each-ref)"
ok "tree, index, stash and refs are untouched" "[ \"\$before\" = \"\$after\" ]"

out="$(cd "$T" && mkdir -p r/sub && cd r/sub && bash "$SNAP" local main)"
ok "works from a subdirectory" "grep -qxF -- '+ita' '$(field diff)'"
bash "$SNAP" clean "$(field dir)" >/dev/null

git push -q origin feat/x:feat/x feat/x:refs/pull/7/head
out="$(bash "$SNAP" branch feat/x main)"; ok "branch diff has only pushed work" "grep -qxF '+committed' '$(field diff)' && ! grep -q '+staged' '$(field diff)'"
bash "$SNAP" clean "$(field dir)" >/dev/null
out="$(bash "$SNAP" pr 7 main)"; ok "pr diff has the PR head" "grep -qxF '+committed' '$(field diff)'"
one="$(field dir)"; out="$(bash "$SNAP" pr 7 main)"; ok "the same PR can be snapshotted twice" "[ -s '$(field diff)' ]"
bash "$SNAP" clean "$one" >/dev/null; bash "$SNAP" clean "$(field dir)" >/dev/null
ok "pr leaves no refs behind" "! git for-each-ref | grep -q refs/review-code"

out="$(bash "$SNAP" pr 7 main)"; dir="$(field dir)"
(cd "$T" && bash "$SNAP" clean "$dir") >/dev/null 2>&1
ok "clean works from outside the repo" "[ ! -e '$dir' ] && [ \$(git worktree list | wc -l) -eq 1 ] && ! git for-each-ref | grep -q refs/review-code"

git_q reset --hard; git clean -fdq; out="$(bash "$SNAP" local main)"
ok "a clean tree is reviewed at HEAD itself" "[ \"$(field head)\" = \"$(git rev-parse HEAD)\" ]"
bash "$SNAP" clean "$(field dir)" >/dev/null

git_q tag v1 main
out="$(bash "$SNAP" local v1)"; ok "local accepts a tag as base" "grep -qxF '+committed' '$(field diff)'"
bash "$SNAP" clean "$(field dir)" >/dev/null
bash "$SNAP" local no-such-ref >/dev/null 2>&1; ok "bad base fails" "[ $? -ne 0 ]"
bash "$SNAP" branch main main >/dev/null 2>&1; ok "empty diff fails" "[ $? -ne 0 ]"
bash "$SNAP" clean "$T/r" >/dev/null 2>&1; ok "clean refuses a folder it did not make" "[ $? -ne 0 ] && [ -e '$T/r/a' ]"

[ "$failures" -eq 0 ] && echo "PASS" || { echo "$failures failed"; exit 1; }

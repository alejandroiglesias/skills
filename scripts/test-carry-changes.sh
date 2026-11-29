#!/usr/bin/env bash
# Behavioral test for skills/git-workflow/scripts/carry-changes.sh, in throwaway repositories.
set -uo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CARRY="$REPO/skills/git-workflow/scripts/carry-changes.sh"
T="$(mktemp -d "${TMPDIR:-/tmp}/test-carry-changes.XXXXXX")"
trap 'rm -rf "$T"' EXIT
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
failures=0
ok() { if eval "$2"; then echo "ok: $1"; else echo "FAIL: $1"; failures=$((failures + 1)); fi; }

# main and develop differ at the top of a; another session's stash exists; .env is untracked.
make() {
  rm -rf "$T/o.git" "$T/r"; git init -q --bare -b main "$T/o.git"; git clone -q "$T/o.git" "$T/r" 2>/dev/null; cd "$T/r" || exit 1
  git config user.name T; git config user.email t@example.com; git switch -qc main 2>/dev/null
  printf '1\n2\n3\n4\n5\n6\n7\n8\n9\n' >a; echo b >b; git add .; git commit -qm base; git push -q -u origin main
  git switch -qc develop; sed -i.bak 's/^1$/one/' a; rm a.bak; git commit -qam dev; git push -q origin develop; git switch -q main
  echo other >>b; git stash push -qm "other session"
  echo "SECRET=hunter2-$RANDOM" >.env
}
secret_stored() { git rev-list --all --reflog --objects >/dev/null; [ -e ".git/objects/$(git hash-object .env | sed 's#^..#&/#')" ]; }

make; sed -i.bak 's/^9$/nine/' a; rm a.bak
ok "plain switch is blocked" "! git switch -q --no-track -c x origin/develop 2>/dev/null"
other="$(git rev-parse 'stash@{0}')"
bash "$CARRY" feat/x origin/develop >"$T/out" 2>&1; ok "carries the edits" "[ $? -eq 0 ]"
ok "on the new branch, without an upstream" "[ \$(git branch --show-current) = feat/x ] && ! git rev-parse -q --verify '@{u}' >/dev/null 2>&1"
ok "edit and base are both there" "grep -qx nine a && grep -qx one a"
ok "only the other session's stash is left" "[ \$(git stash list | wc -l) -eq 1 ] && [ \$(git rev-parse 'stash@{0}') = $other ]"
ok "untracked secret stays in place, out of git objects" "[ -s .env ] && ! secret_stored"

make; sed -i.bak 's/^1$/uno/' a; rm a.bak
bash "$CARRY" feat/x origin/develop >"$T/out" 2>&1; ok "a conflict is reported" "[ $? -ne 0 ] && grep -qi 'stash' '$T/out'"
ok "a conflict keeps the saved work" "[ \$(git stash list | wc -l) -eq 2 ]"

make; sed -i.bak 's/^9$/nine/' a; rm a.bak
bash "$CARRY" feat/x origin/nope >"$T/out" 2>&1; ok "a bad base fails" "[ $? -ne 0 ]"
ok "a bad base restores everything" "grep -qx nine a && [ \$(git branch --show-current) = main ] && [ \$(git stash list | wc -l) -eq 1 ]"

make; echo staged >>b; git add b; sed -i.bak 's/^9$/nine/' a; rm a.bak
bash "$CARRY" feat/x origin/develop >"$T/out" 2>&1; ok "staged edits stay staged" "git diff --cached --name-only | grep -qx b && git diff --name-only | grep -qx a"

[ "$failures" -eq 0 ] && echo "PASS" || { echo "$failures failed"; exit 1; }

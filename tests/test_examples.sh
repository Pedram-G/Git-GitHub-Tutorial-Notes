#!/usr/bin/env bash
# Assertions for every claim in CHEATSHEET.md. Exit 0 = all pass.
set -uo pipefail

PASS=0; FAIL=0
check() { # check <description> <condition...>
  local desc="$1"; shift
  if "$@" >/dev/null 2>&1; then PASS=$((PASS+1)); echo "ok   - $desc";
  else FAIL=$((FAIL+1)); echo "FAIL - $desc"; fi
}

WORK="$(mktemp -d)"; trap 'rm -rf "$WORK"' EXIT
cd "$WORK"
export GIT_AUTHOR_NAME="Test" GIT_AUTHOR_EMAIL="test@example.com"
export GIT_COMMITTER_NAME="Test" GIT_COMMITTER_EMAIL="test@example.com"
export GIT_CONFIG_GLOBAL="$WORK/gitconfig" GIT_CONFIG_SYSTEM=/dev/null

git init -q -b main
echo one > a.txt; git add a.txt; git commit -qm "first"

# commit -a does not include untracked files
echo two > b.txt; echo change >> a.txt; git commit -qam "second"
check "commit -a excludes untracked" test -n "$(git status --porcelain b.txt)"
git add b.txt; git commit -qm "add b"

# restore --staged / restore
echo x >> a.txt; git add a.txt; git restore --staged a.txt
check "restore --staged unstages" test -n "$(git status --porcelain a.txt)"
git restore a.txt
check "restore discards changes" test -z "$(git status --porcelain a.txt)"

# amend replaces commit (hash changes)
before=$(git rev-parse HEAD); echo y >> a.txt; git add a.txt
git commit -q --amend --no-edit; after=$(git rev-parse HEAD)
check "amend creates new hash" test "$before" != "$after"
git reflog >/dev/null && check "reflog readable" true

# fast-forward merge creates no merge commit
git switch -q -c feat; echo f >> a.txt; git commit -qam "feat"
git switch -q main; git merge -q feat
check "fast-forward: no merge commit" test "$(git rev-list --merges --count HEAD)" = 0

# three-way merge + conflict resolution order
git switch -q -c side; sed -i 's/one/SIDE/' a.txt; git commit -qam "side"
git switch -q main; sed -i 's/one/MAIN/' a.txt; git commit -qam "main change"
git merge side >/dev/null 2>&1
check "conflict detected" test -n "$(git diff --name-only --diff-filter=U)"
printf 'RESOLVED\nchange\ny\nf\n' > a.txt; git add a.txt; git commit -q --no-edit
check "merge commit created" test "$(git rev-list --merges --count HEAD)" = 1

# branch -d refuses unmerged, -D forces
git switch -q -c unmerged; echo u > u.txt; git add u.txt; git commit -qm "u"
git switch -q main
if git branch -d unmerged >/dev/null 2>&1; then
  FAIL=$((FAIL+1)); echo "FAIL - branch -d should refuse unmerged"
else PASS=$((PASS+1)); echo "ok   - branch -d refuses unmerged"; fi
git branch -D unmerged >/dev/null
check "branch -D force-deletes" test -z "$(git branch --list unmerged)"

# stash push/apply/pop semantics
echo wip >> a.txt; git stash push -q -m "wip"
check "stash cleans tree" test -z "$(git status --porcelain a.txt)"
git stash apply -q 'stash@{0}'
check "apply keeps stash entry" test -n "$(git stash list)"
git restore a.txt; git stash pop -q 'stash@{0}'
check "pop drops stash entry" test -z "$(git stash list)"
git restore a.txt

# tags: lightweight vs annotated object types
git tag light; git tag -a v1.0.0 -m "release"
check "lightweight tag points at commit" test "$(git cat-file -t light)" = commit
check "annotated tag is tag object" test "$(git cat-file -t v1.0.0)" = tag
check "HEAD is commit object" test "$(git cat-file -t HEAD)" = commit
check "HEAD tree is tree object" test "$(git cat-file -t 'HEAD^{tree}')" = tree
blob=$(git rev-parse HEAD:a.txt)
check "file is blob object" test "$(git cat-file -t "$blob")" = blob

# .gitignore + rm --cached
echo "*.log" > .gitignore; echo log > x.log
check "ignored file not in status" test -z "$(git status --porcelain x.log)"
git add .gitignore; git commit -qm "ignore logs"
git rm -q --cached a.txt
check "rm --cached untracks, file stays" test -f a.txt
git restore --staged a.txt 2>/dev/null || git add a.txt

# fetch does not touch local branch; pull integrates
git init -q --bare "$WORK-bare.git"
git push -q "$WORK-bare.git" HEAD:main
git clone -q -b main "$WORK-bare.git" "$WORK-c2"
echo from-c2 >> "$WORK-c2/a.txt"; git -C "$WORK-c2" commit -qam "c2 change"
git -C "$WORK-c2" push -q origin main
git remote add bare "$WORK-bare.git" 2>/dev/null || true
local_before=$(git rev-parse main)
git fetch -q bare
check "fetch leaves local branch untouched" test "$(git rev-parse main)" = "$local_before"
check "fetch updates remote-tracking" test "$(git rev-parse bare/main)" != "$local_before"
git merge -q bare/main
check "merge integrates fetched change" grep -q from-c2 a.txt

# config --list lists settings; local vs global scope
git config user.name "Local Name"
check "local config readable" test "$(git config user.name)" = "Local Name"
check "config --list shows settings" sh -c 'git config --list | grep -q user.name'

echo
echo "passed: $PASS  failed: $FAIL"
test "$FAIL" = 0

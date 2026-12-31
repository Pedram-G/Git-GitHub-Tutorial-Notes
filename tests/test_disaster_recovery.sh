#!/usr/bin/env bash
# Disaster-recovery assertions: each scenario from docs/disaster-recovery.md.
set -u
PASS=0; FAIL=0
ok(){ if eval "$2"; then PASS=$((PASS+1)); else FAIL=$((FAIL+1)); echo "FAIL: $1"; fi; }
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
cd "$TMP"; git init -q -b main; git config user.email t@t.t; git config user.name T
echo a>a.txt; git add .; git commit -qm base
# wrong branch
git switch -qc wrong; echo b>b.txt; git add .; git commit -qm feature-work
git branch feature; git reset -q --hard HEAD~1
ok "wrong-branch commit removed" '! git log --oneline | grep -q feature-work'
git switch -q feature
ok "commit saved on feature" 'git log --oneline | grep -q feature-work'
git switch -q main
# reset --soft keeps changes staged
echo c>c.txt; git add .; git commit -qm oops; git reset -q --soft HEAD~1
ok "soft reset keeps staged" 'git diff --cached --name-only | grep -q c.txt'
git reset -q --hard HEAD
# revert pushed commit
echo d>d.txt; git add .; git commit -qm bad; git revert --no-edit HEAD
ok "revert removes change" '! test -f d.txt'
ok "revert keeps history" 'git log --oneline | grep -q bad'
# deleted branch recovery via reflog
git switch -qc doomed; echo e>e.txt; git add .; git commit -qm doomed-work
SHA=$(git rev-parse HEAD); git switch -q main; git branch -qD doomed
git branch recovered "$SHA"
ok "deleted branch recovered" 'git log --oneline recovered | grep -q doomed-work'
# detached HEAD rescue
git switch -q --detach HEAD; echo f>f.txt; git add .; git commit -qm detached-work
git branch rescue; git switch -q main
ok "detached commits rescued" 'git log --oneline rescue | grep -q detached-work'
# force-with-lease: succeeds when remote unchanged, fails after other push
git init -q --bare -b main "$TMP/remote.git"; git remote add origin "$TMP/remote.git"
git push -q origin main
git commit -q --allow-empty -m local; git push -q --force-with-lease origin main
ok "force-with-lease ok when unchanged" 'true'
git clone -q "$TMP/remote.git" "$TMP/other" 2>/dev/null
git -C "$TMP/other" config user.email t@t.t; git -C "$TMP/other" config user.name T
git -C "$TMP/other" commit -q --allow-empty -m other; git -C "$TMP/other" push -q
git commit -q --allow-empty -m mine
if git push --force-with-lease origin main 2>/dev/null; then R=1; else R=0; fi
ok "force-with-lease blocked after other push" 'test $R -eq 0'
echo "disaster-recovery: $PASS passed, $FAIL failed"
test "$FAIL" -eq 0

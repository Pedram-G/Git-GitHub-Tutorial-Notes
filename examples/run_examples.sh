#!/usr/bin/env bash
# Narrated walkthrough of the cheat-sheet commands in a throwaway repo.
# Usage: bash examples/run_examples.sh
set -euo pipefail

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
cd "$WORK"
export GIT_AUTHOR_NAME="Demo" GIT_AUTHOR_EMAIL="demo@example.com"
export GIT_COMMITTER_NAME="Demo" GIT_COMMITTER_EMAIL="demo@example.com"

step() { printf '\n=== %s ===\n' "$1"; }

step "init + first commit"
git init -q -b main
echo "hello" > hello.txt
git add hello.txt
git commit -q -m "Initial commit"
git status -s
git log --oneline

step "branch + fast-forward merge"
git switch -q -c feature
echo "feature work" >> hello.txt
git commit -qam "Add feature work"
git switch -q main
git merge -q feature
git log --oneline

step "three-way merge with conflict"
git switch -q -c side-a
sed -i 's/hello/HELLO-A/' hello.txt
git commit -qam "Greeting A"
git switch -q main
sed -i 's/hello/HELLO-B/' hello.txt
git commit -qam "Greeting B"
if git merge side-a; then
  echo "unexpected: merge should conflict" >&2; exit 1
fi
echo "--- conflict markers ---"; cat hello.txt
printf 'HELLO\nfeature work\n' > hello.txt
git add hello.txt
git commit -q --no-edit
git log --oneline --graph --decorate --all

step "stash"
echo "work in progress" >> hello.txt
git stash push -q -m "wip"
git stash list
git stash pop -q
git restore hello.txt

step "tag"
git tag -a v1.0.0 -m "Release 1.0.0"
git tag --list
git show v1.0.0 --stat | head -n 5

step "objects + reflog"
echo "HEAD type: $(git cat-file -t HEAD)"
echo "tree type: $(git cat-file -t 'HEAD^{tree}')"
git reflog | head -n 3

step "done"
echo "All examples ran successfully in $WORK (now removed)."

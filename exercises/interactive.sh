#!/usr/bin/env bash
# Interactive Git exercises. Usage:
#   bash exercises/interactive.sh          # interactive quiz
#   bash exercises/interactive.sh --demo   # print scenarios + answers
set -u
Q=("Stage all changes" "Undo last commit, keep changes staged" "Download remote changes without merging" "Recover a deleted branch: first command" "Safe force-push")
A=("git add ." "git reset --soft HEAD~1" "git fetch" "git reflog" "git push --force-with-lease")
if [ "${1:-}" = "--demo" ]; then
  for i in "${!Q[@]}"; do echo "Q$((i+1)): ${Q[$i]}"; echo "  -> ${A[$i]}"; done; exit 0
fi
score=0
for i in "${!Q[@]}"; do
  printf 'Q%s: %s\n> ' "$((i+1))" "${Q[$i]}"; read -r ans || ans=""
  if [ "$ans" = "${A[$i]}" ]; then echo "Correct"; score=$((score+1));
  else echo "Answer: ${A[$i]}"; fi
done
echo "Score: $score/${#Q[@]}"

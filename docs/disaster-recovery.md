# Disaster recovery — “I made a mistake”

Every scenario below is exercised by `tests/test_disaster_recovery.sh`.

## Committed to the wrong branch
```bash
git branch feature        # keep the commit on a new branch
git reset --hard HEAD~1   # remove it from the current branch
git switch feature
```

## Wrong last commit (not pushed)
```bash
git reset --soft HEAD~1   # undo commit, keep changes staged
# or: git commit --amend  # fix message / add forgotten files
```

## Wrong commit already pushed (shared branch)
```bash
git revert HEAD           # safe: adds an undo commit, no history rewrite
git push
```

## Deleted a branch by accident
```bash
git reflog                # find the last commit of the branch
git branch recovered <sha>
```

## Detached HEAD with new commits
```bash
git branch rescue         # save the commits before switching away
git switch main
```

## Force-push safely
```bash
git push --force-with-lease   # fails if someone else pushed meanwhile
```
Plain `--force` can overwrite teammates' work; `--force-with-lease`
checks the remote is where you last saw it.

## Committed a secret
Rotate/revoke the secret first — history rewriting does not un-leak it.
Then remove it from history (e.g. `git filter-repo`) and force-push
with lease, and tell collaborators to re-clone.

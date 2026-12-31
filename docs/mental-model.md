# Git mental model

![Git mental model](../figures/mental-model.svg)

Four places a change can live:

| Place | What it is | Commands |
|---|---|---|
| Working tree | Files on disk you edit | `git status`, `git diff` |
| Staging area (index) | Snapshot proposed for next commit | `git add`, `git diff --staged` |
| Local repository | Commits on your machine (`.git/`) | `git commit`, `git log` |
| Remote repository | Shared copy (e.g. GitHub) | `git push`, `git fetch`, `git pull` |

Key ideas:
- A commit is a snapshot of the staging area, not a diff.
- A branch is a movable pointer to a commit; HEAD points at the current branch.
- `fetch` downloads without touching your branches; `pull` = fetch + merge.
- Nothing committed is truly lost quickly: `git reflog` remembers where
  HEAD has been.

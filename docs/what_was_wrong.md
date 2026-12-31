# Audit of the original 2023 note

The original single-file Persian note (673 lines, March 2023) had good topic
coverage but accumulated errors. Each item below was verified against Git's
actual behaviour (see `tests/test_examples.sh`) and fixed in the reorganised
notes. The original is preserved unchanged at `notes/fa/original-2023.md`.

## Typos that break commands

| Original | Correct | Note |
|---|---|---|
| `git confing --global --add safe.directory …` | `git config …` | Also, `safe.directory` is only needed for "dubious ownership" errors, not first use |
| `git restor …` | `git restore …` | |
| `git bramch -D …` | `git branch -D …` | |
| `git branch --d …` | `git branch -d …` | `--d` is not a flag |
| `git branch --d --force …` | `git branch -D …` | |
| `git push origin --deleted …` | `git push origin --delete …` | |
| `git stash poop …` | `git stash pop …` | |
| `git log --onelline` | `git log --oneline` | |
| `Touch help.txt` | `touch help.txt` | Case-sensitive on Linux |
| `Git cat-file …`, `Git push …` | `git …` | |
| `git push –set-upstream …` | `git push --set-upstream …` | En-dash instead of two hyphens |
| `git .gitignore` | `touch .gitignore` | `git` has no such subcommand |
| `git rm -r --cache …` | `git rm --cached …` | `--cache` is not a flag |
| "lightway tag" | lightweight tag | |
| "confilicts", "initilizing", "Commiting" | conflicts, initializing, committing | |

## Wrong syntax / wrong mental model

1. **`git merge <feature> <main>`** — merge takes one branch and merges it
   into the *current* branch. Switch to the target first.
2. **Conflict resolution order** — the note committed first, then merged
   again. Correct order: merge → edit conflicted files → `git add` →
   `git commit` to complete the merge.
3. **`git branch <current> <new>` for switching** — that creates a branch
   named `<current>` pointing at `<new>`; switching is `git switch`.
   Renaming is `git branch -m <old> <new>`.
4. **`git clone -b <branch>`** without a URL — the repository URL is required.
5. **`git config --list` = "list of all authors"** — it lists configuration
   settings.
6. **Omitting `--global` "adds a new username/email"** — it sets the value
   for the current repository only.
7. **`git commit -a`** — stages *tracked* files only; untracked files are
   not committed. The note implied everything.
8. **`git stash apply` "also runs git status"** — it prints status-like
   output but does not run the command; more importantly `apply` keeps the
   stash entry while `pop` drops it.
9. **`git stash save`** — deprecated spelling; modern form is
   `git stash push -m "…"`.
10. **Rebase example** ended with `git merge develop` while still on
    `develop` — must `git switch main` first.
11. **Fetch description** conflated updating `origin/main` with updating
    local `main`; fetch never touches the working branch. `pull` is
    fetch + integrate, not merely "fetch and merge behind the scenes"
    (integration can be rebase).
12. **Reflog description** — reflog is the history of HEAD/ref movements,
    not "every event in the repository from start to end"; entries expire
    (default 90 days).
13. **`.git/objects/pack` and `info` "always empty"** — false; `pack/`
    holds packfiles in any cloned repository.
14. **Tree = "the workspace"** — a tree object is a directory listing
    snapshot, not the working directory.
15. **`cat-file` hash example** suggested concatenating folder + filename
    manually; you pass the full hash (or any unambiguous prefix/ref).
16. **Detached HEAD** — checking out a commit hash was described without
    warning that new commits there are easily lost; use a branch to keep work.
17. **`master` assumed everywhere** — modern default is `main`; notes now
    use `main` and mention the rename.
18. **Numbering** — duplicate "22", missing "3" in the misc list; reorganised
    into topic files instead.

## Repository hygiene

- `.obsidian/` vault state was committed; now ignored (workspace files).
- README only said "open with Obsidian"; replaced with an English README
  that renders on GitHub without extra tools.
- No licence; MIT added.
- One 673-line file; split into topic notes under `notes/fa/`.

# Git Cheat Sheet

Every command below is exercised by [`tests/test_examples.sh`](tests/test_examples.sh).

## Setup

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --list                      # all settings (not "all authors")
git init -b main                       # new repo, initial branch named main
git clone <url>                        # clone a repository
git clone -b <branch> <url>            # clone a specific branch
```

`--global` writes to `~/.gitconfig`; without it, the setting is local to the
current repository (it does not "add another user").

## Daily workflow

```bash
git status -s                          # short status
git add <file>                         # stage one file
git add .                              # stage everything under current dir
git commit -m "message"
git commit -am "message"               # stage tracked changes + commit
                                       # (untracked files are NOT included)
git log --oneline --graph --decorate --all
git diff                               # unstaged changes
git diff --staged                      # staged changes
git diff main..feature                 # diff between two branches
```

## Undoing

```bash
git restore --staged <file>            # unstage, keep working-tree changes
git restore <file>                     # discard working-tree changes
git commit --amend --no-edit           # fold staged changes into last commit
git commit --amend -m "new message"    # …and change the message
                                       # (amend replaces the commit; new hash)
git reflog                             # history of HEAD movements (recovery)
git show 'HEAD@{1}'                    # inspect a reflog entry
```

Never amend or rebase commits that others have already pulled.

## Branches

```bash
git branch                             # list local branches
git branch -a                          # local + remote-tracking branches
git switch <branch>                    # switch branch (modern; checkout works too)
git switch -c <new-branch>             # create and switch
git switch -c <new> <start-point>      # branch from a specific commit/branch
git branch -m <old> <new>              # rename a branch
git branch -d <branch>                 # delete (merged branches only)
git branch -D <branch>                 # force-delete (unmerged work is lost)
git switch --detach <commit>           # inspect an old commit (detached HEAD)
```

## Merge and rebase

```bash
git switch main
git merge feature                      # merge feature INTO current branch
git merge --abort                      # give up on a conflicted merge
# resolve conflicts: edit files, remove <<<<<<< ======= >>>>>>> markers, then
git add <resolved-file>
git commit                             # completes the merge

git switch feature
git rebase main                        # replay feature commits onto main
git rebase --continue                  # after resolving a conflict
git rebase --skip                      # drop the conflicting commit
git rebase --abort                     # back to pre-rebase state
```

- **Fast-forward merge:** the target branch has no new commits since the
  feature branched off, so Git just moves the pointer. No merge commit.
- **Three-way merge:** both branches moved; Git creates a merge commit using
  the common ancestor.
- `git merge` takes **one** branch to merge into the current one — there is
  no `git merge <a> <b>` form.

## Remotes

```bash
git remote add origin <url>
git push -u origin main                # first push; -u sets upstream
git push                               # subsequent pushes
git push origin --delete <branch>      # delete a remote branch
git fetch origin                       # download, do not integrate
git merge origin/main                  # integrate fetched changes manually
git pull                               # fetch + integrate (merge by default)
```

`fetch` updates remote-tracking branches (`origin/main`) only; your local
branch is untouched until you merge/rebase. `pull` = fetch + integrate.

## Stash

```bash
git stash push -m "message"            # stash tracked changes
git stash push --include-untracked     # …including untracked files
git stash push --keep-index            # stash unstaged, keep staged
git stash list
git stash show 'stash@{0}'
git stash apply 'stash@{0}'            # reapply, keep the stash entry
git stash pop 'stash@{0}'              # reapply and drop the entry
git stash drop 'stash@{0}'
git stash branch <new-branch> 'stash@{0}'
```

`git stash save` is the old spelling of `push`; prefer `push`. The newest
stash is `stash@{0}`.

## Tags and releases

```bash
git tag                                # list tags
git tag v1.0.0                         # lightweight tag on HEAD
git tag -a v1.1.0 -m "Release 1.1.0"   # annotated tag (recommended)
git tag -a v1.0.0 -m "msg" <commit>    # tag an older commit
git show v1.1.0
git push origin v1.1.0                 # tags are not pushed by default
git push origin --tags                 # push all tags
git tag -d v1.0.0                      # delete local tag
git push origin --delete v1.0.0        # delete remote tag
```

## .gitignore

```gitignore
# .gitignore — patterns for files Git should not track
*.log
__pycache__/
.obsidian/workspace.json
```

Ignoring only affects **untracked** files. To stop tracking a file that is
already committed (it stays on disk):

```bash
git rm --cached <file>
git commit -m "Stop tracking <file>"
```

## Issues from commit messages (GitHub)

```
git commit -m "Fix index rendering, fixes #2"
```

Keywords: `fix`, `fixes`, `fixed`, `close`, `closes`, `closed`, `resolve`,
`resolves`, `resolved` followed by `#<number>` close the issue when the
commit lands on the default branch.

## Inspecting objects

Git has four object types: **blob** (file contents), **tree** (directory
listing), **commit** (snapshot + metadata + parent), **annotated tag**.

```bash
git cat-file -t <hash>                 # object type
git cat-file -p <hash>                 # object contents
git cat-file -p HEAD^{tree}            # tree of the current commit
```

Objects live in `.git/objects/`; `pack/` holds packed objects (not empty in
real repositories) and `info/` holds auxiliary data.

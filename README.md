# Git & GitHub Tutorial Notes

Personal Git/GitHub study notes by **Pedram Ghiasvand**, originally written in
Persian in March 2023 and reorganised and corrected in December 2026.

> **Honest framing:** these are learning notes, not a portfolio project. The
> evidence of Git skill is the commit/PR history of my other repositories.
> What this repo adds is a corrected, organised, *tested* reference — every
> command in the cheat sheet is exercised by an automated script.

## Contents

| Path | What it is |
|---|---|
| [`CHEATSHEET.md`](CHEATSHEET.md) | One-page English cheat sheet (setup, staging, branches, merge/rebase, stash, tags, remotes, undo, inspection) |
| [`notes/fa/`](notes/fa/) | Corrected Persian notes, split by topic |
| [`notes/fa/original-2023.md`](notes/fa/original-2023.md) | The original 2023 note, preserved unchanged |
| [`examples/run_examples.sh`](examples/run_examples.sh) | Executable walkthrough: init → commit → branch → merge → conflict → stash → tag → reflog, in a throwaway repo |
| [`tests/test_examples.sh`](tests/test_examples.sh) | Assertions that the examples actually work |
| [`docs/what_was_wrong.md`](docs/what_was_wrong.md) | Audit of errors found in the original note and how each was fixed |
| [`docs/github-advanced.md`](docs/github-advanced.md) | Advanced GitHub: PR review, Actions, Projects, releases, protection |
| [`docs/disaster-recovery.md`](docs/disaster-recovery.md) | “I made a mistake” scenarios, each tested |
| [`docs/mental-model.md`](docs/mental-model.md) | Where a change lives: working tree → staging → local → remote |
| [`exercises/`](exercises/) | Interactive command quiz and hands-on drills |

## Quick start

```bash
bash examples/run_examples.sh   # narrated demo in a temp directory
bash tests/test_examples.sh     # verify every claim (exit 0 = pass)
bash tests/test_disaster_recovery.sh
bash exercises/interactive.sh   # quiz yourself
```

Requires only `git` and `bash`. Nothing is written outside a temporary
directory, and no network access is needed.

## Topics covered

File states (modified → staged → committed), first push to GitHub,
`.gitignore`, cloning, fast-forward vs three-way merge, resolving conflicts,
stash, tags and releases, closing issues from commit messages, `commit
--amend`, rebase, fetch vs pull, reflog, and Git object types
(blob/tree/commit/annotated tag) with `cat-file`.

## Licence

[MIT](LICENSE) — reuse freely with attribution.

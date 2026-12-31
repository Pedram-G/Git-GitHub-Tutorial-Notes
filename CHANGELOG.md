# Changelog

## 1.1.0 — 2026-12-31

- Added advanced GitHub section (PR review, Actions, Projects, releases,
  branch protection, Dependabot).
- Added disaster-recovery guide with tested scenarios (wrong branch,
  soft reset, revert, deleted-branch and detached-HEAD recovery,
  `--force-with-lease`).
- Added mental-model diagram (`figures/mental-model.svg`).
- Added interactive exercises (`exercises/interactive.sh`).
- Removed `.obsidian/` vault config from the tree (kept in history).

## 1.0.0 — 2026-12-31

- Reorganised the single 673-line 2023 note into topic files under
  `notes/fa/`; original preserved at `notes/fa/original-2023.md`.
- Fixed ~25 errors (typos that break commands, wrong merge/conflict/stash/
  fetch semantics, false claims about config and object storage) — see
  `docs/what_was_wrong.md`.
- Added English README and `CHEATSHEET.md`.
- Added executable examples (`examples/run_examples.sh`) and assertions
  (`tests/test_examples.sh`) covering every cheat-sheet claim.
- Added MIT licence and `.gitignore` for Obsidian vault state.

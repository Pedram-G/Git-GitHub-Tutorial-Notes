# Advanced GitHub

## Pull requests and review
- Open a PR from a feature branch; keep it small and focused.
- Request review, address comments with new commits (do not force-push
  during review unless the team agrees), resolve conversations.
- Merge strategies: merge commit (keeps history), squash (one commit),
  rebase (linear). Pick per repository policy.
- Draft PRs signal work in progress; CODEOWNERS auto-requests reviewers.

## Issues and Projects
- Issue templates and labels (bug, enhancement, documentation).
- Link PRs to issues: `Fixes #12` in the PR body closes the issue on merge.
- Projects boards track status across repositories.

## GitHub Actions
```yaml
name: CI
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v7
      - run: bash tests/test_examples.sh
```
- Workflows live in `.github/workflows/`; jobs run in parallel by default,
  `needs:` orders them; matrices test several versions at once.
- Secrets go in Settings → Secrets and variables → Actions, never in code.
- Cache dependencies with `actions/cache` to speed runs.

## Releases and tags
```bash
git tag -a v1.1.0 -m "v1.1.0"
git push origin v1.1.0
```
Then draft a release from the tag on GitHub with notes and assets.

## Branch protection
Require PRs, passing checks and reviews before merging to the default
branch (Settings → Branches). This prevents accidental force-pushes.

## Dependabot
`.github/dependabot.yml` opens PRs for outdated dependencies and Actions.

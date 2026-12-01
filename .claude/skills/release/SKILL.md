---
name: release
description: Release workflows-python (a new vX.Y.Z tag callers pin) after a change to its workflows or action has merged. Use when the user asks to release, tag or ship workflows-python.
user-invocable: true
disable-model-invocation: true
---

# Release workflows-python (template-core L5, fleet F1)

Callers pin exact tags (`@vX.Y.Z`); Renovate bumps them, starting with template-core. The
workflows here call this repo's own `devcontainer-run` action by commit (self-pins), so a release
takes two passes, both through `make release` on the host (it pushes and opens a PR as you, so
each run needs the user's approval):

1. The feature PR is squash-merged and main's CI is green. Agree the version with the user (patch:
   fixes; minor: new inputs or jobs; major: a removed or renamed input, job or required check).
2. `make release VERSION=vX.Y.Z ARGS=--dry-run`: the checks (clean `main` at origin, CI green,
   newer than the last tag, something under `.github/workflows/` or `.github/actions/` changed:
   `.github/release-rules.json`). With self-pins it says it would open the self-pin PR.
3. `make release VERSION=vX.Y.Z`: opens the PR pointing every self-pin at the feature commit
   (`# vX.Y.Z`). Wait for its CI, then the user squash-merges it.
4. `make release VERSION=vX.Y.Z` again on the updated main: it tags the merge commit (annotated)
   and pushes the tag. Renovate then opens the pin PR in template-core (fleet F2).

Never move or delete a pushed tag; a mistake is a new patch release.

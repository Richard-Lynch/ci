# ci

Reusable GitHub Actions workflows for repos generated from
[template-python-app](https://github.com/Richard-Lynch/template-python-app). Callers pin the major tag (`@v1`).

| ID | Workflow | What |
| --- | --- | --- |
| W1 | `python.yml` | `make check` in the caller's devcontainer; optional interpreter matrix (`make test-on`); optional prod-image smoke test |
| W2 | `build.yml` | `make build` in the devcontainer; uploads artifact `dist` |
| W3 | `drift.yml` | `make drift` (copier check-update) in the devcontainer |

Every gate step runs inside the caller's committed `.devcontainer/devcontainer.json` via
`devcontainers/ci`, the same build path the editor uses (RULE-0077). `UV_LOCKED=1` makes any
stale `uv.lock` fail rather than be rewritten.

## Versioning

Move `v1` for compatible changes (every repo picks them up on its next run). Breaking change:
tag `v2` and bump the `workflows_ref` constant in template-python-app (rolls out as Renovate copier PRs).

## Visibility

Public: generic workflow config, no secrets. Callers' online zizmor audits (run with their own read-only
token) must be able to resolve `@v1` here.

## Pins

Third-party actions are SHA-pinned (version in a comment); `zizmor.yml` allows ref-pins only for
`Richard-Lynch/*`. Check: `zizmor --offline .github/workflows` and `actionlint`.

## Working here

`make` lists the targets. `make lint` is exactly what CI runs; `make repo-check` / `make repo-apply`
diff and apply the rulesets and settings in `.github/` (the same `tools/repo.py` every repo carries).

# workflows-python's own targets. Same entrypoint as every repo (D63): `make` lists them. Pure
# config, no devcontainer: the linters are pinned and fetched by uvx, here and in CI alike.
SHELL := /bin/bash
.SHELLFLAGS := -euo pipefail -c
MAKEFLAGS += --no-builtin-rules --no-print-directory
.DEFAULT_GOAL := help
.PHONY: help lint test release repo-check repo-apply

help: ## list targets (`make` alone)
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | sed -E 's/:.*## /\t/' | expand -t 14

lint: ## actionlint + zizmor over the workflows and actions (what CI runs)
	uvx --from actionlint-py==1.7.12.25 actionlint
	uvx zizmor==1.32.0 .github

test: ## the release tool's tests (stdlib unittest; what CI runs)
	python3 -m unittest discover --start-directory tools --top-level-directory . --pattern 'test_*.py'

release: ## host: release a green main (two passes with self-pins: their PR, then the tag): VERSION=vX.Y.Z [ARGS=--dry-run]
	$(if $(VERSION),,$(error VERSION is required, e.g. make release VERSION=v3.3.0))
	@python3 tools/release.py $(VERSION) $(ARGS)

repo-check: ## diff GitHub's rulesets and settings against .github/ (read-only)
	@python3 tools/repo.py check

repo-apply: ## make GitHub's rulesets and settings match .github/ (admin)
	@python3 tools/repo.py apply

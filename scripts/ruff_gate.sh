#!/usr/bin/env bash
cd "$(git rev-parse --show-toplevel)" || exit 1
uv run ruff check --fix --quiet --output-format concise 1>&2
status=$?
uv run ruff format --quiet
[ "$status" -ne 0 ] && exit 2
exit 0

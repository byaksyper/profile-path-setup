#!/usr/bin/env bash
# Check path-report markers for a missing directory.
set -eu

repo_root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

PATH="/usr/bin:/bin:${work}/absent"
export PATH
output=$("${repo_root}/bin/path-report")
printf '%s\n' "$output" | grep -q 'missing' || {
  printf 'missing marker not found\n' >&2
  exit 1
}
printf 'ok: missing entries are marked\n'

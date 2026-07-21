#!/usr/bin/env bash
# Exercise the profile fragments in a throwaway HOME.
set -eu

repo_root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

fail() {
  printf 'not ok: %s\n' "$1" >&2
  exit 1
}

pass() {
  printf 'ok: %s\n' "$1"
}

export HOME="${work}/home"
mkdir -p "$HOME/.local/bin" "$HOME/bin"

PATH="/usr/bin:/bin"
. "${repo_root}/profile.d/10-path.sh"
case "$PATH" in
  "${HOME}/.local/bin:"*) pass "local bin is first" ;;
  *) fail "local bin is not first: $PATH" ;;
esac
case "$PATH" in
  *"${HOME}/.cargo/bin"*) fail "missing directory was added" ;;
  *) pass "missing directories are skipped" ;;
esac

. "${repo_root}/profile.d/10-path.sh"
count=$(printf '%s' "$PATH" | tr ':' '\n' | grep -c "^${HOME}/.local/bin$" || true)
[ "$count" -eq 1 ] || fail "duplicate local bin entries: $count"
pass "repeated sourcing does not duplicate entries"

mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"
printf 'Host *\n  ServerAliveInterval 30\n' > "$HOME/.ssh/config"
. "${repo_root}/profile.d/20-ssh.sh"
[ "${SSH_CONFIG:-}" = "$HOME/.ssh/config" ] || fail "SSH_CONFIG was not exported"
pass "ssh config is exported when readable"

printf 'all checks passed\n'

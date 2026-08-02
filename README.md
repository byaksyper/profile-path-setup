# profile-path-setup

Small dotfiles layer for login shells that keeps PATH predictable and leaves
ssh client settings readable.

## Problem

Local tool directories (~/.local/bin, ~/bin, ~/.cargo/bin, ~/go/bin) are often
added to PATH unconditionally. That leaves dead entries in PATH after a tool is
removed, and ordering drifts between machines.

## Behaviour

- `.profile` loads every readable fragment in `~/.profile.d` in lexical order.
- `profile.d/10-path.sh` prepends only directories that exist and skips entries
  already present, so repeated sourcing does not grow PATH.
- `profile.d/20-ssh.sh` exports `SSH_CONFIG` when `~/.ssh/config` is readable and
  warns when `~/.ssh` is group or world writable.
- `bin/path-report` prints each PATH entry with an exists marker and flags
  duplicates.

## Usage

```sh
git clone https://github.com/byaksyper/profile-path-setup
cp .profile ~/.profile
mkdir -p ~/.profile.d
cp profile.d/*.sh ~/.profile.d/
exec "$SHELL" -l
```

Then inspect the result:

```sh
bin/path-report
```

## Edge cases

- Missing directories are ignored silently; nothing is created for you.
- A PATH entry that appears twice is reported but not rewritten.
- The ssh check only reads permissions and never changes them.

## Tests

```sh
tests/run.sh
```

## Limits

Fragments assume a POSIX shell and a writable `$HOME`. Nothing is downloaded
and no package manager is invoked.

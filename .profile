# shellcheck shell=bash
# Login shell entry point: source readable profile fragments.

profile_dir="${HOME}/.profile.d"

if [ -d "$profile_dir" ]; then
  for fragment in "$profile_dir"/*.sh; do
    [ -r "$fragment" ] || continue
    . "$fragment"
  done
fi

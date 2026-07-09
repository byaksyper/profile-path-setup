# shellcheck shell=bash
# Keep ssh client configuration discoverable from the login shell.

profile_ssh_permissions() {
  ssh_dir=$1
  [ -d "$ssh_dir" ] || return 0
  mode=$(ls -ld "$ssh_dir" | cut -c1-10)
  case "$mode" in
    ?????w????|???????w??)
      printf 'warning: %s is group or world writable\n' "$ssh_dir" >&2
      ;;
  esac
}

profile_ssh_setup() {
  ssh_dir="${HOME}/.ssh"
  profile_ssh_permissions "$ssh_dir"
  if [ -r "${ssh_dir}/config" ]; then
    SSH_CONFIG="${ssh_dir}/config"
    export SSH_CONFIG
  fi
}

profile_ssh_setup

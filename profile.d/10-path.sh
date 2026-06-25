# shellcheck shell=bash
# Add existing local bin directories to PATH without duplicates.

profile_path_prepend() {
  target=$1
  [ -n "$target" ] || return 0
  [ -d "$target" ] || return 0
  case ":${PATH}:" in
    *":${target}:"*) return 0 ;;
  esac
  PATH="${target}:${PATH}"
}

profile_path_setup() {
  profile_path_prepend "${HOME}/.local/bin"
  profile_path_prepend "${HOME}/bin"
  profile_path_prepend "${HOME}/.cargo/bin"
  profile_path_prepend "${HOME}/go/bin"
  export PATH
}

profile_path_setup

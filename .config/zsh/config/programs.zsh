PROGRAM_CONFIG_DIR="$ZDOTDIR/config/programs"

source_program_configs() {
  local dir file platform="${OSTYPE%%-*}"

  [[ "$platform" == darwin ]] && platform=macos

  for dir in "$PROGRAM_CONFIG_DIR/common" "$PROGRAM_CONFIG_DIR/$platform"; do
    [[ -d "$dir" ]] || continue

    for file in "$dir"/*.zsh(N) "$dir"/*.sh(N); do
      source "$file"
    done
  done
}

source_program_configs

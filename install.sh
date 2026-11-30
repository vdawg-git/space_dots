#!/usr/bin/env bash
set -euo pipefail

if (( $# > 1 )); then
    printf 'Usage: bash install.sh [hyprland-config-directory]\n' >&2
    exit 2
fi

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
config_dir=${1:-${XDG_CONFIG_HOME:-"$HOME/.config"}/hypr}
destination="$config_dir/golden-era.lua"

mkdir -p -- "$config_dir"
staged_theme=$(mktemp -- "$config_dir/.golden-era.XXXXXX")
trap 'rm -f -- "$staged_theme"' EXIT
install -m 0644 -- "$repo_dir/hypr/golden-era.lua" "$staged_theme"

if ! link_error=$(ln -T -- "$staged_theme" "$destination" 2>&1); then
    if [[ -f "$destination" && ! -L "$destination" ]] && cmp -s -- "$staged_theme" "$destination"; then
        printf 'Golden Era is already installed at %s\n' "$destination"
    else
        printf 'Could not install Golden Era at %s\n%s\n' "$destination" "$link_error" >&2
        exit 1
    fi
else
    printf 'Installed Golden Era at %s\n' "$destination"
fi

printf 'Add require("golden-era") to the end of your Hyprland Lua config to enable the theme.\n'

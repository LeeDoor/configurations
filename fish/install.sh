#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/fish"
mkdir -p "$config_dir"
ln -sfn "$script_dir/config.fish" "$config_dir/config.fish"
printf 'Linked fish config to %s\n' "$config_dir/config.fish"

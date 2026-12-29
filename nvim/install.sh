#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
config_dir="${XDG_CONFIG_HOME:-$HOME/.config}"
mkdir -p "$config_dir"
ln -sfnT "$script_dir" "$config_dir/nvim"
printf 'Linked Neovim config to %s\n' "$config_dir/nvim"

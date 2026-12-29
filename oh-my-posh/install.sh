#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
config_dir="${XDG_CONFIG_HOME:-$HOME/.config}"
mkdir -p "$config_dir"
ln -sfn "$script_dir/ohmyposh_prompt_config.json" "$config_dir/ohmyposh_prompt_config.json"
printf 'Linked Oh My Posh config to %s\n' "$config_dir/ohmyposh_prompt_config.json"

#!/usr/bin/env bash
# Rofi application launcher.
# Default mode is `drun` (reads .desktop files).
# Pass a mode as the first argument to override, e.g.:
#     ./rofi-launcher.sh run      # commands from $PATH
#     ./rofi-launcher.sh window   # switch to an open window
#     ./rofi-launcher.sh combi    # drun + run + window combined

set -euo pipefail

mode="${1:-drun}"

# Optional custom theme override via env var, e.g. ROFI_THEME="$HOME/.config/rofi/config.rasi"
rofi_args=(
    -show "$mode"
    -show-icons
    -p "Search"
)

if [[ -n "${ROFI_THEME:-}" && -f "$ROFI_THEME" ]]; then
    rofi_args+=(-theme "$ROFI_THEME")
else
    rofi_args+=(-theme-str '
        window      { width: 40em; }
        listview    { lines: 10; }
        element-icon{ size: 1.5em; }
    ')
fi

exec rofi "${rofi_args[@]}"

#!/usr/bin/env bash
cd "$HOME/Pictures/wallpapers" || exit 1

choice=$(
    for f in *.{jpg,jpeg,png,webp}; do
        [ -f "$f" ] && printf '%s\0icon\x1f%s\n' "$f" "$PWD/$f"
    done | rofi -dmenu -i -show-icons -p "Wallpaper" -theme-str '
        window       { width: 60%; }
        listview     { columns: 4; lines: 3; }
        element      { orientation: vertical; }
        element-icon { size: 10em; }
        element-text { horizontal-align: 0.5; }
    '
)

[ -z "$choice" ] && exit

awww img "$PWD/$choice" --transition-type random --transition-duration 1.5 --transition-fps 60
ln -sf "$PWD/$choice" "$HOME/.cache/current_wallpaper"
wallust run "$PWD/$choice"
pkill -SIGUSR2 waybar

# Reload every running kitty so it picks up the regenerated colors.conf
if command -v kitty >/dev/null && kitty @ ls >/dev/null 2>&1; then
    kitty @ reload-config
fi

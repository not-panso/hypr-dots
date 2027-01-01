-- Set programs that you use
local M = {}

M.terminal = [[
    for term in xdg-terminal-exec kitty alacritty foot wezterm gnome-terminal xterm; do
        if command -v "$term" >/dev/null; then
            exec "$term"
        fi
    done
]]
M.fileManager = "thunar"
M.browser     = "gtk-launch $(xdg-settings get default-web-browser)"
M.menu        = "hyprlauncher"

return M
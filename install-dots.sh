#!/bin/bash
rm -rf ~/.config/hypr
rm -rf ~/.config/wallust
rm -rf ~/.config/kitty

cp -r ~/projects/hypr-dots/hypr ~/.config/
cp -r ~/projects/hypr-dots/wallust ~/.config/
cp -r ~/projects/hypr-dots/kitty ~/.config/

hyprctl reload >/dev/null

echo "Installed successfully"
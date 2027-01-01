#!/bin/bash
rm -rf ~/.config/hypr
rm -rf ~/.config/wallust
rm -rf ~/.config/kitty
rm -rf ~/.config/waybar

cp -r ./hypr ~/.config/
cp -r ./wallust ~/.config/
cp -r ./kitty ~/.config/
cp -r ./waybar ~/.config

hyprctl reload >/dev/null
echo "Installed successfully"

#!/bin/bash
rm -rf ~/.config/hypr
rm -rf ~/.config/wallust
rm -rf ~/.config/kitty

cp -r ./hypr ~/.config/
cp -r ./wallust ~/.config/
cp -r ./kitty ~/.config/

hyprctl reload >/dev/null
echo "Installed successfully"

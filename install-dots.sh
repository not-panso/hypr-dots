#!/bin/bash
cp -r ~/projects/hypr-dots/hypr ~/.config/
cp -r ~/projects/hypr-dots/wallust ~/.config/
cp -r ~/projects/hypr-dots/kitty ~/.config/

hyprctl reload
clear
echo "Installed successfully"
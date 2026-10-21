#!/usr/bin/env bash

# WALLPAPER_DIR="$HOME/Pictures/Wallpapers/.730-Amazing-Ultra-HD-4K-Wallpapers/Wallpapers/"
WALLPAPER_DIR="$HOME/Pictures/wg/stylish"
CURRENT_WALL=$(hyprctl hyprpaper listloaded | grep "$WALLPAPER_DIR" | awk '{print $2}' | head -n 1)

# Get a random wallpaper that is not the current one
WALLPAPER=$(find "$WALLPAPER_DIR" -type f ! -name "$(basename "$CURRENT_WALL")" | shuf -n 1)

# Apply the selected wallpaper
hyprctl hyprpaper unload all
hyprctl hyprpaper preload "$WALLPAPER"
hyprctl hyprpaper wallpaper "eDP-1,$WALLPAPER"  # Change eDP-1 to your actual display if different

/usr/bin/python3 ~/.config/scripts/wall2theme.py "$WALLPAPER" --no-wallpaper


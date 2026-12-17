1920-x-1080-HD-Wallpapers

#!/usr/bin/env bash

# WALLPAPER_DIR="$HOME/Pictures/1920-x-1080-HD-Wallpapers"
WALLPAPER_DIR="$HOME/Pictures/4c"
CURRENT_WALL=$(hyprctl hyprpaper listloaded | grep "$WALLPAPER_DIR" | awk '{print $2}' | head -n 1)

# Get a random wallpaper that is not the current one
WALLPAPER=$(find "$WALLPAPER_DIR" -type f ! -name "$(basename "$CURRENT_WALL")" | shuf -n 1)
WA=$(find "$WALLPAPER_DIR" -type f ! -name "$(basename "$CURRENT_WALL")" | shuf -n 1)


# Apply the selected wallpaper
hyprctl hyprpaper unload all
hyprctl hyprpaper preload "$WALLPAPER"
hyprctl hyprpaper wallpaper "eDP-1,$WALLPAPER"  # Change eDP-1 to your actual display if different
hyprctl hyprpaper wallpaper "HDMI-A-1,$WA"  # Change eDP-1 to your actual display if different


/usr/bin/python3 ~/.config/scripts/wall2theme.py "$WALLPAPER" --no-wallpaper


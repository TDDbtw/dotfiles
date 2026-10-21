#!/bin/bash
WALLPAPER_DIR="$HOME/Downloads/LocalSend/ju"

# Pick random image
IMAGE=$(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" -o -iname "*.mp4" \) | shuf -n 1)

# Reload (works even if not preloaded)
hyprctl hyprpaper reload ",$IMAGE"

hyprctl hyprpaper unload all
hyprctl hyprpaper preload "$IMAGE"
hyprctl hyprpaper wallpaper "eDP-1,$IMAGE"  # Change eDP-1 to your actual display if different

# Optional: notify
notify-send "Wallpaper changed" "$(basename "$IMAGE")"

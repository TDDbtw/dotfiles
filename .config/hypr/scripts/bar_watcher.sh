#!/bin/bash

MAIN_CONFIG="$HOME/.config/waybar/config"
MINIMAL_CONFIG="$HOME/.config/waybar/minimal_config"

LAST_STATE=""

while true; do
  ACTIVE_WS=$(hyprctl activeworkspace -j | jq '.id')
  CLIENTS=$(hyprctl clients -j |
    jq "[.[] | select(.workspace.id == $ACTIVE_WS and .hidden == false and .mapped == true)] | length")

  if [ "$CLIENTS" -eq 0 ] && [ "$LAST_STATE" != "empty" ]; then
    pkill -f waybar
    waybar -c "$MAIN_CONFIG" &
    LAST_STATE="empty"
  elif [ "$CLIENTS" -gt 0 ] && [ "$LAST_STATE" != "occupied" ]; then
    pkill -f waybar
    waybar -c "$MINIMAL_CONFIG" -s ~/.config/waybar/minimal_style.css &
    LAST_STATE="occupied"
  fi

done


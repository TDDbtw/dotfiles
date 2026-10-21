#!/bin/bash
CURRENT=$(hyprctl getoption input:kb_variant | sed -n '1s/str: //p')
if [[ "$CURRENT" == "dvp" ]] || [[ "$CURRENT" == "dvp," ]]; then
    hyprctl keyword input:kb_variant ""
    setxkbmap us
else
    hyprctl keyword input:kb_variant "dvp"
    setxkbmap us -variant dvp
fi

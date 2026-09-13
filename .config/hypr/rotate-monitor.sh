#!/bin/bash
# Get the active monitor
MONITOR=$(hyprctl monitors -j | jq -r '.[] | select(.focused == true) | .name')
TRANSFORM=$(hyprctl monitors -j | jq -r '.[] | select(.focused == true) | .transform')

# Cycle through transforms: 0 → 1 → 2 → 3 → 0
NEXT=$(( (TRANSFORM + 1) % 4 ))

hyprctl eval "hl.monitor({ output = '$MONITOR', transform = $NEXT })"

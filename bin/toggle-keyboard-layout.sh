#!/usr/bin/env bash

# Use Hyprland's current main keyboard rather than a machine-specific name.
keyboard=$(hyprctl devices -j | python3 -c 'import json, sys; print(next((k["name"] for k in json.load(sys.stdin)["keyboards"] if k.get("main")), ""))')

if [ -z "$keyboard" ]; then
    echo "No main Hyprland keyboard found" >&2
    exit 1
fi

hyprctl switchxkblayout "$keyboard" next

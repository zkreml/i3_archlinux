#!/usr/bin/env bash
# PC (dva monitory) vs. ostatní stroje (notebook)
if xrandr | grep -q '^DisplayPort-3 connected'; then
  xrandr --output DisplayPort-3 --primary --mode 2560x1440 --rate 165 --pos 0x0 --output HDMI-A-2 --mode 1920x1080 --rate 60 --pos 2560x180
else
  xrandr --auto
fi
# zajistit primary (kvůli tray)
xrandr | grep -q ' connected primary' || xrandr --output "$(xrandr | awk '/ connected/{print $1; exit}')" --primary

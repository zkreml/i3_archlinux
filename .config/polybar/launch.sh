#!/usr/bin/env bash
killall -q polybar
while pgrep -u $UID -x polybar >/dev/null; do sleep 0.3; done
sleep 1
export MONITOR=$(xrandr --query | awk '/ primary/{print $1; exit}')
export TEMP_HWMON=$(grep -lxE 'coretemp|k10temp' /sys/class/hwmon/hwmon*/name | head -1 | sed 's/name$/temp1_input/')
CFG=~/.config/polybar/config.ini
if ls /sys/class/power_supply/BAT* >/dev/null 2>&1; then
  sed 's/ date / battery date /' "$CFG" > /tmp/polybar-laptop.ini
  CFG=/tmp/polybar-laptop.ini
fi
LC_TIME=cs_CZ.UTF-8 polybar -c "$CFG" main >/tmp/polybar.log 2>&1 & disown

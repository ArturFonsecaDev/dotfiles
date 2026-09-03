#!/usr/bin/env bash
set -euo pipefail

CONFIG="$HOME/.config/polybar/config.ini"

killall -q polybar || true

while pgrep -x polybar >/dev/null; do
  sleep 0.2
done

primary=""

if command -v xrandr >/dev/null 2>&1; then
  mapfile -t monitors < <(xrandr --query | awk '/ connected/{print $1}')
  primary="$(xrandr --query | awk '/ connected primary/{print $1; exit}')"
else
  monitors=()
fi

if [ "${#monitors[@]}" -eq 0 ]; then
  polybar --reload -c "$CONFIG" main &
else
  if [ -z "$primary" ]; then
    primary="${monitors[0]}"
  fi

  for monitor in "${monitors[@]}"; do
    if [ "$monitor" = "$primary" ]; then
      MONITOR="$monitor" polybar --reload -c "$CONFIG" main &
    else
      MONITOR="$monitor" polybar --reload -c "$CONFIG" secondary &
    fi
  done
fi

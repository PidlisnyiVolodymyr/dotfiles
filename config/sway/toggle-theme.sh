#!/usr/bin/env bash
set -euo pipefail

STATE_FILE="$HOME/.config/themes/current"
CURRENT=$(cat "$STATE_FILE" 2>/dev/null || echo "light")

if [ "$CURRENT" = "light" ]; then
  NEXT="dark"
  FOOT_SIG="USR1"
else
  NEXT="light"
  FOOT_SIG="USR2"
fi

echo "$NEXT" > "$STATE_FILE"

ln -sf "$HOME/.config/themes/$NEXT/sway.conf" "$HOME/.config/sway/theme.conf"
ln -sf "$HOME/.config/themes/$NEXT/waybar.css" "$HOME/.config/waybar/theme.css"
ln -sf "$HOME/.config/themes/$NEXT/fuzzel.ini" "$HOME/.config/fuzzel/fuzzel.ini"
ln -sf "$HOME/.config/themes/$NEXT/mako.conf" "$HOME/.config/mako/config"

# Update default theme for newly opened foot windows & live-switch running ones
sed -i "s/^initial-color-theme=.*/initial-color-theme=$NEXT/" "$HOME/.config/foot/foot.ini"
pkill -"$FOOT_SIG" foot 2>/dev/null || true

# Reload Mako & Sway (which also reloads Waybar cleanly)
makoctl reload 2>/dev/null || true
SOCK=$(ls /run/user/$(id -u)/sway-ipc.*.sock 2>/dev/null | head -n1 || true)
if [ -n "$SOCK" ]; then
  swaymsg -s "$SOCK" reload >/dev/null 2>&1 || true
fi

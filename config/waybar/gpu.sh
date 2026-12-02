#!/usr/bin/env bash
for f in /sys/class/drm/card*/device/gpu_busy_percent; do
  if [ -r "$f" ]; then
    val=$(cat "$f" 2>/dev/null || true)
    if [ -n "$val" ]; then
      printf "󰢮 %s%%\n" "$val"
      exit 0
    fi
  fi
done
printf "󰢮 --\n"

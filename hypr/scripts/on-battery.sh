#!/usr/bin/env bash
# Exit 0 if running on battery (no mains adapter online).
for s in /sys/class/power_supply/*; do
  [ "$(cat "$s/type" 2>/dev/null)" = Mains ] && [ "$(cat "$s/online" 2>/dev/null)" = 1 ] && exit 1
done
exit 0

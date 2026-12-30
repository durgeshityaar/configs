#!/usr/bin/env bash
# Prints "BAT 79%", with "AC" behind it while plugged in. Nothing without a battery.
power="${1:-/sys/class/power_supply}"
for b in "$power"/BAT*; do
  [ -r "$b/capacity" ] || exit 0
  out="BAT $(<"$b/capacity")%"
  break
done
grep -qsx 1 "$power"/A*/online && out+=" AC"
echo "$out"

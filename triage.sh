#!/usr/bin/env bash
iface=$(ls -d /sys/class/net/*/wireless | cut -d/ -f5)
state=$(cat /sys/class/net/$iface/operstate)
if [ "$state" = "up" ]; then
  echo "Link OK ($iface)"
else
  echo "Link DOWN ($iface)"
fi

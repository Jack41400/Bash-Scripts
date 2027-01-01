#!/usr/bin/env bash
# Step 1 - Interface connection
# iface is layer 2 network interfaces. specifically wireless loopback 1 (wlo1)
# state grabs the status of the interface
iface=$(ls -d /sys/class/net/*/wireless | cut -d/ -f5)
state=$(cat /sys/class/net/$iface/operstate)
# Checks for successful interface staus and returns results
if [ "$state" = "up" ]; then
  echo "Link OK ($iface)"
else
  echo "Link DOWN ($iface)"
  exit 1
fi
# Step 2 - Network Connection
# addr is layer 3 or IP address connection. This grabs the IPv4 Address for current device
addr=$(ip -4 -br addr show $iface | awk '{print $3}')
# Checks for an existing variable.
if [ -n "$addr" ]; then
  echo "IP OK ($addr)"
else
  echo "IP MISSING"
  exit 1
fi
# Step 3 - Router Connection
# gw checks router IPv4 address.
gw=$(ip route show default | awk '{print $3}')
# Checks if gw variable exists
if [ -n "$gw" ]; then
  # Pings gateway to check if its responding
  if ping -c 3 -W 2 "$gw" >/dev/null; then
    echo "Gateway Reachable"
  else
    echo "Gateway NOT Reachable"
  fi
else
  echo "Gateway MISSING"
  exit 1
fi
# Step 4 - Internet by IP
if ping -c 3 -W 2 "1.1.1.1" >/dev/null; then
  echo "Internet Reachable"
else
  echo "Internet NOT Reachable"
  exit 1
fi
# Step 5 - DNS Checks
DNSCon=$(getent hosts archlinux.org | awk '{print $2}')
if [ -n "$DNSCon" ]; then
  echo "DNS OK, Found $DNSCon"
else
  echo "DNS FAILED"
  exit 1
fi

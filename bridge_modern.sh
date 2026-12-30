#!/bin/bash
set -e

# ===== CONFIG =====
BRIDGE="br0"
IFACE1="enp6s0f0"
IFACE2="enp7s0f3"
# ==================

echo "[*] Deleting existing bridge (if any)"
ip link set "$BRIDGE" down 2>/dev/null || true
ip link del "$BRIDGE" 2>/dev/null || true

echo "[*] Flushing IPs"
ip addr flush dev "$IFACE1"
ip addr flush dev "$IFACE2"

echo "[*] Bringing interfaces down"
ip link set "$IFACE1" down
ip link set "$IFACE2" down

echo "[*] Creating bridge $BRIDGE"
ip link add name "$BRIDGE" type bridge
ip link set "$BRIDGE" type bridge stp_state 0 ageing_time 0

echo "[*] Adding interfaces to bridge"
ip link set "$IFACE1" master "$BRIDGE"
ip link set "$IFACE2" master "$BRIDGE"

echo "[*] Bringing interfaces up"
ip link set "$IFACE1" up
ip link set "$IFACE2" up
ip link set "$BRIDGE" up

echo "[*] Enabling promiscuous mode (optional)"
ip link set "$IFACE1" promisc on
ip link set "$IFACE2" promisc on
ip link set "$BRIDGE" promisc on

echo "[*] Done"


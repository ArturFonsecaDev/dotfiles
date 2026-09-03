#!/usr/bin/env bash
set -euo pipefail

if command -v nmcli >/dev/null 2>&1; then
  wifi="$(nmcli -t -f active,ssid dev wifi 2>/dev/null | awk -F: '$1 == "yes" {print $2; exit}' || true)"
  if [ -n "$wifi" ]; then
    printf 'WiFi %s\n' "$wifi"
    exit 0
  fi
fi

if command -v ip >/dev/null 2>&1; then
  iface="$(ip route get 1.1.1.1 2>/dev/null | awk '{for (i = 1; i <= NF; i++) if ($i == "dev") {print $(i + 1); exit}}' || true)"
  if [ -n "${iface:-}" ]; then
    printf 'LAN %s\n' "$iface"
    exit 0
  fi
fi

printf 'NET offline\n'

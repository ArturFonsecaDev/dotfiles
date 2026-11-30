#!/usr/bin/env bash
set -euo pipefail

if command -v nmcli >/dev/null 2>&1; then
  # Sem escaping do nmcli; preservar os dois-pontos que fazem parte do SSID.
  wifi="$(nmcli --escape no -t -f active,ssid dev wifi 2>/dev/null | awk '/^yes:/ {print substr($0, 5); exit}' || true)"
  if [ -n "$wifi" ]; then
    if [ "${#wifi}" -gt 18 ]; then
      wifi="${wifi:0:17}…"
    fi
    # Impedir que nomes de rede sejam interpretados como tags da Polybar.
    wifi="${wifi//%\{/％\{}"
    printf '  %s\n' "$wifi"
    exit 0
  fi
fi

if command -v ip >/dev/null 2>&1; then
  iface="$(ip route get 1.1.1.1 2>/dev/null | awk '{for (i = 1; i <= NF; i++) if ($i == "dev") {print $(i + 1); exit}}' || true)"
  if [ -n "${iface:-}" ]; then
    printf '  Cabo\n'
    exit 0
  fi
fi

printf 'Sem rede\n'

#!/usr/bin/env bash
# stirling-pdf-bin (AUR): the package behind the "Stirling PDF" launcher
# (files/local/bin/stirling-pdf-app). The packaged systemd unit stays disabled;
# the wrapper starts/stops the server itself.
set -uo pipefail

if command -v stirling-pdf >/dev/null 2>&1; then
  echo "stirling-pdf OK: installed"
  exit 0
fi

if ! command -v omarchy >/dev/null 2>&1; then
  echo "stirling-pdf not installed and omarchy is absent - install it manually (AUR): stirling-pdf-bin"
  exit 0
fi

if sudo -n true 2>/dev/null || [ -t 0 ]; then
  echo "stirling-pdf not installed - installing via omarchy (needs sudo)"
  omarchy pkg aur add stirling-pdf-bin || { echo "FAILED. Retry with: omarchy pkg aur add stirling-pdf-bin"; exit 1; }
else
  echo "stirling-pdf not installed, and this session cannot prompt for sudo. Install with:"
  echo "  omarchy pkg aur add stirling-pdf-bin"
fi

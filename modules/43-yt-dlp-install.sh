#!/usr/bin/env bash
# yt-dlp: video/audio downloader for YouTube and hundreds of other sites.
#
# `omarchy pkg add` is the canonical path - it wraps `pacman -S --needed` in
# Omarchy's own idempotent pkg-add helper. Both machines use it the same way,
# no hardware or host gating needed.
set -uo pipefail

if command -v yt-dlp >/dev/null 2>&1; then
  echo "yt-dlp OK: installed"
  exit 0
fi

if ! command -v omarchy >/dev/null 2>&1; then
  echo "yt-dlp not installed and omarchy is absent - install it manually:"
  echo "  sudo pacman -S --needed yt-dlp"
  exit 0
fi

# Installing needs root. Only attempt it when privileges are actually
# obtainable: passwordless sudo, or a terminal that can answer the prompt.
# Otherwise (cron, a CI run, an agent session) print the command instead of
# hanging on a prompt nobody can see.
if sudo -n true 2>/dev/null || [ -t 0 ]; then
  echo "yt-dlp not installed - installing via omarchy (needs sudo)"
  if omarchy pkg add yt-dlp; then
    if command -v yt-dlp >/dev/null 2>&1; then
      echo "yt-dlp installed"
    else
      echo "omarchy reported success but yt-dlp is still missing"
      exit 1
    fi
  else
    echo "FAILED to install yt-dlp. Retry with:"
    echo "  omarchy pkg add yt-dlp"
    exit 1
  fi
else
  echo "yt-dlp not installed, and this session cannot prompt for sudo. Install with:"
  echo "  omarchy pkg add yt-dlp"
fi

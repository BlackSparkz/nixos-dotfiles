#!/usr/bin/env bash

BROWSERS=(
  helium
  brave-origin
  brave
  librewolf
  zen
  zen-beta
  firefox
  floorp
  waterfox
  chromium
  google-chrome-stable
  vivaldi
  microsoft-edge
  opera
  qutebrowser
  epiphany
  falkon
)

for browser in "${BROWSERS[@]}"; do
  if command -v "$browser" &>/dev/null; then
    "$browser" "$@" &
    exit 0
  fi
done

pw-play /run/current-system/sw/share/sounds/freedesktop/stereo/dialog-error.oga &
notify-send "No Browser Found" "Please install a browser"
exit 1

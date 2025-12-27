#!/usr/bin/env sh
set -e

CONF_FILE="$HOME/.config/wireplumber/wireplumber.conf.d/51-oneplus-buds-pro.conf"

if [ -f "$CONF_FILE" ]; then
  rm "$CONF_FILE"
  echo "Removed OnePlus Buds Pro WirePlumber configuration."
else
  echo "Configuration not found. Nothing to remove."
fi

systemctl --user restart wireplumber pipewire pipewire-pulse

echo "Audio services restarted."
echo "Reconnect your earbuds to restore default behavior."

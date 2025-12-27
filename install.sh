#!/usr/bin/env sh
set -e

REQUIRED_PKGS="pipewire wireplumber bluez bluez-utils"
MISSING=""

for pkg in $REQUIRED_PKGS; do
  if ! pacman -Q "$pkg" >/dev/null 2>&1; then
    MISSING="$MISSING $pkg"
  fi
done

if [ -n "$MISSING" ]; then
  echo "ERROR: Required packages are not installed:"
  for pkg in $MISSING; do
    echo "  - $pkg"
  done
  echo
  echo "Install them first using:"
  echo "  sudo pacman -S$MISSING"
  exit 1
fi

CONF_DIR="$HOME/.config/wireplumber/wireplumber.conf.d"
CONF_FILE="$CONF_DIR/51-oneplus-buds-pro.conf"

mkdir -p "$CONF_DIR"

cat > "$CONF_FILE" << 'EOF'
monitor.bluez.properties = {
  bluez5.enable-aac = false
  bluez5.enable-msbc = false
  bluez5.enable-hw-volume = false
  bluez5.enable-le-audio = false
  bluez5.enable-sbc-xq = true
}
EOF

systemctl --user restart wireplumber pipewire pipewire-pulse

echo "OnePlus Buds Pro configuration installed successfully."
echo "Reconnect or re-pair your earbuds to apply changes."

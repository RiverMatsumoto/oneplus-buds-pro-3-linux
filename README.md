
# OnePlus Buds Pro (3) – Arch Linux Audio Fix (PipeWire / WirePlumber)

OnePlus Buds Pro 3 on Linux sometimes connects but doesn't output sound

This is a WirePlumber Bluetooth audio configuration that fixes audio output and enables SBC-XQ (higher quality) for OnePlus Buds Pro 3 on Linux.

Tested on:
- Arch Linux
- PipeWire
- WirePlumber
- BlueZ

## What This Fix Does

- Forces **A2DP**
- Disables broken codecs:
  - AAC
  - LE Audio (LC3)
  - mSBC
- Enables **SBC-XQ** (highest stable quality on Linux)

---

## Installation

Ensure these are installed and running:

```sh
pacman -S pipewire wireplumber bluez bluez-utils
systemctl --user enable --now pipewire pipewire-pulse wireplumber
sudo systemctl enable --now bluetooth
```

then run the install script:
```sh
./install.sh
```

## Uninstallation
 
If you need to uninstall run the uninstall script
```sh
./uninstall.sh
```

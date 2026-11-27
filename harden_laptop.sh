#!/bin/bash
# RUČNĚ na notebooku po auto_install_i3.sh: zámek při vytažení YubiKey, víko = poweroff, USBGuard.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

sudo install -m 644 hardening/99-yubikey-lock.rules /etc/udev/rules.d/99-yubikey-lock.rules
sudo udevadm control --reload
sudo install -Dm 644 hardening/lid.conf /etc/systemd/logind.conf.d/lid.conf

echo "USBGuard: zapoj YubiKey a vše potřebné (BT adaptér apod.), pak Enter."
read -r
# politika z aktuálně zapojených zařízení; bez via-port, bez kamery a čtečky otisků
usbguard generate-policy | sed -E 's/ via-port "[^"]*"//' | grep -viE 'camera|webcam|fingerprint' | sudo tee /etc/usbguard/rules.conf >/dev/null
sudo systemctl enable --now usbguard.service
echo "Hotovo. Víko se projeví po rebootu."

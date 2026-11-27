#!/bin/bash
# RUČNĚ: odemykání LUKS dvěma YubiKey (FIDO2). Předpoklad: systemd-boot + UKI, root v LUKS.
# Použití: ./luks_fido2.sh /dev/<LUKS partice>
set -euo pipefail
LUKS_DEV="${1:?použití: $0 /dev/<LUKS partice>}"

sudo cp -n /etc/mkinitcpio.conf /etc/mkinitcpio.conf.bak
sudo sed -i 's/^HOOKS=.*/HOOKS=(base systemd autodetect microcode modconf kms keyboard sd-vconsole block sd-encrypt filesystems fsck)/' /etc/mkinitcpio.conf

grep -q 'rd.luks.name=' /etc/kernel/cmdline || {
  echo "V /etc/kernel/cmdline chybí rd.luks.name=$(sudo cryptsetup luksUUID "$LUKS_DEV")=root root=/dev/mapper/root ..."
  echo "Doplň ručně a spusť znovu."; exit 1; }

echo "Zapoj HLAVNÍ YubiKey, Enter"; read -r
sudo systemd-cryptenroll --fido2-device=auto "$LUKS_DEV"
echo "Zapoj ZÁLOŽNÍ YubiKey (hlavní vytáhni), Enter"; read -r
sudo systemd-cryptenroll --fido2-device=auto "$LUKS_DEV"

sudo mkinitcpio -P
echo "Hotovo. Heslo ve slotu 0 ponech jako zálohu."

#!/bin/bash

##################################################################################################################
# Written to be used on 64 bits computers
# Author    :   Archos
# Website   :   https://arch-linux.cz
##################################################################################################################
# Získání cesty ke skriptu, předpokládáme, že je spuštěn z hlavního adresáře repozitáře
cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1

# Kopírování konfiguračních souborů do příslušných adresářů v domovském adresáři
echo "Přesouvám konfigurační soubory..."
cp -r .config/dunst $HOME/.config/
cp -r .config/gtk-3.0 $HOME/.config/
cp -r .config/i3 $HOME/.config/
cp -r .config/polybar $HOME/.config/
# notebook (je baterie) -> lišta s baterií a Bluetooth
if ls /sys/class/power_supply/BAT* >/dev/null 2>&1; then
  cp .config/i3/i3blocks-laptop.conf "$HOME/.config/i3/i3blocks.conf"
fi
cp -r .config/nano $HOME/.config/
cp -r .config/rofi $HOME/.config/
mkdir -p $HOME/.config/xfce4
cp -r .config/xfce4/. $HOME/.config/xfce4/
[ -d .config/nvim ] && cp -r .config/nvim $HOME/.config/
cp -r .config/wezterm $HOME/.config/

mkdir -p $HOME/.config/conky
cp Conky/*.conf Conky/*.sh $HOME/.config/conky/
echo "Konfigurační soubory byly úspěšně přesunuty."


#!/bin/bash

##################################################################################################################
# Written to be used on 64 bits computers
# Author    :   Archos
# Website   :   https://arch-linux.cz
##################################################################################################################
# Získání cesty ke skriptu, předpokládáme, že je spuštěn z hlavního adresáře repozitáře
cd $HOME/Archlinux_I3  # Přesun do adresáře s repozitářem, kde předpokládáme umístění konfiguračních souborů

# Kopírování konfiguračních souborů do příslušných adresářů v domovském adresáři
echo "Přesouvám konfigurační soubory..."
cp -r .config/dunst $HOME/.config/
cp -r .config/gtk-3.0 $HOME/.config/
cp -r .config/i3 $HOME/.config/
cp -r .config/nano $HOME/.config/
cp -r .config/rofi $HOME/.config/
mkdir -p $HOME/.config/xfce4
cp -r .config/xfce4/. $HOME/.config/xfce4/
[ -d .config/nvim ] && cp -r .config/nvim $HOME/.config/
cp -r .config/wezterm $HOME/.config/

mkdir -p $HOME/.config/conky
cp Conky/*.conf Conky/*.sh $HOME/.config/conky/
echo "Konfigurační soubory byly úspěšně přesunuty."


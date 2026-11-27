#!/bin/bash
#Tento skript automatizuje proces instalace potřebných balíčků, nastavení AUR helperu, přesunu konfiguračních souborů do příslušných adresářů a další potřebné kroky.
##################################################################################################################
# Written to be used on 64 bits computers
# Author 	: 	Archos
# Website 	: 	https://arch-linux.cz
##################################################################################################################
##################################################################################################################
#
# PEČLIVĚ SKRIPT ZKONTROLUJTE. SPUŠTĚNÍ JE NA VAŠE VLASTNÍ RIZIKO.
#
##################################################################################################################

# Nestavět debug balíčky (konflikt build-id mezi electron aplikacemi, např. tutanota/ente)
sudo sed -i 's/ debug / !debug /' /etc/makepkg.conf

package_name="autotiling picom ttf-firacode-nerd ttf-jetbrains-mono-nerd ttf-hack-nerd"

# Kontrola, zda je git nainstalován
if ! command -v git &>/dev/null; then
  echo "Instaluji git..."
  sudo pacman -S git --needed --noconfirm
fi

# Kontrola, zda je nainstalován pomocník pro AUR (např. yay)
if ! command -v yay &>/dev/null; then
  echo "Instaluji Yay (AUR helper)..."
  for i in 1 2 3 4 5; do git clone https://aur.archlinux.org/yay.git && break; echo "Pokus $i selhal, zkouším znovu..."; sleep 5; done
  [ -d yay ] || { echo "Nelze stáhnout yay z AUR"; exit 1; }
  cd yay
  makepkg -si --noconfirm
  cd ..
  rm -rf yay
fi

# Instalace balíčku z AUR pomocí Yay
echo "Instaluji $package_name z AUR..."
yay -S $package_name --noconfirm

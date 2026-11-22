#!/bin/bash
cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1

echo "Instaluji balíčky z packages-repository.txt..."
mapfile -t repo_pkgs < <(tr -d " " < packages-repository.txt | grep .)
sudo pacman -S --needed --noconfirm "${repo_pkgs[@]}"

echo "Instaluji AUR balíčky..."
mapfile -t aur_pkgs < <(tr -d " " < packages-aur.txt | grep .)
yay -S --needed --noconfirm "${aur_pkgs[@]}"

echo "Instaluji flatpaky..."
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
xargs -a flatpaks.txt flatpak install -y flathub

echo "Hotovo."

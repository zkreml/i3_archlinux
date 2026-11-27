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

echo "Služby a klávesnice..."
sudo systemctl enable --now pcscd.socket
sudo localectl set-x11-keymap cz
if ls /sys/class/power_supply/BAT* > /dev/null 2>&1; then
  echo "Notebook rozpoznán, zapínám tlp."
  sudo systemctl enable --now tlp
fi

echo "Git..."
git config --global user.name "Archos"
git config --global user.email "archos@arch-linux.cz"
git config --global user.signingkey 6305D75BFFC4ED23F3EC407370B32BB2BEAF41C9
git config --global commit.gpgsign true
git config --global tag.gpgsign true
git config --global gpg.program gpg
git config --global core.editor nvim
git config --global init.defaultBranch master
git config --global pull.ff only
git config --global pull.rebase true

echo "Cron, bluetooth, zsh, pacman.conf..."
sudo systemctl enable --now cronie.service
sudo systemctl enable --now bluetooth.service
[ -d "$HOME/.oh-my-zsh" ] || git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh "$HOME/.oh-my-zsh"
[ "$SHELL" = /usr/bin/zsh ] || sudo chsh -s /usr/bin/zsh "$USER"
sudo sed -i 's/^#Color/Color/; s/^#VerbosePkgLists/VerbosePkgLists/; s/^#ParallelDownloads.*/ParallelDownloads = 5/' /etc/pacman.conf
grep -q '^ILoveCandy' /etc/pacman.conf || sudo sed -i '/^Color/a ILoveCandy' /etc/pacman.conf
install -m 755 utilities/update_notifier.sh "$HOME/update_notifier.sh"
( crontab -l 2>/dev/null | grep -v update_notifier.sh; echo "58 * * * * $HOME/update_notifier.sh" ) | crontab -

echo "Obnova home (YubiKey musí být zapojený)..."
bash ./restore_home.sh

echo "Hotovo."

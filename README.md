# Archlinux_I3 – Arch Linux s i3 pro PC i notebook

Skripty pro rychlou instalaci a konfiguraci prostředí se správcem oken i3 na čerstvém Arch Linuxu. Jedno společné nastavení pro stolní PC i notebook (notebook se pozná automaticky podle baterie).

![i3-setup-final-look](screenshot/i3.png)

## Rychlá instalace

Čerstvý Arch přes archinstall: profil minimal, systemd-boot, NetworkManager, klávesnice cz, balíček navíc `git`, běžný uživatel se sudo (doporučeno btrfs + šifrování LUKS). Pro obnovu osobních dat zapoj YubiKey.

    sudo pacman -S --needed git
    git clone https://git.oscloud.cz/archos/Archlinux_I3.git ~/Archlinux_I3
    cd ~/Archlinux_I3
    ./auto_install_i3.sh

Skript běží z naklonovaného repa, nestahuj ho samostatně. Běží bez dotazů a repo nemaže.

## Co auto_install_i3.sh dělá

1. `install_packages.sh` – základní balíčky ze `packages-repository.txt`
2. `pacman_packages.sh` – doplňkové aplikace
3. `install_yay.sh` / `install_paru.sh` – AUR helper a základní AUR balíčky (autotiling, picom, písma)
4. `install_extra.sh` – AUR balíčky (`packages-aur.txt`), flatpaky (`flatpaks.txt`), služba `pcscd` pro YubiKey, česká klávesnice, nastavení gitu, zapnutí `cronie` a bluetooth, oh-my-zsh a zsh jako výchozí shell, úprava `pacman.conf`, notifikace o aktualizacích (cron) a obnova home
5. `move_config_files.sh` – zkopíruje `.config` z repa do `~/.config`

## Notebook

Pokud existuje `/sys/class/power_supply/BAT*`, zapne se `tlp`. Jas displeje ovládá `brightnessctl`. Lišta s baterií a Bluetooth (`i3blocks-laptop.conf`) se na notebooku nasadí automaticky, jinak se použije `i3blocks.conf`. Monitory řeší `i3/scripts/monitors.sh` (PC se dvěma monitory se pozná podle `DisplayPort-3`, jinde `xrandr --auto`).

## Obnova home (restore_home.sh)

Skript importuje veřejný klíč `gpg-pub.asc`, rozšifruje `secrets.tar.gz.gpg` a obnoví SSH config, `known_hosts`, odkazy na klíče ed25519-sk, `.zshrc`, `.p10k.zsh`, `.fzf.zsh`, nastavení kitty a obrázky.

Balíček je zašifrovaný na GPG klíč v YubiKey, takže k rozšifrování je potřeba karta, PIN a dotek. Soukromé klíče v repu nejsou: SSH klíče ed25519-sk jsou uložené v YubiKey, v souborech je jen odkaz na ně.

Nový balíček se vytvoří takto (z domovského adresáře):

    tar czf - -C ~ .ssh/config .ssh/known_hosts .ssh/id_ed25519_sk_a .ssh/id_ed25519_sk_a.pub .ssh/id_ed25519_sk_b .ssh/id_ed25519_sk_b.pub .zshrc .p10k.zsh .fzf.zsh .config/kitty | gpg --encrypt -r 6305D75BFFC4ED23F3EC407370B32BB2BEAF41C9 -o secrets.tar.gz.gpg

## Ruční kroky pro nový notebook

Nejsou součástí `auto_install_i3.sh`, spouští se ručně po instalaci:

- `./harden_laptop.sh` – zámek obrazovky při vytažení YubiKey, víko = vypnutí, USBGuard (politika se generuje z právě zapojených zařízení)
- `./luks_fido2.sh /dev/<LUKS partice>` – odemykání disku dvěma YubiKey (viz níže)

## Odemykání disku YubiKey (po instalaci)

Instaluj s heslem k LUKS a YubiKey přidej až potom, heslo zůstane jako záloha:

    sudo systemd-cryptenroll --fido2-device=auto --fido2-with-client-pin=yes --fido2-with-user-presence=yes /dev/nvme0n1p2

Aby disk šel odemknout při startu, musí initramfs používat `systemd` a `sd-encrypt` (místo `encrypt`) a v `/etc/kernel/cmdline` musí být `rd.luks.name=UUID=root`. Potom `sudo mkinitcpio -P`. Před přestavbou si ulož zálohu předchozího UKI.

## Soubory v repu

- `packages-repository.txt` – balíčky z oficiálních repozitářů
- `packages-aur.txt` – balíčky z AUR
- `flatpaks.txt` – flatpaky
- `install_*.sh`, `pacman_packages.sh`, `move_config_files.sh`, `restore_home.sh` – instalační skripty
- `gpg-pub.asc`, `secrets.tar.gz.gpg` – veřejný klíč a šifrovaný balíček s osobními soubory
- `Conky/` – konfigurace Conky
- `utilities/` – pomocné skripty
- `.config/` – konfigurace programů

## Složka .config

Část konfigurací vychází z projektu EndeavourOS.

- `dunst` – notifikace
- `gtk-3.0` – vzhled GTK (téma Catppuccin, balíček `catppuccin-gtk-theme-mocha` z AUR)
- `i3` – správce oken, klávesové zkratky a skripty (`i3/scripts`)
- `nano`, `nvim` – editory
- `rofi` – spouštěč aplikací
- `wezterm` – terminál
- `xfce4` – terminál Xfce a nastavení vzhledu (`xsettings.xml`)

## Složka utilities

- `check_updates.sh` – kontrola aktualizací přes `checkupdates` (balíček `pacman-contrib`), jde zobrazit v Conky nebo i3blocks
- `git_config.sh` – nastaví globální konfiguraci gitu
- `system_updates.sh` – aktualizace systému
- `update_notifier.sh` – notifikace o aktualizacích, vhodné pro cron (vyžaduje nastavenou proměnnou `DBUS_SESSION_BUS_ADDRESS`)
- `update_yay.sh` – aktualizace přes yay, zkratka v i3 `mod+Shift+u`

## Tapeta a Conky

Tapeta se nastavuje přes `feh` v i3 configu (`exec_always --no-startup-id feh --bg-scale cesta/k/obrazku`). Conky se spouští z i3 configu (`exec_always --no-startup-id conky`) a konfigurace je ve složce `Conky/`.

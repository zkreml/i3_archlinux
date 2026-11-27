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

#!/bin/bash

# Příprava: Stáhne skript pomocí wget 
# chmod +x auto_install.sh
# ./auto_install.sh

echo "Zahajujeme automatickou instalaci..."
# Krok 3: Klonování repozitáře
cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1
REPO_PATH=$(pwd)
echo "Repositář byl klonován do: $REPO_PATH"


# Nastavení skriptů jako spustitelných
chmod +x *.sh

# Krok 4: Instalace základních balíčků
./install_packages.sh


# Krok 6: Instalace balíčků z pacman
./pacman_packages.sh

# Krok 7: Instalace AUR helper
# Dotaz na preferovaný AUR helper
aur_helper=yay

case $aur_helper in
    yay)
        echo "Instalace pomocí Yay..."
        ./install_yay.sh
        ;;
    paru)
        echo "Instalace pomocí Paru..."
        ./install_paru.sh
        ;;
    *)
        echo "Neplatný vstup. Skript bude ukončen."
        exit 1
        ;;
esac

# Následující kroky skriptu...


./install_extra.sh

# Krok 8: Přesun konfiguračních souborů
./move_config_files.sh

# Po dokončení instalací a konfigurací
echo "Instalace a konfigurace byly dokončeny."


echo "Restartujte prosím systém, aby byly změny aplikovány."




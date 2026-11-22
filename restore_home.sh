#!/bin/bash
cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1

gpg --import gpg-pub.asc
echo "6305D75BFFC4ED23F3EC407370B32BB2BEAF41C9:6:" | gpg --import-ownertrust
mkdir -p ~/.gnupg
grep -qx disable-ccid ~/.gnupg/scdaemon.conf 2>/dev/null || echo disable-ccid >> ~/.gnupg/scdaemon.conf
gpgconf --kill all
gpg --card-status > /dev/null || { echo "YubiKey neni videt, pripoj ji a spust znovu."; exit 1; }

echo "Desifruji tajny balicek (PIN a dotek klice)..."
gpg -d secrets.tar.gz.gpg | tar xz -C ~
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519_sk_a ~/.ssh/id_ed25519_sk_b

echo "Home obnoven."

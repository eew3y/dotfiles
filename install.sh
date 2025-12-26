#!/bin/bash

echo "Edit /etc/pacman.conf"
sed -i 's/^#ParallelDownloads = 5/ParallelDownloads = 50\nILoveCandy/' /etc/pacman.conf

clear
echo "Wait for update mirrors..."
pacman -Syu --needed --noconfirm reflector
reflector --protocol http,https --country Ukraine,Poland,Germany --age 24 --latest 10 --fastest 10 --sort rate --save /etc/pacman.d/mirrorlist &>/dev/null

clear
echo "Wait for the necessary packages to be installed..."
pacman -Syu --noconfirm
pacman-key --recv-key 3056513887B78AEB --keyserver keyserver.ubuntu.com
pacman-key --lsign-key 3056513887B78AEB
pacman -U --noconfirm 'https://cdn-mirror.chaotic.cx/chaotic-aur/chaotic-keyring.pkg.tar.zst'
pacman -U --noconfirm 'https://cdn-mirror.chaotic.cx/chaotic-aur/chaotic-mirrorlist.pkg.tar.zst'
echo '[chaotic-aur]' >> /etc/pacman.conf
echo 'Include = /etc/pacman.d/chaotic-mirrorlist' >> /etc/pacman.conf
pacman -Syu --needed --noconfirm rsync paru

clear
echo "Copies configs"
rsync -rltu root/ / # r - recursive, l - simlinks as simlinks, t - time modification, u - update
rsync -rltu .config/ /root/.config/
# TODO: Auto detect user by 1000 uid
rsync -rltu user/ /home/user/
rsync -rltu .config/ /home/user/.config/
chown -R user:user /home/user

clear
echo "Wait for generates locales..."
locale-gen

clear
echo "Wait until all remaining packages are installed..."
sudo -u user paru -Syu --needed --noconfirm - < packages

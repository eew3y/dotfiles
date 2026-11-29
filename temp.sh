#!/bin/bash

pacman -Syu --needed --noconfirm rsync paru

echo "Copies configs"
rsync -rltu root/ / # r - recursive, l - simlinks as simlinks, t - time modification, u - update
rsync -rltu .config/ /root/.config/
# TODO: Auto detect user by 1000 uid
rsync -rltu user/ /home/user/
rsync -rltu .config/ /home/user/.config/
chown -R user:user /home/user

clear
echo "Wait until all remaining packages are installed..."
sudo -u user paru -Syu --needed --noconfirm - < packages

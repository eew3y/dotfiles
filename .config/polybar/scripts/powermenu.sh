#!/usr/bin/env bash

shutdown="󰐥 Poweroff"
reboot="󰜉 Reboot"
lock="󰌾 Lock"
sleep="󰤄 Sleep"
logout="󰍃 Logout"

options="$lock\n$sleep\n$logout\n$reboot\n$shutdown"

chosen="$(echo -e "$options" | rofi -dmenu -i -p "Power Menu" -theme ~/.config/polybar/scripts/powermenu.rasi)"

case $chosen in
    $shutdown)
        systemctl poweroff ;;
    $reboot)
        systemctl reboot ;;
    $lock)
        betterlockscreen -l ;;
    $sleep)
        systemctl sleep ;;
    $logout)
        bspc quit ;;
esac

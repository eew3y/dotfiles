#!/usr/bin/env bash

# Перевірка наявності checkupdates
if ! command -v checkupdates &> /dev/null; then
    echo "Install pacman-contrib"
    exit 1
fi

get_total_updates() {
    # Офіційні репозиторії
    local repo_updates=$(checkupdates 2>/dev/null | wc -l)
    
    # AUR (yay або paru)
    local aur_updates=0
    if command -v yay &> /dev/null; then
        aur_updates=$(yay -Qua 2>/dev/null | wc -l)
    elif command -v paru &> /dev/null; then
        aur_updates=$(paru -Qua 2>/dev/null | wc -l)
    fi

    local total=$((repo_updates + aur_updates))
    
    # Якщо оновлень 0, можна нічого не виводити або вивести 0
    if [ "$total" -gt 0 ]; then
        echo "$total"
    else
        echo "0"
    fi
}

# Функція для виклику терміналу з оновленням
update_system() {
    # Використовуємо термінал (наприклад, alacritty або kitty), щоб побачити процес
    # Замініть 'alacritty -e' на ваш термінал, якщо використовуєте інший
    local term="wezterm -e"
    
    if command -v yay &> /dev/null; then
        $term yay -Syu
    elif command -v paru &> /dev/null; then
        $term paru -Syu
    else
        $term sudo pacman -Syu
    fi
}

case "$1" in
    --get-updates)
        get_total_updates
        ;;
    --update-system)
        update_system
        ;;
    *)
        echo "Usage: $0 [--get-updates | --update-system]"
        ;;
esac

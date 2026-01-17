#!/bin/bash

# 1. Налаштування шрифту через тимчасовий конфіг GTK-3
FONT_CONFIG_DIR="/tmp/yad_big_font"
mkdir -p "$FONT_CONFIG_DIR/gtk-3.0"
echo -e "[Settings]\ngtk-font-name=Noto Sans 24\ngtk-application-prefer-dark-theme=true" > "$FONT_CONFIG_DIR/gtk-3.0/settings.ini"

# 2. Бажані розміри вікна (збільшено для шрифту 24)
WIDTH=500
HEIGHT=300

# 3. Отримуємо розміри екрана
RES=$(xdotool getdisplaygeometry)
SCREEN_W=$(echo $RES | cut -d' ' -f1)
SCREEN_H=$(echo $RES | cut -d' ' -f2)

# 4. Розрахунок координат
X_POS=$(( (SCREEN_W - WIDTH) / 2 ))
Y_POS=$(( SCREEN_H - HEIGHT - (SCREEN_H * 12 / 100) ))

# 5. Закрити попередні копії
pkill yad

# 6. Запуск з підміною XDG_CONFIG_HOME
LANG=uk_UA.UTF-8 XDG_CONFIG_HOME="$FONT_CONFIG_DIR" yad --calendar \
    --width=$WIDTH \
    --height=$HEIGHT \
    --undecorated \
    --fixed \
    --close-on-unfocus \
    --no-buttons \
    --geometry=+$X_POS+$Y_POS

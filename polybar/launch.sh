#!/usr/bin/env bash

# Terminar instancias actuales de forma segura
killall -q polybar

# Esperar a que los procesos se cierren
while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done

# Lanzar la barra con la opción de auto-recarga del manual
polybar -r principal -c ~/.config/polybar/config.ini &
#!/bin/bash
# Colores Latón y Carbono
BRASS="a37722ff"
CARBON="111111ee"
TEXT="dcd7baff"

i3lock \
--blur 7 \
--indicator \
--clock \
--time-color=$TEXT \
--date-color=$TEXT \
--ring-color=$BRASS \
--inside-color=$CARBON \
--keyhl-color=$TEXT \
--ringver-color=$TEXT \
--insidever-color=$CARBON \
--ringwrong-color=ff0000 \
--verif-text="Verificando..." \
--wrong-text="Error" \
--noinput-text="Vacio"
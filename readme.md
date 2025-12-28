## PROYECTO: DOTFILES INDUSTRIAL CLOCKPUNK
Autor: Mariano Amir Luna - Mael  
Sistema Base: Ubuntu  
Entorno: i3-wm (Tiling Window Manager)  
Paleta de Colores: Latón (#a37722) y Carbono (#111111)  
Tema: Clockpunk - Steampunk  

------------------------------------------------------------
1. COMPONENTES PRINCIPALES (Core Stack)
------------------------------------------------------------

* i3-wm (v4.24): Gestor de ventanas tipo mosaico.
  - Comando: `sudo apt install i3`
  - Config: ~/.config/i3/config
  - Función: Organiza ventanas automáticamente para maximizar productividad.

* Kitty: Emulador de terminal acelerado por GPU.
  - Comando: `sudo apt install kitty`
  - Config: ~/.config/kitty/kitty.conf
  - Estética: Transparencia (0.8) y Padding (15).

* Zsh + Oh My Zsh: Shell interactiva con plugins de sistema.
  - Instalación Zsh: `sudo apt install zsh`
  - Instalación Framework: 
    `sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"`
  - Plugins (Clonado manual):
    `git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions`  
    `git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting`  
  - Activación: Editar ~/.zshrc y añadir a la línea: `plugins=(git zsh-autosuggestions zsh-syntax-highlighting)`

<img src="./ricing/resultado_final/kitty_+_zsh_+_Oh_My_Zsh.png" alt="kitty_+_zsh_+_Oh_My_Zsh" width="500">  

------------------------------------------------------------
2. EXPERIENCIA VISUAL (Visual Experience)
------------------------------------------------------------

* Picom: Compositor de ventanas para efectos avanzados.
  - Comando: `sudo apt install picom`
  - Config: ~/.config/picom/picom.conf
  - Efectos: Transparencias.

* Polybar: Barra de estado modular y altamente personalizable.
  - Comando: `sudo apt install polybar`
  - Config: ~/.config/polybar/config.ini
  - Estética: Diseño tipo "píldora" con colores Latón/Carbono.

* Feh: Gestor ligero de fondo de pantalla.
  - Comando: `sudo apt install feh`
  - Función: Carga un fondo de pantalla.
  - Complemento: En el config de i3 se puede configurar que  
  siempre se ejecute al inicio el siguiente comando para evitar  
  larzar el comando siempre:  
  `exec feh --bg-fill ~/ricing/fondo_de_pantalla.jpg`.

* LXAppearance: Personalización de temas GTK e iconos.
  - Comando: `sudo apt install lxappearance papirus-icon-theme`
  - Iconos: [Goldy-Dark-Icons](https://www.pling.com/p/2037378/).


<img src="./ricing/resultado_final/i3+polibar+cmatrix+cava+htop.png" alt="i3+polibar+cmatrix+cava+htop" width="500">  

------------------------------------------------------------
3. HERRAMIENTAS Y UTILIDADES
------------------------------------------------------------

* i3lock-color (Raymo111): Pantalla de bloqueo con soporte de blur.
  - Instalación: Compilado desde código fuente ([GitHub](https://github.com/Raymo111/i3lock-color/tree/master)).
  - Script: ~/.config/i3/lock.sh
  - Función: Bloqueo con efecto vidrio esmerilado y reloj circular.

* Rofi: Lanzador de aplicaciones y menús dinámicos.
  - Comando: `sudo apt install rofi`
  - Función: Menú de aplicaciones ($mod+d).

* Thunar: Explorador de archivos ligero.
> **_NOTE:_** Por defecto viene con XFCE4, pero al ejecutar  
`sudo apt purge xfce4 xfce4-goodies xfce4-settings xfce4-panel xfce4-session xfconf xfdesktop4 xfwm4 -y && sudo apt autoremove -y && rm -rf ~/.config/xfce4 ~/.cache/xfce4`  
se libera el espacio ocupado por el entorno de escritorio (ya que a  
partir de ahora sólo se utilizará el gestor de ventanas), pero tambien  
se borra Atril (Visor de PDF), Ristretto (Visor de imágenes) y Thunar.  
Para reinstalar todo se ofrece el siguiente comando
  - Comando: `sudo apt install thunar thunar-archive-plugin tumbler ristretto atril libnotify-bin -y`
  - Función: Gestión de archivos con miniaturas de imágenes.

* Dunst: Demonio/servicio de notificaciones minimalista.
  - Comando: `sudo apt install dunst`
  - Estética: Bordes redondeados y colores con estetica.

* Brightnessctl / Pactl: Control de hardware.
  - Función: Atajos para Brillo y Volumen en teclado de netbook.

* Fastfetch: Resumen de información del sistema en terminal.
  - Comando: `sudo apt install fastfetch`
  - Función: Mostrar información del sistema con colores del tema.


<img src="./ricing/resultado_final/thunar+fastfetch.png" alt="thunar+fastfetch" width="500">  

<img src="./ricing/resultado_final/rofi.png" alt="rofi" width="500">  

<img src="./ricing/resultado_final/i3lock.png" alt="i3lock" width="500">  

<img src="./ricing/resultado_final/dunst.png" alt="dunst" width="500">  

------------------------------------------------------------
4. AUTOMATIZACIÓN (Startup & Scripts)
------------------------------------------------------------

Configuración de auto-arranque en ~/.config/i3/config:
- Picom (Transparencias)
- Polybar (Barra superior)
- Feh (Wallpaper)
- Dunst (Notificaciones)

Scripts personalizados creados:
- lock.sh: Bloqueo con blur y reloj.

------------------------------------------------------------
5. FILOSOFÍA DEL SISTEMA
------------------------------------------------------------
El entorno fue diseñado para ser extremadamente ligero para el  
hardware de una netbook (Dell Inspiron 13 5000, Intel Core i3 de  
7.ª generación, DDR4 4 GB), eliminando el escritorio XFCE4 completo  
y manteniendo solo los binarios esenciales, logrando una estética Clockpunk.
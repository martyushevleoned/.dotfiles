#!/bin/bash

dwm()
{
    make all -C $HOME/.config/dwm
    startx $HOME/.local/bin/dwm
}

gnome()
{
    setup()
    {
        gsettings set org.gnome.desktop.wm.preferences button-layout 'appmenu:minimize,maximize,close'
        # TODO: настроить Ctrl+Alt+T в GNOME для создания сессии main или подключения к ней:
        # bash -c 'PATH="$HOME/.local/bin:$PATH" XMODIFIERS=@im=none LOCPATH=/usr/lib/locale exec st -e tmux new-session -A -s main'
    }
    $@
}

$@

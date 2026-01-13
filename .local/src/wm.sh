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

niri()
{
    # sudo usermod -aG video $USER
    # nix --extra-experimental-features 'nix-command flakes' profile install --impure github:guibou/nixGL
    nix-shell -p niri alacritty fuzzel waybar wofi mako grim slurp wl-clipboard brightnessctl pavucontrol --run 'nixGL dbus-run-session niri --session' 2>&1 | tee /tmp/niri.log
}

$@

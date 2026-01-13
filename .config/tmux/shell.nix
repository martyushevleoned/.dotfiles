# Окружение сборки tmux (nix-ветка Makefile)
# make и cc/c++ даёт stdenv (в nix-shell всегда есть)
{
  pkgs ? import <nixpkgs> { },
}:

pkgs.mkShell {
  packages = with pkgs; [
    autoconf
    automake
    bison
    pkg-config
    ncurses
    libevent
  ];
}

# Окружение сборки vim (nix-ветка Makefile)
# make и cc/c++ даёт stdenv (в nix-shell всегда есть)
{
  pkgs ? import <nixpkgs> { },
}:

pkgs.mkShell {
  # gcc 15 + FORTIFY ломает vim master: в alloc_ufunc() (userfunc.c)
  # __strcpy_chk abort'ит на любом имени функции длиннее 3 символов —
  # uf_name[4] со статическим размером, компилятор видит каст (void*) насквозь
  hardeningDisable = [
    "fortify"
    "fortify3"
  ];
  packages = with pkgs; [
    pkg-config
    perl
    glib
    gtk3
    ncurses
    luajit
    cscope
    # X11 для GUI (gtk3): заголовки Xlib.h и Intrinsic.h лежат в
    # разных nix-путьях — передаются в configure/сборку из Makefile
    xorg.libX11
    xorg.libXt
  ];
}

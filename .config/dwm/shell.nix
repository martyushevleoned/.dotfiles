# Окружение сборки dwm (nix-ветка Makefile)
# make и cc/c++ даёт stdenv (в nix-shell всегда есть)
{
  pkgs ? import <nixpkgs> { },
}:

pkgs.mkShell {
  packages = with pkgs; [
    xorg.libX11
    xorg.libXinerama
    xorg.libXft
    fontconfig
    freetype
  ];

  # Переопределения для config.mk (патч из patch/ меняет «=» на «?=»)
  X11INC = "${pkgs.xorg.libX11}/include";
  X11LIB = "${pkgs.xorg.libX11}/lib";
  FREETYPEINC = "${pkgs.freetype}/include/freetype2";
}

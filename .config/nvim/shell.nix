# Окружение сборки neovim (nix-ветка Makefile)
# make и cc/c++ даёт stdenv; библиотеки (libuv, luajit, vterm, ...)
# встроены в deps/ — подмодули репозитория neovim
{
  pkgs ? import <nixpkgs> { },
}:

pkgs.mkShell {
  packages = with pkgs; [
    cmake
    ninja
    git
  ];
}

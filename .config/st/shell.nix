{
  pkgs ? import <nixpkgs> { },
}:

pkgs.mkShell {
  packages = with pkgs; [
    pkg-config
    libx11
    libxft
    fontconfig
    freetype
    harfbuzz
    ncurses
  ];
}

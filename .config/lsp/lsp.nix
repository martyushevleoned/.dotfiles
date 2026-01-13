{
  pkgs ? import <nixpkgs> { },
}:

pkgs.linkFarm "language-servers" {
  clangd = "${pkgs.clang-tools}/bin/clangd";
  bash-language-server = "${pkgs.bash-language-server}/bin/bash-language-server";
  pylsp = "${pkgs.python3Packages.python-lsp-server}/bin/pylsp";
  make-language-server = "${pkgs.autotools-language-server}/bin/make-language-server";
  neocmakelsp = "${pkgs.neocmakelsp}/bin/neocmakelsp";
}

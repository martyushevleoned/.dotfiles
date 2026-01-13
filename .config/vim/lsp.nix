{ pkgs ? import <nixpkgs> {} }:

pkgs.buildEnv {
  name = "vim-language-servers";
  paths = with pkgs; [
    clang-tools
    bash-language-server
    python3Packages.python-lsp-server
    autotools-language-server
    neocmakelsp
  ];
  pathsToLink = [ "/bin" ];
}

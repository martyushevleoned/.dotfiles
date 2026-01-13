{
  pkgs ? import <nixpkgs> { },
}:

pkgs.linkFarm "formatters" {
  clang-format = "${pkgs.clang-tools}/bin/clang-format";
  ruff = "${pkgs.ruff}/bin/ruff";
  shfmt = "${pkgs.shfmt}/bin/shfmt";
  fish_indent = "${pkgs.fish}/bin/fish_indent";
  stylua = "${pkgs.stylua}/bin/stylua";
  nixfmt = "${pkgs.nixfmt}/bin/nixfmt";
  prettier = "${pkgs.prettier}/bin/prettier";
  taplo = "${pkgs.taplo}/bin/taplo";
  cmake-format = "${pkgs.cmake-format}/bin/cmake-format";
  rustfmt = "${pkgs.rustfmt}/bin/rustfmt";
  gofmt = "${pkgs.go}/bin/gofmt";
  xmllint = "${pkgs.libxml2.bin}/bin/xmllint";
}

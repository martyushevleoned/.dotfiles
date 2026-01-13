# nix
[ -n "$(which nix-shell)" ] && {
    [ -z "$(which hx)" ] && hx() { nix-shell -p helix --run "hx $@"; }
    [ -z "$(which nvim)" ] && nvim() { nix-shell -p neovim --run "nvim $@"; }
    [ -z "$(which opencode)" ] && opencode() { nix-shell -p opencode --run "opencode $@"; }
}

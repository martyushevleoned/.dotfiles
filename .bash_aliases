# local
export PATH="$HOME/.local/bin${PATH:+:$PATH}"
export LD_LIBRARY_PATH="$HOME/.local/lib:$HOME/.local/lib64${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"

# nix
[ -n "$(which nix-shell)" ] && {
    [ -z "$(which hx)" ] && hx() { nix-shell -p helix --run "hx $@"; }
    [ -z "$(which nvim)" ] && nvim() { nix-shell -p neovim --run "nvim $@"; }
    [ -z "$(which opencode)" ] && opencode() { nix-shell -p opencode --run "opencode $@"; }
}

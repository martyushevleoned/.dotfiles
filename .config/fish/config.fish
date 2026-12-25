# local
fish_add_path "$HOME/.local/bin"
set -gx LD_LIBRARY_PATH "$HOME/.local/lib" "$HOME/.local/lib64" $LD_LIBRARY_PATH

# nix: обёртки, если бинарника нет в PATH (аналог .bash_aliases)
if command -q nix-shell
    if not command -q hx
        function hx --description 'helix из nix'
            nix-shell -p helix --run "hx $argv"
        end
    end
    if not command -q nvim
        function nvim --description 'neovim из nix'
            nix-shell -p neovim --run "nvim $argv"
        end
    end
    if not command -q opencode
        function opencode --description 'opencode из nix'
            nix-shell -p opencode --run "opencode $argv"
        end
    end
end

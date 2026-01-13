fish_add_path "$HOME/.local/bin" "$HOME/.opencode/bin"
set -gx LD_LIBRARY_PATH "$HOME/.local/lib" "$HOME/.local/lib64" $LD_LIBRARY_PATH

if status is-interactive
    set -g fish_greeting
    fish_config theme choose onedark
    fish_vi_key_bindings
end

# Обёртки Nix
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

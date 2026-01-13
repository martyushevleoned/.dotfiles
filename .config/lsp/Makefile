.PHONY: all

all:
ifneq ($(shell command -v nix-build),)
	nix-build lsp.nix -o build
	mkdir -p "$(PREFIX)/bin"
	ln -srfT build "$(PREFIX)/bin/lsp"
else
	@echo "LSP: пропуск установки, не найден nix-build" >&2
endif

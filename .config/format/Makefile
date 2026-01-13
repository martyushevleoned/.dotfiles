.PHONY: all

all:
ifneq ($(shell command -v nix-build),)
	nix-build format.nix -o build
	mkdir -p "$(PREFIX)/bin"
	ln -srfT build "$(PREFIX)/bin/format"
else
	@echo "Форматировщики: пропуск установки, не найден nix-build" >&2
endif

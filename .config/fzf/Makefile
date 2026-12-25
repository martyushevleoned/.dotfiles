VERSION = 0.76.0

.PHONY: all build install

all:
ifneq ($(shell command -v nix-shell),)
	nix-shell -p go --run '$(MAKE) build && $(MAKE) install'
else
	sudo apt-get install golang
	$(MAKE) build
	$(MAKE) install
endif

build:
	# FZF_VERSION — версия из тега подмодуля: собственный Makefile fzf
	# определяет её через `git describe --abbrev-0`, который не принимается
	# свежим git
	cd fzf && FZF_VERSION=$(VERSION) $(MAKE) bin/fzf

install:
	mkdir -p "$(PREFIX)/bin"
	install -m 0755 fzf/bin/fzf "$(PREFIX)/bin/fzf"

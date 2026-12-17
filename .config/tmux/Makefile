# Общий паттерн: backend nix -> apt -> error
# nix — зависимости из shell.nix; apt — APT_PACKAGES ставит сам build
# tmux — официальный исходник (подмодуль tmux/);
# tpm (подмодуль tpm/) — менеджер плагинов, подключён в .tmux.conf
PREFIX ?= $(HOME)/.local
JOBS ?= $(shell nproc)

HAVE_NIX ?= $(shell command -v nix >/dev/null 2>&1 && echo yes)
HAVE_APT ?= $(shell command -v apt-get >/dev/null 2>&1 && echo yes)

APT_PACKAGES = build-essential libncurses-dev libevent-dev

BUILD = cd tmux && ./configure --prefix=$(PREFIX) && make -j$(JOBS)

.PHONY: all clean build install

all: clean build install

build:
	@git submodule update --init --recursive
ifeq ($(HAVE_NIX),yes)
	nix-shell --run '$(BUILD)'
else ifeq ($(HAVE_APT),yes)
	sudo apt-get install -y $(APT_PACKAGES)
	$(BUILD)
else
	$(error нет ни nix, ни apt — tmux не собрать)
endif

install:
ifeq ($(HAVE_NIX),yes)
	nix-shell --run 'cd tmux && make install'
else ifeq ($(HAVE_APT),yes)
	cd tmux && make install
else
	$(error нет ни nix, ни apt — tmux не установить)
endif

clean:
	@if [ -f tmux/config.log ]; then make -C tmux clean; fi

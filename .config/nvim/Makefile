# Общий паттерн: backend nix -> apt -> error
# nix — зависимости из shell.nix; apt — APT_PACKAGES ставит сам build
# Исходники — подмодуль nvim/, прикован к последней release-метке
# (master neovim — nightly). Библиотеки (libuv, luajit, vterm, ...)
# встроены в deps/ — подмодули репозитория neovim
PREFIX ?= $(HOME)/.local
JOBS ?= $(shell nproc)

HAVE_NIX ?= $(shell command -v nix >/dev/null 2>&1 && echo yes)
HAVE_APT ?= $(shell command -v apt-get >/dev/null 2>&1 && echo yes)

APT_PACKAGES = build-essential cmake ninja-build

CONF = -GNinja -DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_INSTALL_PREFIX=$(PREFIX)
BUILD = cd nvim && cmake -B build $(CONF) && cmake --build build -- -j$(JOBS)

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
	$(error нет ни nix, ни apt — nvim не собрать)
endif

install:
ifeq ($(HAVE_NIX),yes)
	nix-shell --run 'cd nvim && cmake --install build'
else ifeq ($(HAVE_APT),yes)
	cd nvim && cmake --install build
else
	$(error нет ни nix, ни apt — nvim не установить)
endif

clean:
	rm -rf nvim/build

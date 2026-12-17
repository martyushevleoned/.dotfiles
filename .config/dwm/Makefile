# Общий паттерн: backend nix -> apt -> error
# nix — зависимости из shell.nix; apt — APT_PACKAGES ставит сам build
# Исходники — подмодуль dwm/ (suckless)
PREFIX ?= $(HOME)/.local
JOBS ?= $(shell nproc)

HAVE_NIX ?= $(shell command -v nix >/dev/null 2>&1 && echo yes)
HAVE_APT ?= $(shell command -v apt-get >/dev/null 2>&1 && echo yes)

APT_PACKAGES = build-essential libx11-dev libxft-dev libxinerama-dev

# для apt: в config.mk BSD-пути (/usr/X11R6) — переопределяем из командной строки
APT_FLAGS = X11INC=/usr/include X11LIB=/usr/lib/x86_64-linux-gnu

.PHONY: all clean build install

all: clean build install

# Патч (config.mk: «=» -> «?=») — идемпотентно: снять, если уже наложен
build:
	@git -C dwm apply --reverse --check patch/*.patch >/dev/null 2>&1 && git -C dwm apply --reverse patch/*.patch
	@git -C dwm apply patch/*.patch
ifeq ($(HAVE_NIX),yes)
	nix-shell --run 'make -C dwm -j$(JOBS) PREFIX=$(PREFIX)'
else ifeq ($(HAVE_APT),yes)
	sudo apt-get install -y $(APT_PACKAGES)
	make -C dwm -j$(JOBS) PREFIX=$(PREFIX) $(APT_FLAGS)
else
	$(error нет ни nix, ни apt — dwm не собрать)
endif

install:
ifeq ($(HAVE_NIX),yes)
	nix-shell --run 'make -C dwm PREFIX=$(PREFIX) install'
else ifeq ($(HAVE_APT),yes)
	make -C dwm PREFIX=$(PREFIX) $(APT_FLAGS) install
else
	$(error нет ни nix, ни apt — dwm не установить)
endif

clean:
	$(MAKE) -C dwm clean

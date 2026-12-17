# Общий паттерн: backend nix -> apt -> error
# nix — зависимости из shell.nix; apt — APT_PACKAGES ставит сам build
# Исходники — подмодуль vim/ (master = актуальные стабильные патчи)
# --without-wayland: в этом nixpkgs нет wayland-scanner (обрезанный
# канал), системный vim тоже собран -wayland — выравниваем
PREFIX ?= $(HOME)/.local
JOBS ?= $(shell nproc)

HAVE_NIX ?= $(shell command -v nix >/dev/null 2>&1 && echo yes)
HAVE_APT ?= $(shell command -v apt-get >/dev/null 2>&1 && echo yes)

APT_PACKAGES = build-essential pkg-config libgtk-3-dev libx11-dev libxt-dev lua5.4-dev cscope

CONF = --prefix=$(PREFIX) --with-features=huge --enable-multibyte \
       --enable-luainterp --enable-cscope --with-xtyp=gtk3 \
       --without-wayland

.PHONY: all clean build install

all: clean build install

build:
	@git submodule update --init --recursive
ifeq ($(HAVE_NIX),yes)
	# EXTRA_DEFS попадает в ALL_CFLAGS после CFLAGS из auto/config.mk
	# (командная строка make переопределяет пустое значение из config.mk).
	# В nix заголовки X11 лежат в отдельных store-путях (libX11: Xlib.h,
	# libXt: Intrinsic.h), configure находит только один каталог через
	# --x-includes. Второй путь даём: в тест конфигурации — CFLAGS из
	# окружения, в все компиляции — EXTRA_DEFS.
	nix-shell --run '\
		set -e; \
		X11INC=$$(pkg-config --variable=includedir x11); \
		X11LIB=$$(pkg-config --variable=libdir x11); \
		X11XTINC=$$(pkg-config --variable=includedir xt 2>/dev/null || ls -d /nix/store/*-libxt-*/include | head -n1); \
		cd vim; \
		CFLAGS="-I$$X11INC -I$$X11XTINC" ./configure $(CONF) --x-includes=$$X11INC --x-libraries=$$X11LIB; \
		make -j$(JOBS) EXTRA_DEFS="-I$$X11INC -I$$X11XTINC"'
else ifeq ($(HAVE_APT),yes)
	sudo apt-get install -y $(APT_PACKAGES)
	cd vim && ./configure $(CONF) && make -j$(JOBS)
else
	$(error нет ни nix, ни apt — vim не собрать)
endif

install:
ifeq ($(HAVE_NIX),yes)
	nix-shell --run 'cd vim && make install'
else ifeq ($(HAVE_APT),yes)
	cd vim && make install
else
	$(error нет ни nix, ни apt — vim не установить)
endif

clean:
	@if [ -f vim/src/Makefile ]; then make -C vim clean; fi
	# кэш configure: без него повторный запуск с другими флагами падает
	# ("'CFLAGS' was not set in the previous run")
	@rm -f vim/src/auto/config.cache

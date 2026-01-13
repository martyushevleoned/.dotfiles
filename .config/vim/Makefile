.PHONY: all build install lsp

all:
ifneq ($(shell command -v nix-shell),)
	nix-shell --run '$(MAKE) build && $(MAKE) install'
	$(MAKE) lsp
else
	sudo apt-get install build-essential pkg-config libncurses-dev libgtk-3-dev \
		libx11-dev libxt-dev liblua5.4-dev cscope
	$(MAKE) build
	$(MAKE) install
endif

build:
	rm -f vim/src/auto/config.cache
	cd vim && CFLAGS="$(shell pkg-config --cflags x11 xt)" ./configure \
		--prefix="$(PREFIX)" --enable-luainterp --enable-gui=gtk3 --without-wayland \
		--x-includes="$(shell pkg-config --variable=includedir x11)" \
		--x-libraries="$(shell pkg-config --variable=libdir x11)"
	$(MAKE) -C vim EXTRA_DEFS="$(shell pkg-config --cflags x11 xt)"

install:
	$(MAKE) -C vim install

lsp:
	mkdir -p "$(HOME)/.vim"
	nix-build lsp.nix -o "$(HOME)/.vim/servers"

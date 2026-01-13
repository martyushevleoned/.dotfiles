.PHONY: all build install

all:
ifneq ($(shell command -v nix-shell),)
	nix-shell --run '$(MAKE) build && $(MAKE) install'
else
	sudo apt-get install build-essential autoconf automake bison pkg-config libncurses-dev libevent-dev
	$(MAKE) build
	$(MAKE) install
endif

build:
	@if [ ! -x tmux/configure ]; then cd tmux && ./autogen.sh; fi
	cd tmux && ./configure --prefix="$(PREFIX)"
	$(MAKE) -C tmux

install:
	$(MAKE) -C tmux install

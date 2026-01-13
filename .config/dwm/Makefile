.PHONY: all build install

all:
ifneq ($(shell command -v nix-shell),)
	nix-shell --run '$(MAKE) build && $(MAKE) install'
else
	sudo apt-get install build-essential libx11-dev libxft-dev libxinerama-dev
	$(MAKE) build
	$(MAKE) install
endif

build:
	@set -e; $(foreach patch,$(wildcard patch/*.patch),\
		git -C dwm apply --reverse --check "../$(patch)" >/dev/null 2>&1 || \
		git -C dwm apply "../$(patch)";)
	$(MAKE) -C dwm

install:
	$(MAKE) -C dwm PREFIX="$(PREFIX)" install

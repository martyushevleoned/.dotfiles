.PHONY: all build install

all:
ifneq ($(shell command -v nix-shell),)
	nix-shell --run '$(MAKE) build && $(MAKE) install'
else
	sudo apt-get install build-essential cmake ninja-build gettext curl unzip
	$(MAKE) build
	$(MAKE) install
endif

build:
	$(MAKE) -C nvim CMAKE_BUILD_TYPE=RelWithDebInfo CMAKE_INSTALL_PREFIX="$(PREFIX)"

install:
	cmake --install nvim/build --prefix "$(PREFIX)"

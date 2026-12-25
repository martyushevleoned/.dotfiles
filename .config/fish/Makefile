VERSION = 4.7.1

.PHONY: all build install

all:
ifneq ($(shell command -v nix-shell),)
	nix-shell -p rustc cargo cmake ninja gettext pcre2 libiconv pkg-config \
		--run '$(MAKE) build && $(MAKE) install'
else
	sudo apt-get install build-essential cmake ninja-build rustc cargo \
		gettext libpcre2-dev libiconv-dev pkg-config
	$(MAKE) build
	$(MAKE) install
endif

build:
	cd fish && cmake -B build -GNinja \
		-DCMAKE_BUILD_TYPE=Release \
		-DCMAKE_INSTALL_PREFIX="$(PREFIX)"
	cd fish && cmake --build build

install: build
	cd fish && cmake --install build

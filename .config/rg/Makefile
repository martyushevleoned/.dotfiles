.PHONY: all build install

# rg 15.2.0: MSRV 1.85. 16.0.0 требует rustc 1.96, а канал nixpkgs держит 1.95.

all:
ifneq ($(shell command -v nix-shell),)
	nix-shell -p rustc cargo --run '$(MAKE) build && $(MAKE) install'
else
	sudo apt-get install rustc cargo
	$(MAKE) build
	$(MAKE) install
endif

build:
	cd rg && cargo build --release

install:
	mkdir -p "$(PREFIX)/bin"
	install -m 0755 rg/target/release/rg "$(PREFIX)/bin/rg"

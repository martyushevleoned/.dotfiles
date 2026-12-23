.PHONY: all build grammars install

all:
ifneq ($(shell command -v nix-shell),)
	nix-shell --run '$(MAKE) build && $(MAKE) install'
else
	sudo apt-get install build-essential cargo rustc git
	$(MAKE) build
	$(MAKE) install
endif

build:
	HELIX_DISABLE_AUTO_GRAMMAR_BUILD=1 cargo build --manifest-path helix/Cargo.toml \
		--release --locked --target-dir target
	$(MAKE) grammars

grammars: export XDG_CONFIG_HOME := $(abspath ..)
grammars:
	mkdir -p target/release/runtime
	ln -srfT target/release/runtime runtime
	ln -srfn helix/runtime/queries helix/runtime/themes helix/runtime/tutor runtime/
	target/release/hx --grammar fetch
	target/release/hx --grammar build

install:
	mkdir -p "$(PREFIX)/bin"
	ln -srfT target/release/hx "$(PREFIX)/bin/hx"
	ln -sfn hx "$(PREFIX)/bin/helix"

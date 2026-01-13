.PHONY: all clean internal 3party apply
.NOTPARALLEL: all

all: clean internal 3party apply

clean:
	@git submodule update --init --recursive --checkout --force
	@git submodule foreach --recursive 'git clean -fdx'

internal:
	$(MAKE) -C .local

3party: $(patsubst .config/%/Makefile,.local/bin/%,$(wildcard .config/*/Makefile))

.local/bin/%: | clean
	$(MAKE) -C ".config/$*" PREFIX="$(CURDIR)/.local"

apply:
	stow . -t $(HOME)
	@if tmux -L terminal info >/dev/null 2>&1; then \
		echo "tmux -L terminal source-file $(HOME)/.tmux.conf"; \
		tmux -L terminal source-file $(HOME)/.tmux.conf; \
	fi

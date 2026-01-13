.PHONY: all internal 3party apply clean
.NOTPARALLEL: all

all: internal 3party apply

apply:
	stow . -t $(HOME)
	@if tmux info >/dev/null 2>&1; \
		then tmux source-file $(HOME)/.tmux.conf; \
	fi

3party:
	@git submodule update --init
	@set -e; $(foreach util_dir,$(dir $(wildcard .config/*/Makefile)),\
		$(MAKE) -C "$(util_dir)" PREFIX="$(CURDIR)/.local";)

internal:
	$(MAKE) -C .local clean
	$(MAKE) -C .local

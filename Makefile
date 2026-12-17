# Утилиты, живущие в .config/<util>/ (в каждом — свой Makefile)
UTIL_DIRS := $(patsubst .config/%/Makefile,.config/%,$(wildcard .config/*/Makefile))

.PHONY: all build

all:
	make -C .local clean all
	stow . -t $(HOME)
	@if tmux info >/dev/null 2>&1; then tmux source-file $(HOME)/.tmux.conf; fi

# Сборка утилит: make в каждом .config/<util>/ со своим Makefile
build:
	@for d in $(UTIL_DIRS); do \
		echo "==> $$d"; \
		$(MAKE) -C $$d build || exit 1; \
	done

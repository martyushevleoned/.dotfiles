.PHONY: all build install

all:
ifneq ($(shell command -v nix-shell),)
	nix-shell --run '$(MAKE) build && $(MAKE) install'
else
	sudo apt-get install build-essential pkg-config libx11-dev libxft-dev \
		libfontconfig1-dev libfreetype-dev libharfbuzz-dev ncurses-bin
	$(MAKE) build
	$(MAKE) install
endif

build:
	# boxdraw меняет код ligatures: ищем уже применённую часть серии.
	@set -e; applied=; pending=; \
	for patch in $(wildcard patch/*.patch); do \
		applied="$$applied $$patch"; pending="$$pending $$patch"; \
		if cat $$applied | git -C st apply --reverse --check 2>/dev/null; then pending=; fi; \
	done; \
	if [ -n "$$pending" ]; then cat $$pending | git -C st apply; fi
	# Дополняем пользовательские настройки стандартными из st.
	cat config.h > st/config.h
	sed -E -e '/^static char \*(font|shell) =/d' \
		-e '/^static int borderpx =/d' \
		-e '/^static float (cwscale|chscale) =/d' \
		-e '/^static const char \*colorname\[\] =/,/^};/d' \
		-e '/^static Shortcut shortcuts\[\] = \{/a\	{ XK_NO_MOD, FULLSCREEN_KEY, fullscreen, {.i = 0} },' \
		st/config.def.h >> st/config.h
	$(MAKE) -C st

install:
	$(MAKE) -C st PREFIX="$(PREFIX)" install

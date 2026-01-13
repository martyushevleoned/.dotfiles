.PHONY: all

all:
	make -C .local clean all
	stow . -t $(HOME)
	# Перезагрузить конфиг tmux, только если сервер запущен
	@if tmux info >/dev/null 2>&1; then tmux source-file $(HOME)/.tmux.conf; fi

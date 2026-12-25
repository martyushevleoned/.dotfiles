# TODO — состояние репозитория

Актуально на 25.12.2026. Задачи — «третические тулзы» (rg, fzf, fish)
по конвенции репозитория: подмодуль на теге + сборка тулчейном из nix
(fallback apt), бинарник в `.local/bin/`, стов в `~`.

## Готово

- [x] **rg 15.2** — подмодуль `.config/rg/rg` на теге `15.2.0`.
  Не 16.0.0: там MSRV `rustc 1.96`, в канале nixpkgs `1.95`.
- [x] **fzf 0.76** — подмодуль `.config/fzf/fzf` на теге `v0.76.0`.
  Версия в сборку передаётся явно (`FZF_VERSION`): upstream-Makefile
  определяет её через `git describe --abbrev-0`, который git 2.53 не
  принимает.
- [x] **fish 4.7.1** — подмодуль `.config/fish/fish` на теге `4.7.1`.
  `Makefile` (Rust + CMake + ninja из nix, ~1 мин), `config.fish`
  (PATH, `LD_LIBRARY_PATH`, nix-обёртки `hx`/`nvim`/`opencode` —
  fish-аналог `.bash_aliases`). Данные шелла ставятся в
  `.local/share/fish` (бинарник находит их по закомпилированному
  prefix).
- [x] **st запускает fish**: `shell` в `.config/st/config.h` →
  `/home/leoned/.local/bin/fish`, бинарник st пересобран и проверен
  (`strings` содержит путь).
- [x] Всё собрано в `.local/bin/`, стовано; `~/.config/fish/config.fish`
  и `~/.local/bin/fish` — symlink'и на репозиторий.
- [x] README: разделы и список версий по rg/fzf/fish.

## Разобранные ловушки (иметь в виду при сборках)

- **st + `-B`**: `st/Makefile` содержит безусловное правило
  `config.h: cp config.def.h config.h`. `-B` пробрасывается
  MAKEFLAGS'ом в под-make → правило перезаписывает склеенный
  пользовательский config (`.config/st/config.h` + def) обратно def'ом,
  и st собирается с системным `/bin/sh`. Собрать: `make` без `-B`.
- **`.local/bin/%` без зависимостей**: правило в корне —
  `.local/bin/%: | clean` — если бинарник уже существует, make
  исполняет только `clean`, рецепт пропускает. Принудительный
  пересбор: `rm .local/bin/<тулза> && make .local/bin/<тулза>`
  (не `-B` — он ломает st, см. выше).
- **Подмодули на тегах**: после `git submodule add` внутри подмодуля
  надо вычекаутить тег и `git add` gitlink в супер-проекте, иначе
  `make clean` (`submodule update --force`) вернёт подмодуль на HEAD
  дефолтной ветки.

## Осталось

- [ ] Login-шелл: `chsh -s ~/.local/bin/fish` (системный уровень;
  пока ст запускает fish, но `/etc/passwd` ещё bash).
- [ ] Проверить в живом tmux: новые окна ст/терминалов должны давать
  fish, окна старого tmux-сервера — bash до рестарта сервера.
- [ ] `:terminal` в vim — по умолчанию `/bin/sh`; при желании
  `set shell=~/.local/bin/fish` в vimrc (не делали, не просили).

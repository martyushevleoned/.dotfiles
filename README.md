# Dotfiles

Личный репозиторий: служебные конфиги, «внутренние утилиты» (сборка из исходников) и самописные утилиты.

Обобщённое расположение:

```
.config/            # Служебные конфиги; .config/<util>/ — внутренние утилиты
.local/             # Самописные утилиты: src/ — исходники, bin/ — результат сборки (генерируемый, вне git)
```

Применение в системе — `stow -t $HOME .` (исключения — в `.stowrc`).

## Build Internal Utils

Общая структура всех внутренних утилит (`.config/<util>/`):

```
<util>/             # Подмодуль — исходники официального репозитория
Makefile            # Общие таргеты (ниже)
shell.nix           # Зависимости сборки для nix-ветки
…                   # Доп. конфиг: патчи (dwm/patch), плагины (vim/pack), менеджер плагинов (tmux/tpm)
```

Внутренние утилиты: **dwm**, **vim**, **nvim**, **tmux**.

Таргет `build` в Makefile каждой утилиты — общий выбор backend:

1. **nix** (если есть команда `nix`) — зависимости берутся из `shell.nix`, сборка в `nix-shell`;
2. **apt** — установка зависимостей из `APT_PACKAGES` + сборка системными инструментами;
3. нет ни nix, ни apt — таргет завершается ошибкой.

Общие таргеты:

- `all` — `clean` → `build` → `install`;
- `build` — подтягивание подмодулей (на чистой машине) + компиляция;
- `install` — установка в `~/.local` (`PREFIX ?= $(HOME)/.local`); `~/.local/bin/` стоит в PATH раньше системных путей и затеняет их;
- `clean` — очистка артефактов сборки.

В корне репозитория: `make build` — запуск `build` в каждом `.config/<util>/`, где есть свой Makefile.

Исходники (подмодули) прикованы к коммиту на момент добавления; обновление — git-команды внутри подмодуля.

### Самописные утилиты

Самописные утилиты — один файл на утилиту в `.local/src/` (C, bash, Python). Сборка — `make -C .local` (исходники копируются в `.local/bin/`), далее `stow -t $HOME .`. По каждой утилите есть скилл с описанием использования — в `.config/opencode/skills/`.

## Install Third Party

[Docker](https://docs.docker.com/engine/install/)
```shell
sudo groupadd docker && sudo usermod -aG docker $USER
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
```

[Nix](https://nixos.org/download/https://nixos.org/download/)
```shell
sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install) --daemon
```

PLATFORM = $(shell node -p "process.platform + '-' + process.arch")
REVISION = $(shell awk -F'"' '/"revision"/ {print $$4}' pi/nix/model-catalog.json)

.PHONY: all build install
.DELETE_ON_ERROR:

all:
ifneq ($(shell command -v nix-shell),)
	nix-shell --run '$(MAKE) build && $(MAKE) install'
else
	$(MAKE) build
	$(MAKE) install
endif

models.json:
	curl -fsSL "https://pi.dev/api/models/revisions/$(REVISION)?types=chat,image,classifier" -o $@
	echo "$(REVISION:sha256-%=%)  $@" | sha256sum -c -

build: models.json
	cd pi && npm ci --ignore-scripts
	cd pi && node packages/ai/scripts/hydrate-model-catalog.ts ../models.json
	cd pi && bash scripts/build-binaries.sh --skip-install --offline-model-data \
		--platform "$(PLATFORM)" --out "$(CURDIR)/binaries"

install:
	mkdir -p "$(PREFIX)/lib" "$(PREFIX)/bin"
	rm -rf "$(PREFIX)/lib/pi"
	cp -a "binaries/$(PLATFORM)" "$(PREFIX)/lib/pi"
	rm -f "$(PREFIX)/bin/pi"
	# Бинарник ищет ресурсы (темы, wasm, native) по каталогу исполняемого
	# файла, поэтому он должен жить в .local/lib/pi, а не в .local/bin —
	# wrapper запускает его по относительному пути от самого скрипта.
	@printf '#!/bin/sh\nexec "$$(dirname "$$0")/../lib/pi/pi" "$$@"\n' > "$(PREFIX)/bin/pi"
	chmod +x "$(PREFIX)/bin/pi"

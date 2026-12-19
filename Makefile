# =========================================================
# Dotfiles
#
#   make install   symlink configs into place, report missing tools
#   make verify    dry-run of install; changes nothing
#   make tools     print the brew install lines for a new machine (macOS or Linux)
#   make windows   install everything on Windows (scoop + MSYS2 zsh/tmux)
#   make serve     live-reload docs at http://127.0.0.1:8000
#   make docs      build the static site into ./site
#   make readme    check the README tool table covers every tool in bootstrap
# =========================================================

SHELL      := /bin/bash

.PHONY: all install verify tools windows serve docs readme clean check help

help:
	@grep -E '^#   make' $(MAKEFILE_LIST) | sed 's/^#   //'

all: docs

install:
	@./bootstrap

verify:
	@./bootstrap --check

# Prints the brew lines from bootstrap's own BREW_FORMULAE/BREW_CASKS,
# so there is nowhere for a second copy of the list to drift.
tools:
	@./bootstrap --tools

# bootstrap is Homebrew/macOS-only; this is the Windows equivalent.
windows:
	@./scripts/windows-setup

serve:
	mkdocs serve

docs: readme
	mkdocs build --strict

# The README describes every tool in bootstrap. The list itself stays in
# bootstrap; this only fails when a tool there has no row in the README.
readme:
	@missing=$$(./bootstrap --tools | sed 's/^brew install //; s/^--cask //' | grep -v '^\#' | tr ' ' '\n' \
		| grep . | while read -r t; do grep -q "\`$$t\`" README.md || echo "$$t"; done); \
	if [ -n "$$missing" ]; then echo "✗ in bootstrap but not in the README Tools table:" $$missing; exit 1; fi; \
	echo "✓ README lists every bootstrap tool"

check:
	@command -v mkdocs >/dev/null || { echo "mkdocs missing: brew install mkdocs-material"; exit 1; }
	@echo "✓ toolchain ok"

clean:
	rm -rf site

.DEFAULT_GOAL := help

PYTHONPATH_LOCAL := ./.pydeps
ZENSICAL := PYTHONPATH=$(PYTHONPATH_LOCAL) python3 -m zensical

.PHONY: help dev build

help: # List make targets (interactive with fzf when available)
	@if command -v fzf >/dev/null 2>&1 && [ -t 1 ]; then \
		output=$$(awk 'BEGIN {FS=":.*# "}; /^[a-zA-Z0-9_.-]+:.*# / {printf "%s,| %s\n", $$1, $$2}' "$(lastword $(MAKEFILE_LIST))" | column -t -s ',' | fzf --tiebreak=index --height '80%'); \
		if [ $$? -eq 0 ] && [ -n "$$output" ]; then \
			target=$$(echo "$$output" | sed --regexp-extended 's/\s*\|.*//'); \
			exec $(MAKE) --no-print-directory "$$target"; \
		else \
			echo "Operation cancelled"; \
		fi; \
	else \
		awk 'BEGIN {FS=":.*# "}; /^[a-zA-Z0-9_.-]+:.*# / {printf "%s,| %s\n", $$1, $$2}' "$(lastword $(MAKEFILE_LIST))" | column -t -s ','; \
	fi

dev: # Run Zensical development server
	@$(ZENSICAL) serve

build: # Build static site into ./site
	@$(ZENSICAL) build

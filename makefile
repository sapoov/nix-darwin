DARWIN_REBUILD ?= /run/current-system/sw/bin/darwin-rebuild
FLAKE ?= /etc/nix-darwin\#salmon

.PHONY: rebuild
rebuild:
	"$(DARWIN_REBUILD)" build --flake "$(FLAKE)"
	sudo "$(DARWIN_REBUILD)" switch --flake "$(FLAKE)"

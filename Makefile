SCRIPTS := cmd/brew-pick-upgrade
SHELLCHECK ?= shellcheck

.PHONY: check syntax shellcheck

## check: run all checks (syntax + shellcheck)
check: syntax shellcheck

## syntax: bash syntax check (bash -n)
syntax:
	@for f in $(SCRIPTS); do echo "bash -n $$f"; bash -n "$$f" || exit 1; done

## shellcheck: lint with ShellCheck (must be installed: brew install shellcheck)
shellcheck:
	@command -v $(SHELLCHECK) >/dev/null || { echo "$(SHELLCHECK) not found. Install it with: brew install shellcheck" >&2; exit 1; }
	$(SHELLCHECK) $(SCRIPTS)

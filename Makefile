RUNTIMES := claude-code codex opencode copilot
EXTRAS   := bin
ALL      := $(RUNTIMES) $(EXTRAS)

INSTALL_TARGETS   := $(addprefix install-,$(ALL))
UNINSTALL_TARGETS := $(addprefix uninstall-,$(ALL))
STATUS_TARGETS    := $(addprefix status-,$(ALL))

.PHONY: install uninstall status help \
        $(INSTALL_TARGETS) $(UNINSTALL_TARGETS) $(STATUS_TARGETS)

install: install-claude-code install-bin
uninstall: uninstall-claude-code uninstall-bin
status: $(STATUS_TARGETS)

$(INSTALL_TARGETS): install-%:
	@scripts/$*/install.sh

$(UNINSTALL_TARGETS): uninstall-%:
	@scripts/$*/uninstall.sh

$(STATUS_TARGETS): status-%:
	@scripts/$*/status.sh

help:
	@printf 'targets: install[-<runtime>] uninstall[-<runtime>] status[-<runtime>]\n  runtimes: $(ALL)\n'

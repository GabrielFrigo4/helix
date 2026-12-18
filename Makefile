.POSIX:
.SILENT:
# template:sync

MAKEFLAGS += --no-print-directory -s

# template:sync:local:start header
# ----------------------------------------------------------------
# Makefile: Helix Modal Editor
# ----------------------------------------------------------------
# template:sync:local:end header

PYTHON          ?= python3
PY_ENV           = PYTHONDONTWRITEBYTECODE=1 PYTHONUTF8=1 PYTHONIOENCODING=utf-8 PYTHON_LAZY_IMPORTS=all
PY               = $(PY_ENV) $(PYTHON) -B
TASKS            = $(PY) .scripts/tasks
UI               = sh .scripts/ui.sh
DOCTEST_OPTIONAL = if [ "$$($(TASKS) check-py 2> "/dev/null" || true)" = "ok" ]; then $(TASKS) doctest; else $(UI) info "Python 3.11+ ausente; pulando doctests."; fi

LOCAL_PHONY      =
ACTIONS_REPOS    = .
HOOKS_REPOS      = .
PRETTIER_REPOS   = .
CLEAN_ARGS       =
CLEAN_SUBDIRS    =
FORMAT_DEPS      =

# template:sync:local:start vars
LOCAL_PHONY      = sync-config test check-toml ci
# template:sync:local:end vars

.PHONY: help hooks format prettier lint lint-format doctest clean actions actions-audit actions-logs actions-logs-all actions-rerun actions-cancel $(LOCAL_PHONY)

### ================================
### HELP & DOCUMENTATION
### ================================
# template:sync:local:start help
help:
	. ./.scripts/ui.sh; \
	_ui_help_header "Helix — Editor Modal & Configuração Declarativa em TOML"; \
	_ui_help_sec "Setup & Ganchos:"; \
	_ui_help_cmd "hooks"            "Configura e aplica permissões canônicas em .githooks"; \
	_ui_help_cmd "sync-config"      "Gera config-tty.toml a partir de config.toml"; \
	_ui_help_sec "Qualidade & Validação:"; \
	_ui_help_cmd "test"             "Valida sintaxe de todos os arquivos TOML"; \
	_ui_help_cmd "doctest"          "Executa doctests Python filtrados via AST"; \
	_ui_help_cmd "format"           "Formata documentações Markdown com Prettier"; \
	_ui_help_cmd "prettier"         "Formata documentações Markdown com Prettier"; \
	_ui_help_cmd "clean"            "Remove artefatos temporários e cache local"; \
	_ui_help_cmd "ci"               "Executa suíte de validação local do Helix"; \
	_ui_help_sec "CI/CD & GitHub Actions:"; \
	_ui_help_cmd "actions"          "Resumo enxuto dos últimos runs de CI/CD (via gh)"; \
	_ui_help_cmd "actions-audit"    "Auditoria estruturada de CI/CD (jobs, falhas e sinais)"; \
	_ui_help_cmd "actions-logs"     "Exibe logs de falha dos últimos runs (via gh)"; \
	_ui_help_cmd "actions-logs-all" "Exibe log completo de todos os últimos runs (via gh)"; \
	_ui_help_cmd "actions-rerun"    "Re-executa apenas jobs falhos/cancelados"; \
	_ui_help_cmd "actions-cancel"   "Cancela todos os runs ativos/travados"; \
	printf '\n'
# template:sync:local:end help

### ================================
### SHARED TASKS & HOOKS
### ================================
hooks:
	$(TASKS) hooks $(HOOKS_REPOS)

doctest:
	$(TASKS) doctest

format: $(FORMAT_DEPS) prettier

prettier:
	$(TASKS) prettier $(PRETTIER_REPOS)

lint:
	$(TASKS) prettier --check $(PRETTIER_REPOS)

lint-format: lint

clean:
	for _r in $(CLEAN_SUBDIRS) ""; do \
		if [ -n "$$_r" ] && [ -e "$$_r/Makefile" ]; then \
			(cd "$$_r" && $(MAKE) clean) 2> "/dev/null" || true; \
		fi; \
	done
	$(TASKS) clean $(CLEAN_ARGS)

### ================================
### GITHUB ACTIONS CLI
### ================================
actions:
	$(TASKS) actions summary $(ACTIONS_REPOS)

actions-audit:
	$(TASKS) actions audit $(ACTIONS_REPOS)

actions-logs:
	$(TASKS) actions logs-failed $(ACTIONS_REPOS)

actions-logs-all:
	$(TASKS) actions logs-all $(ACTIONS_REPOS)

actions-rerun:
	$(TASKS) actions rerun $(ACTIONS_REPOS)

actions-cancel:
	$(TASKS) actions cancel $(ACTIONS_REPOS)

# template:sync:local:start local
### ================================
### TESTING & VALIDATION
### ================================
sync-config:
	$(PY) sync-config.py
	$(UI) ok "Helix: config-tty.toml sincronizado com config.toml"

test: check-toml
	$(PY) sync-config.py --check
	$(DOCTEST_OPTIONAL)
	$(UI) ok "Helix: paridade config-tty.toml OK"

check-toml:
	$(UI) step "Validando sintaxe TOML do Helix..."
	$(TASKS) check-toml

ci: test
	$(UI) ok "Helix 100% pronto para produção"
# template:sync:local:end local

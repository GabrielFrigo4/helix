.POSIX:
.SILENT:

MAKEFLAGS += --no-print-directory -s

# ----------------------------------------------------------------
# Makefile: Helix Modal Editor
# ----------------------------------------------------------------

.PHONY: actions actions-audit actions-logs actions-logs-all actions-rerun actions-cancel help hooks sync-config test check-toml format prettier ci

ACTIONS_REPOS = .

### ================================
### HELP & DOCUMENTATION
### ================================
help:
	_e=$$'\e'; \
	cmd() { printf "    $${_e}[36mmake %-22s$${_e}[0m %s\n" "$$1" "$$2"; }; \
	sec() { printf "\n  $${_e}[1;33m%s$${_e}[0m\n" "$$1"; }; \
	printf "\n  $${_e}[1;37mHelix — Editor Modal & Configuração Declarativa em TOML$${_e}[0m\n"; \
	printf "  ============================================================\n"; \
	sec "Setup & Ganchos:"; \
	cmd "hooks"          "Configura e aplica permissões canônicas em .githooks"; \
	cmd "sync-config"    "Gera config-tty.toml a partir de config.toml"; \
	sec "Qualidade & Validação:"; \
	cmd "test"           "Valida sintaxe de todos os arquivos TOML"; \
	cmd "format"         "Formata documentações Markdown com Prettier"; \
	cmd "prettier"       "Formata documentações Markdown com Prettier"; \
	cmd "ci"             "Executa suíte de validação local do Helix"; \
	cmd "actions"          "Resumo enxuto dos últimos runs de CI/CD (via gh)"; \
	cmd "actions-audit"    "Auditoria estruturada de CI/CD (jobs, falhas e sinais) (via gh)"; \
	cmd "actions-logs"     "Exibe logs de falha dos últimos runs (via gh)"; \
	cmd "actions-logs-all" "Exibe log completo de todos os últimos runs (via gh)"; \
	cmd "actions-rerun"    "Re-executa apenas jobs falhos/cancelados (via gh)"; \
	cmd "actions-cancel"   "Cancela todos os runs ativos/travados (via gh)"; \
	echo ""

### ================================
### GIT HOOKS & PERMISSIONS
### ================================
hooks:
	echo "🪝 Configurando ganchos Git (.githooks)..."
	chmod 0755 .githooks/pre-commit .githooks/commit-msg 2> "/dev/null" || true
	git config core.hooksPath .githooks 2> "/dev/null" || true
	echo "  ✅ Helix: core.hooksPath -> .githooks"


### ================================
### TESTING & VALIDATION
### ================================
sync-config:
	PYTHONDONTWRITEBYTECODE=1 python3 sync-config.py
	echo "  ✅ Helix: config-tty.toml sincronizado com config.toml"

test: check-toml
	PYTHONDONTWRITEBYTECODE=1 python3 sync-config.py --check
	echo "  ✅ Helix: paridade config-tty.toml OK"

check-toml:
	echo "🧪 Validando sintaxe TOML do Helix..."
	PYTHONDONTWRITEBYTECODE=1 python3 -c "import glob, tomllib; [tomllib.load(open(f, 'rb')) for f in glob.glob('**/*.toml', recursive=True)]" && echo "  ✅ Helix: TOML 100% válido"

format: prettier
	echo "✅ Formatação concluída!"

prettier:
	echo "🎨 Formatando documentações e configurações com Prettier..."
	if command -v prettier > "/dev/null" 2>&1; then \
		find . -type f \( -name "*.md" -o -name "*.json" -o -name "*.jsonc" -o -name "*.yml" -o -name "*.yaml" -o -name "*.html" -o -name "*.css" \) \
			-not -path "*/OSS/*" -not -path "*/.git/*" -not -path "*/.venv/*" -not -path "*/node_modules/*" \
			-not -path "*/var/*" -not -path "*/tmp/*" -not -path "*/build/*" -not -path "*/dist/*" \
			-not -path "*/target/*" -not -path "*/.cache/*" \
			-exec prettier --write {} + 2> "/dev/null" || true; \
	elif command -v npx > "/dev/null" 2>&1; then \
		find . -type f \( -name "*.md" -o -name "*.json" -o -name "*.jsonc" -o -name "*.yml" -o -name "*.yaml" -o -name "*.html" -o -name "*.css" \) \
			-not -path "*/OSS/*" -not -path "*/.git/*" -not -path "*/.venv/*" -not -path "*/node_modules/*" \
			-not -path "*/var/*" -not -path "*/tmp/*" -not -path "*/build/*" -not -path "*/dist/*" \
			-not -path "*/target/*" -not -path "*/.cache/*" \
			-exec npx --yes prettier --write {} + 2> "/dev/null" || true; \
	fi

ci: test
	echo "🚀 Helix 100% pronto para produção!"

### ================================
### GITHUB ACTIONS CLI
### ================================
actions:
	PYTHONDONTWRITEBYTECODE=1 python3 .scripts/actions.py summary $(ACTIONS_REPOS)

actions-audit:
	PYTHONDONTWRITEBYTECODE=1 python3 .scripts/actions.py audit $(ACTIONS_REPOS)

actions-logs:
	PYTHONDONTWRITEBYTECODE=1 python3 .scripts/actions.py logs-failed $(ACTIONS_REPOS)

actions-logs-all:
	PYTHONDONTWRITEBYTECODE=1 python3 .scripts/actions.py logs-all $(ACTIONS_REPOS)

actions-rerun:
	PYTHONDONTWRITEBYTECODE=1 python3 .scripts/actions.py rerun $(ACTIONS_REPOS)

actions-cancel:
	PYTHONDONTWRITEBYTECODE=1 python3 .scripts/actions.py cancel $(ACTIONS_REPOS)
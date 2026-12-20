#!/usr/bin/env sh
# ----------------------------------------------------------------
# Interface: Helix Modal Editor Component
# ----------------------------------------------------------------
set -eu

_HELIX_ROOT="$(cd "$(dirname "$0")" && pwd)"

_self_heal_perms() {
	if [ -e "${_HELIX_ROOT}/.git" ] && command -v git > "/dev/null" 2>&1; then
		git -C "${_HELIX_ROOT}" config core.hooksPath .githooks 2> "/dev/null" || true
	fi
	if [ -d "${_HELIX_ROOT}/.githooks" ]; then
		chmod 0755 "${_HELIX_ROOT}/.githooks/"* 2> "/dev/null" || true
	fi
	[ -f "${_HELIX_ROOT}/helix.sh" ] && chmod 0755 "${_HELIX_ROOT}/helix.sh" 2> "/dev/null" || true
}
_self_heal_perms

_helix_help() {
	cat <<- EOF
		Helix — Interface Unificada de Componente

		Uso:
		  helix.sh [comando]

		Comandos:
		  update    Atualiza o repositório do Helix via git
		  test      Valida a sintaxe TOML dos arquivos de configuracao
		  doctor    Verifica presenca do binario hx e ambiente
		  help      Exibe esta mensagem de ajuda
	EOF
}

_helix_test() {
	echo "🧪 [Helix] Validando sintaxe TOML..."
	if command -v python3 > "/dev/null" 2>&1; then
		python3 -c "import glob, tomllib; [tomllib.load(open(f, 'rb')) for f in glob.glob('${_HELIX_ROOT}/**/*.toml', recursive=True)]" && echo "  ✅ Helix: TOML 100% válido"
	else
		echo "ℹ️  Python3 não encontrado para validação TOML."
	fi
}

_helix_doctor() {
	echo "🔍 [Helix] Diagnóstico do componente..."
	if command -v hx > "/dev/null" 2>&1; then
		echo "  ✅ hx detectado: $(command -v hx)"
		hx --version | sed 's/^/     /'
	else
		echo "  ❌ hx não encontrado no PATH."
	fi
}


_helix_update() {
	echo "🔄 [Helix] Atualizando repositório Helix..."
	git -C "${_HELIX_ROOT}" pull --ff-only 2> "/dev/null" || git -C "${_HELIX_ROOT}" pull || true
}

_cmd="${1:-help}"
case "${_cmd}" in
	update)        _helix_update ;;
	test)           _helix_test ;;
	doctor)         _helix_doctor ;;
	help|-h|--help) _helix_help ;;
	*)
		echo "❌ Comando desconhecido: ${_cmd}" >&2
		_helix_help >&2
		exit 1
		;;
esac

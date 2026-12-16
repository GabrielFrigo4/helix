---
name: universal-helix
description: >-
    ATIVE ao manter, auditar ou validar o repositório Editor/Helix: editar config.toml,
    config-tty.toml ou languages.toml, ajustar servidores LSP, checar simetria de atalhos
    e cursor PTY/TTY ou executar testes sintáticos TOML.
---

# Universal Helix — Runbook Operacional

Este guia orienta a manutenção, auditoria e validação da configuração TOML do editor modal `Helix`.

## Diretrizes e Baseline

1. **Declarativo e sem plugins externos:** arquivos TOML puros (`config.toml`, `config-tty.toml`, `languages.toml`) com LSP e Tree-sitter nativos.
2. **Separação de papéis:** `config.toml` guarda preferências gerais, tema (`dark_plus`), cursor e atalhos; `languages.toml` define indentação e servidores LSP por extensão.
3. **Clone soberano:** `${HOME}/.config/helix` (UNIX/MSYS2) ou `%APPDATA%\helix` (Windows), sem symlinks manuais.
4. **Cursor e atalhos (PTY vs. raw TTY):**
    - **PTY gráfico:** `[editor.cursor-shape]` (`normal = "block"`, `insert = "bar"`, `select = "underline"`) via DECSCUSR e tema 24-bit `dark_plus` com scopes `ui.cursor.*` sem inversão.
    - **Raw TTY (16 cores):** o wrapper `hx()` no `Universal Shell` comuta para `config-tty.toml` com tema `term16_dark` (`true-color = false`), restaurando o cursor via `_restore_tty_cursor`.
    - **Simetria de atalhos:** `A-]` alterna janelas (`rotate_view`), `C-\` e `A-[` abrem o seletor local, `C-p`/`C-f` abrem `file_picker`, `C-b` abre `buffer_picker` e `C-g` abre `global_search`.

## 1. Validação Sintática TOML

```sh
make test
./helix.sh test
python3 -B -c "import tomllib; tomllib.loads(open('config.toml').read()); tomllib.loads(open('languages.toml').read()); print('TOML OK')"
```

A análise sintática deve passar com zero erros; aspas não balanceadas ou tipos inválidos impedem o carregamento do Helix.

## 2. Diagnóstico do Ambiente e LSPs

```sh
./helix.sh doctor
hx --health
hx --health c
hx --health python
```

## 3. Sincronização e Deploy

```sh
make uped
make install
git clone "https://github.com/GabrielFrigo4/helix.git" "${HOME}/.config/helix"
```

## Links de Referência

- [Helix Official Website](https://helix-editor.com/) | [Documentation](https://docs.helix-editor.com/) | [Configuration](https://docs.helix-editor.com/configuration.html) | [Languages](https://docs.helix-editor.com/languages.html)

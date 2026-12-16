---
description: Regras de engenharia, portabilidade TOML, paridade raw TTY e validação para a configuração do Helix.
globs: "**/*"
always_on: true
---

# Helix — Regras de Engenharia

Diretrizes de desenvolvimento para a configuração modular do editor Helix (`${HOME}/.config/helix`).

## Invariantes de Configuração TOML

1. **Portabilidade multi-SO:** opções em `config.toml` devem operar de forma consistente em Linux, FreeBSD, OpenBSD, NetBSD, illumos, macOS e Windows.
2. **Paridade raw TTY (16 cores):** mantenha `config-tty.toml` sincronizado com `config.toml` para atalhos e edição, preservando `true-color = false` e tema `term16_dark`.
3. **Indentações declarativas:** `languages.toml` segue a convenção de indentação de cada linguagem (tabs ou espaços).
4. **Comentários em 3 camadas:** topo com 64 `-` (`# ----...`), seções com 32 `=` (`### ====...`) e subseções com 32 `-` (`### ----...`). Não inclua comentários narrativos inline.
5. **Resiliência de LSP:** não habilite opções que travem a interface quando servidores de linguagem estiverem ausentes no host.
6. **Validação:** antes de concluir, valide TOML via `make test`, `./helix.sh test` (ou `tomllib`) e `git diff --check`.

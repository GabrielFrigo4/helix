# 🧬 Universal Helix Configuration

> Configuração declarativa, minimalista e ergonômica para o editor modal Helix.

[![Environment](https://img.shields.io/badge/🏛️_Environment-Hub-blue)](https://github.com/GabrielFrigo4/environment)
[![Helix](https://img.shields.io/badge/Helix-Modal_Editor-black?logo=helix&logoColor=white)](https://helix-editor.com/)
[![TOML](https://img.shields.io/badge/Format-TOML_1.0-orange?logo=toml&logoColor=white)](config.toml)
[![License](https://img.shields.io/badge/License-MIT-green?logo=open-source-initiative&logoColor=white)](LICENSE)
[![Roadmap](https://img.shields.io/badge/🗺️_Roadmap-TODO.md-teal)](TODO.md)
[![Contributing](https://img.shields.io/badge/🤝_Contributing-CONTRIBUTING.md-orange)](CONTRIBUTING.md)

---

## 🧭 Visão Geral

Este repositório contém a configuração oficial do **Helix** de Gabriel Frigo, integrando a **Suíte de Editores** do [Universal Environment](https://github.com/GabrielFrigo4/environment). A configuração foca em:

- **Ergonomia Modal & Simetria Tri-Modal:** Em PTYs gráficos, formas declarativas (`bar`, `block`, `underline`) com alpha-blending monocromático calibrado (`100%`, `92%`, `68%`). Em Raw TTY (16 cores), comutação automática via wrapper `hx` para `config-tty.toml` (`term16_dark`, `true-color = false`, cursor sólido em software com tons 16-cores imune a inversões).
- **Temas dark_plus & term16_dark:** Contraste visual equilibrado em PTY 24-bit e paleta ANSI de 16 cores calibrada para consoles puros de kernel (FreeBSD `vt(4)` e Linux VT).
- **Tipografia Homologada:** Projetado e calibrado para **`JetBrainsMono Nerd Font`** (versão 3.x+), garantindo renderização nítida de statusline, seleções múltiplas e diagnósticos de código.
- **Formatação Granular de Linguagens:** Indentação padronizada por tabs e espaços em `languages.toml`.
- **Zero Config Bloat:** Dependência zero de plugins externos, aproveitando o LSP e tree-sitter nativos do Helix.

---

## 📁 Catálogo da Estrutura

| Arquivo                              | Descrição                                                               |
| :----------------------------------- | :---------------------------------------------------------------------- |
| [`TODO.md`](TODO.md)                 | Roadmap estratégico, matriz de status e backlog de evolução             |
| [`CONTRIBUTING.md`](CONTRIBUTING.md) | Guia de contribuição, configuração de ganchos Git e quality gates       |
| [`helix.sh`](helix.sh)               | Interface unificada de componente (CLI para test, doctor, update)       |
| [`config.toml`](config.toml)         | Configuração principal do editor para PTY/GUI 24-bit, cursor e atalhos  |
| [`config-tty.toml`](config-tty.toml) | Configuração de console Raw TTY gerada de `config.toml` (`sync-config`) |
| [`sync-config.py`](sync-config.py)   | Gerador e validador de paridade `config.toml` -> `config-tty.toml`      |
| [`themes/`](themes/)                 | Temas calibrados (`dark_plus.toml` e `term16_dark.toml`) sem inversão   |
| [`languages.toml`](languages.toml)   | Definição de indentação e servidores por linguagem                      |
| [`AGENTS.md`](AGENTS.md)             | Briefing arquitetural para agentes de inteligência artificial           |
| [`PRINCIPLES.md`](PRINCIPLES.md)     | Os 22 Princípios de Engenharia UNIX + Clean Code                        |
| [`ENVIRONMENT.md`](ENVIRONMENT.md)   | Manifesto do ecossistema Universal Environment                          |

---

## 🚀 Instalação e Uso Rápido

### Opção A — Modo Versionado (Recomendado para Manutenção)

Clona o repositório diretamente no destino canônico com controle de versão Git ativo, permitindo atualizações automáticas contínuas via `uped` ou `git pull`.

#### 🐧 Unix (Linux, FreeBSD, OpenBSD, NetBSD, macOS)

```sh
git clone "https://github.com/GabrielFrigo4/helix.git" "${HOME}/.config/helix"
```

#### 🪟 Windows (PowerShell Nativo)

```powershell
git clone "https://github.com/GabrielFrigo4/helix.git" "$env:APPDATA\helix"
```

#### 🪟 Windows (MSYS2 / Git Bash)

```sh
git clone "https://github.com/GabrielFrigo4/helix.git" "${HOME}/.config/helix"
```

---

### Opção B — Modo Standalone Limpo (Zero-Bloat / Produção)

> [!TIP]
> **Filosofia Zero-Bloat:** Ideal para servidores, contêineres ou computadores de terceiros onde o controle de versão Git e artefatos de desenvolvimento não são necessários. Clona a árvore rasa (`--depth=1`) e remove metadados (`.git*`, `.agents`, `*.md`), deixando apenas a configuração estritamente executável.

#### 🐧 Unix (Linux, FreeBSD, OpenBSD, NetBSD, macOS & MSYS2)

```sh
git clone --depth=1 "https://github.com/GabrielFrigo4/helix.git" "${HOME}/.config/helix" && \
  rm -rf "${HOME}/.config/helix/.git"* "${HOME}/.config/helix/.agents" "${HOME}/.config/helix/"*.md
```

#### 🪟 Windows (PowerShell)

```powershell
git clone --depth=1 "https://github.com/GabrielFrigo4/helix.git" "$env:APPDATA\helix"
Remove-Item -Recurse -Force "$env:APPDATA\helix\.git*", "$env:APPDATA\helix\.agents", "$env:APPDATA\helix\*.md" -ErrorAction SilentlyContinue
```

---

### ⚙️ Integração com o Universal Environment

Quando operado a partir do [Universal Environment](https://github.com/GabrielFrigo4/environment):

Atualizar a suíte de editores com o upstream:

```sh
make uped
```

Implantar o repositório no destino canônico (~/.config/helix):

```sh
make deploy
```

---

### 🩺 Validação e Saúde

Verificar diagnóstico completo do Helix:

```sh
hx --health
```

---

## 🚀 Setup do Projeto & Ganchos Git

Para configurar o ambiente de desenvolvimento local, ativar os quality gates automáticos e validar a integridade do repositório:

```sh
make hooks   # Configura .githooks e permissões canônicas
make test    # Valida sintaxe TOML (config.toml, languages.toml)
make ci      # Bateria completa de validação local
```

> 🤝 **Instruções Detalhadas:** Consulte o [CONTRIBUTING.md](CONTRIBUTING.md) para convenções de commits, especificações de configuração TOML e quality gates.

---

## 🌐 Plataformas Suportadas (Out-of-the-Box)

- **7 SOs Cidadãos de Primeira Classe:** `Linux`, `FreeBSD`, `Windows`, `macOS`, `OpenBSD`, `NetBSD` e `illumos` — projetado para operar _out-of-the-box_ imediatamente após `git clone`.

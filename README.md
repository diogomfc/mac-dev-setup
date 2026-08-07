# 🚀 Setup Dev Fullstack & IA Automatizado (macOS / Mac Mini)

Este repositório contém o script de automação e as configurações essenciais para preparar um ambiente de desenvolvimento **Fullstack (Frontend, Backend e Mobile)** e **Estudo/Desenvolvimento em Inteligência Artificial** no macOS (otimizado para processadores Apple Silicon como o **Mac Mini**).

---

## 📂 Estrutura do Projeto

```text
mac-dev-setup/
├── Brewfile              # Declaração reproduzível de pacotes CLI, runtimes e apps GUI
├── setup.sh              # Script de automação executável
├── config/
│   ├── zshrc_custom.zsh  # Configurações do Zsh, plugins, autocompletar e atalhos
│   └── starship.toml     # Tema e layout minimalista do prompt Starship
└── README.md             # Guia completo explicativo de cada ferramenta
```

---

## 🛠️ Guia Detalhado das Ferramentas Escolhidas

### 1. Terminal & Shell Inteligente
* **[Ghostty](https://ghostty.org/)** e **[Warp](https://www.warp.dev/)**:
  * *Ghostty:* Terminal nativo compilado em Zig, ultra rápido, leve e com consumo mínimo de recursos.
  * *Warp:* Terminal moderno com interface em blocos, navegação por mouse/teclado aprimorada e sugestões nativas com IA.
* **[Starship Prompt](https://starship.rs/)**:
  * Prompt de terminal minimalista, rápido e personalizável. Exibe a branch do Git, status de modificação, versão do Node, Python e estado do Docker no topo do terminal.
* **[zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)**:
  * Oferece auto-sugestões em tempo real baseadas no seu histórico de comandos (aperte a seta para a direita `→` para aceitar a sugestão).
* **[zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)**:
  * Destaca comandos válidos em verde e erros em vermelho enquanto você digita no terminal.
* **[Zoxide (`z`)](https://github.com/ajeetdsouza/zoxide)**:
  * Substituto inteligente do comando `cd`. Ele aprende quais pastas você mais frequenta. Em vez de `cd ~/Developer/projects/meu-app`, basta digitar `z meu-app`.
* **[fzf](https://github.com/junegunn/fzf)**:
  * Busca fuzzy interativa. Permite buscar histórico de comandos (`Ctrl + R`) e arquivos rapidamente no terminal.
* **[eza](https://github.com/eza-community/eza)** & **[bat](https://github.com/sharkdp/bat)**:
  * Substituto moderno do `ls` com suporte a ícones, cores e colunas de status do Git.
  * Substituto do `cat` com destaque de sintaxe e números de linha.

---

### 2. Fullstack Runtimes & Gerenciamento de Dependências
* **[fnm (Fast Node Manager)](https://github.com/Schniz/fnm)**:
  * Gerenciador de versões do Node.js escrito em Rust. Ultrarrápido, alterna a versão do Node automaticamente ao entrar em diretórios com `.nvmrc`.
* **[pnpm](https://pnpm.io/)** & **[Bun](https://bun.sh/)**:
  * *pnpm:* Gerenciador de pacotes rápido que economiza gigabytes de espaço em disco compartilhando pacotes entre repositórios localmente.
  * *Bun:* Runtime e bundler JavaScript/TypeScript de baixíssima latência.
* **[uv (Astral)](https://github.com/astral-sh/uv)**:
  * O gerenciador de pacotes e ambientes virtuais Python mais rápido do ecossistema. Essencial para instalar bibliotecas de IA e ML (como PyTorch, Hugging Face `transformers`, LangChain) em frações de segundo.
* **[CocoaPods](https://cocoapods.org/)**:
  * Necessário para gerenciar dependências nativas no desenvolvimento Mobile iOS (React Native / Flutter / Swift).

---

### 3. Inteligência Artificial & LLMs Locais no Mac Mini
* **[Ollama](https://ollama.com/)**:
  * Permite rodar modelos de linguagem (LLMs) de código aberto como **Llama 3**, **DeepSeek-R1**, **Qwen** e **Mistral** diretamente no chip Apple Silicon do seu Mac Mini com aceleração de GPU unificada e 100% de privacidade local.

---

### 4. Containers & Virtualização
* **[OrbStack](https://orbstack.dev/)**:
  * Substituto moderno, leve e incrivelmente rápido para o Docker Desktop no macOS. Inicia containers em menos de 2 segundos e reduz drasticamente o uso de bateria, RAM e CPU do Mac.

---

### 5. IDEs, Editores & Ferramentas GUI
* **Antigravity IDE**: Sua IDE principal no momento para desenvolvimento integrado.
* **[VS Code](https://code.visualstudio.com/)** & **[Cursor](https://www.cursor.com/)**:
  * Pré-instalados e prontos para quando você desejar utilizar ou alternar entre editores de mercado assistidos por IA.
* **[TablePlus](https://tableplus.com/)**:
  * GUI nativa, rápida e elegante para gerenciar bancos de dados (Postgres, MySQL, Redis, SQLite, MongoDB).
* **[Bruno](https://www.usebruno.com/)**:
  * Cliente de API (REST/GraphQL) open-source e offline-first. Armazena coleções em arquivos plain-text diretamente na pasta do projeto para commit no Git.
* **[Raycast](https://www.raycast.com/)**:
  * Substitui o Spotlight. Lança apps, gerencia histórico de transferência (clipboard), controla janelas por teclado, pesquisa DevDocs e executa atalhos rápidos.
* **[Shottr](https://shottr.cc/)**:
  * Utilitário leve de captura de tela com anotações, medição de pixels e captura de rolagem.

### 6. Extensões Essenciais Recomendadas para a IDE (VS Code / Cursor / Antigravity)
* **Produtividade & Qualidade de Código:**
  * **ESLint** (`dbaeumer.vscode-eslint`) & **Prettier** (`esbenp.prettier-vscode`): Garantem padronização e formatação automática do código JS/TS ao salvar.
  * **Error Lens** (`usernamehw.errorlens`): Exibe mensagens de erro e avisos destacados diretamente no final da linha do código.
  * **GitLens** (`eamodio.gitlens`): Mostra quem alterou cada linha, histórico de commits e visualização gráfica de branches.
  * **Auto Rename Tag** (`formulahendry.auto-rename-tag`) & **Auto Close Tag** (`formulahendry.auto-close-tag`): Fecha e renomeia tags HTML/JSX automaticamente.
* **Frontend & Backend (Fullstack):**
  * **Tailwind CSS IntelliSense** (`bradlc.vscode-tailwindcss`): Autocomplete e preview visual das cores/classes do Tailwind.
  * **ES7+ React/Redux/React-Native snippets** (`dsznajder.es7-react-js-snippets`): Atalhos rápidos para criar componentes React (`rfce`, `nfn`, etc.).
  * **Python** (`ms-python.python`): Suporte nativo para desenvolvimento backend e IA em Python.
  * **Docker** (`ms-azuretools.vscode-docker`): Gerenciador visual de containers, imagens e volumes.
* **Aparência & Ícones:**
  * **Material Icon Theme** (`pkief.material-icon-theme`): Ícones bonitos para cada tipo de arquivo e pasta na árvore do projeto.
  * **Catppuccin Mocha** (`catppuccin.catppuccin-vsc`): Tema escuro elegante em sintonia com o terminal Ghostty.

### 7. Ferramentas Modernas de Qualidade, Segurança e ORMs
* **[Gitleaks](https://github.com/gitleaks/gitleaks)**: Previne o vazamento acidental de chaves de API e senhas antes do commit.
* **[Biome JS](https://biomejs.dev/)**: Formatação e linting ultra-rápidos em Rust.
* **[Dotenvx](https://dotenvx.com/)**: Encriptação e gerenciamento seguro de arquivos `.env`.
* **ORMs recomendados:** **Drizzle ORM** (para novos projetos ultrafast em TypeScript) + **Prisma ORM** (para projetos já existentes).

---

## 🚀 Automação Git & Como Subir este Repositório para o GitHub

O arquivo `zshrc_custom.zsh` inclui comandos poderosos para agilizar seu fluxo Git:

### 1. Criar um repositório no GitHub em 1 único comando (`repo-create`):
```bash
# Na pasta do seu projeto, execute:
repo-create meu-novo-projeto public   # ou private
```

### 2. Commit Rápido + Push (`gqc`):
```bash
gqc "feat: adicionado nova funcionalidade"
```

### 3. Subir este projeto (`mac-dev-setup`) para o seu GitHub:

Para salvar este script de setup no seu próprio GitHub e rodar em qualquer Mac futuro:

1. **Faça login no GitHub CLI (apenas uma vez):**
   ```bash
   gh auth login
   ```
2. **Crie e envie este repositório para o GitHub:**
   ```bash
   cd /Users/diogosilva/.gemini/antigravity-ide/scratch/mac-dev-setup
   gh repo create mac-dev-setup --public --source=. --remote=origin --push
   ```

---

## ⚡ Como Executar o Setup Automatizado em Qualquer Mac

```bash
# 1. Clocar seu repositório no novo Mac
gh repo clone mac-dev-setup
cd mac-dev-setup

# 2. Executar o script de instalação
./setup.sh
```

---

## 🎯 Pós-Instalação e Atalhos Criados

Após o término da execução do script:

1. **Recarregue a sessão do terminal:**
   ```bash
   source ~/.zshrc
   ```

2. **Testar os Atalhos de Navegação Rápida:**
   * `dev` -> Acessa `~/Developer/projects`
   * `ai` -> Acessa `~/Developer/ai-experiments`
   * `personal` -> Acessa `~/Developer/personal`
   * `z <nome-da-pasta>` -> Pula direto para a pasta desejada em qualquer lugar.

3. **Rodar seu primeiro modelo de IA local no Mac Mini:**
   ```bash
   ollama run llama3.2
   ```

4. **Configurar o Raycast:**
   * Abra o aplicativo Raycast.
   * Nas configurações do macOS (*Ajustes do Sistema > Teclado > Atalhos de Teclado > Spotlight*), desative o `Cmd + Espaço` padrão e atribua o `Cmd + Espaço` ao Raycast.

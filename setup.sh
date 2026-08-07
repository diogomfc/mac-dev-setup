#!/usr/bin/env bash

# ==============================================================================
# Setup Automatizado de Ambiente Dev Fullstack + IA para macOS (Mac Mini)
# ==============================================================================

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}====================================================${NC}"
echo -e "${BLUE}🚀 Iniciando Setup Dev Fullstack & IA no Mac Mini...${NC}"
echo -e "${BLUE}====================================================${NC}"

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# 1. Criar estrutura de diretórios organizada
echo -e "\n${YELLOW}📁 Criando estrutura de pastas de desenvolvimento em ~/Developer...${NC}"
mkdir -p ~/Developer/projects
mkdir -p ~/Developer/personal
mkdir -p ~/Developer/ai-experiments
mkdir -p ~/Developer/work
mkdir -p ~/.config/ghostty
mkdir -p "$HOME/Library/Application Support/Code/User"
mkdir -p "$HOME/Library/Application Support/Cursor/User"
echo -e "${GREEN}✓ Pastas criadas com sucesso!${NC}"

# 2. Garantir Homebrew no PATH e verificar instalação
if [ -f "/opt/homebrew/bin/brew" ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -f "/usr/local/bin/brew" ]; then
    eval "$(/usr/local/bin/brew shellenv)"
fi

if ! command -v brew &> /dev/null; then
    echo -e "\n${YELLOW}🍺 Homebrew não encontrado. Instalando Homebrew...${NC}"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
else
    echo -e "\n${GREEN}✓ Homebrew já está instalado!${NC}"
fi

# 3. Executar o Brewfile
echo -e "\n${YELLOW}📦 Instalando pacotes CLI, Runtimes, Fontes e Casks do Brewfile...${NC}"
cd "$SCRIPT_DIR"
brew update
brew bundle --file=Brewfile || echo -e "${YELLOW}⚠️ Alguns pacotes podem ter avisos, continuando setup...${NC}"

# 4. Configurar Starship Prompt & Ghostty
echo -e "\n${YELLOW}🎨 Configurando o Starship Prompt e Ghostty Terminal...${NC}"
cp "$SCRIPT_DIR/config/starship.toml" ~/.config/starship.toml
cp "$SCRIPT_DIR/config/ghostty.config" ~/.config/ghostty/config
echo -e "${GREEN}✓ Configurações de Starship e Ghostty aplicadas!${NC}"

# 5. Configurar Fontes e Preferências nas IDEs (VS Code / Cursor / Antigravity IDE)
echo -e "\n${YELLOW}⚙️ Aplicando fontes e preferências de IDE (settings.json)...${NC}"
mkdir -p "$HOME/Library/Application Support/Antigravity IDE/User"
cp "$SCRIPT_DIR/config/vscode_settings.json" "$HOME/Library/Application Support/Code/User/settings.json"
cp "$SCRIPT_DIR/config/vscode_settings.json" "$HOME/Library/Application Support/Cursor/User/settings.json"
cp "$SCRIPT_DIR/config/vscode_settings.json" "$HOME/Library/Application Support/Antigravity IDE/User/settings.json"
echo -e "${GREEN}✓ Configurações de fontes (JetBrains Mono) aplicadas ao VS Code, Cursor e Antigravity IDE!${NC}"

# 6. Injetar zshrc_custom no ~/.zshrc se não existir
ZSHRC="$HOME/.zshrc"
CUSTOM_ZSH_PATH="$SCRIPT_DIR/config/zshrc_custom.zsh"
MARKER="# --- Fullstack & AI Setup Custom Config ---"

if grep -q "$MARKER" "$ZSHRC" 2>/dev/null; then
    echo -e "\n${GREEN}✓ Configurações customizadas do Zsh já estão vinculadas em ~/.zshrc${NC}"
else
    echo -e "\n${YELLOW}⚙️ Vinculando zshrc_custom.zsh ao seu ~/.zshrc...${NC}"
    echo "" >> "$ZSHRC"
    echo "$MARKER" >> "$ZSHRC"
    echo "[ -f \"$CUSTOM_ZSH_PATH\" ] && source \"$CUSTOM_ZSH_PATH\"" >> "$ZSHRC"
    echo -e "${GREEN}✓ Injetado com sucesso no ~/.zshrc${NC}"
fi

# 7. Instalar versão LTS do Node.js via fnm
if command -v fnm &> /dev/null; then
    echo -e "\n${YELLOW}⬢ Instalando Node.js (LTS) via fnm...${NC}"
    eval "$(fnm env --use-on-cd)"
    fnm install --lts
    fnm default lts-latest
    echo -e "${GREEN}✓ Node.js LTS instalado e definido como padrão!${NC}"
fi

# 8. Instalar Extensões Úteis de Dev para VS Code / Cursor / Antigravity IDE
EXTENSIONS=(
    "dbaeumer.vscode-eslint"
    "esbenp.prettier-vscode"
    "usernamehw.errorlens"
    "eamodio.gitlens"
    "formulahendry.auto-rename-tag"
    "formulahendry.auto-close-tag"
    "bradlc.vscode-tailwindcss"
    "dsznajder.es7-react-js-snippets"
    "ms-python.python"
    "ms-azuretools.vscode-docker"
    "pkief.material-icon-theme"
    "catppuccin.catppuccin-vsc"
)

ANTIGRAVITY_CLI="$HOME/.antigravity-ide/antigravity-ide/bin/antigravity-ide"
if command -v antigravity &> /dev/null || [ -f "$ANTIGRAVITY_CLI" ]; then
    echo -e "\n${YELLOW}🧩 Instalando extensões no Antigravity IDE...${NC}"
    AG_BIN="$(command -v antigravity 2>/dev/null || echo "$ANTIGRAVITY_CLI")"
    for ext in "${EXTENSIONS[@]}"; do
        "$AG_BIN" --install-extension "$ext" --force 2>/dev/null || true
    done
    echo -e "${GREEN}✓ Extensões do Antigravity IDE instaladas!${NC}"
fi

if command -v code &> /dev/null; then
    echo -e "\n${YELLOW}🧩 Instalando extensões no VS Code...${NC}"
    for ext in "${EXTENSIONS[@]}"; do
        code --install-extension "$ext" --force 2>/dev/null || true
    done
    echo -e "${GREEN}✓ Extensões do VS Code instaladas!${NC}"
fi

if command -v cursor &> /dev/null; then
    echo -e "\n${YELLOW}🧩 Instalando extensões no Cursor...${NC}"
    for ext in "${EXTENSIONS[@]}"; do
        cursor --install-extension "$ext" --force 2>/dev/null || true
    done
    echo -e "${GREEN}✓ Extensões do Cursor instaladas!${NC}"
fi

echo -e "\n${BLUE}====================================================${NC}"
echo -e "${GREEN}🎉 Setup concluído com sucesso!${NC}"
echo -e "${BLUE}====================================================${NC}"
echo -e "Próximos passos recomendados:"
echo -e " 1. Recarregue seu terminal rodando: ${YELLOW}source ~/.zshrc${NC}"
echo -e " 2. Abra o app ${YELLOW}Ghostty${NC} ou ${YELLOW}Warp${NC} como seu novo terminal principal."
echo -e " 3. Abra o app ${YELLOW}Raycast${NC} para configurar o atalho (Cmd + Espaço)."
echo -e " 4. Para iniciar modelos de IA no Mac Mini, rode: ${YELLOW}ollama run llama3.2${NC}"
echo -e " 5. Consulte o ${YELLOW}README.md${NC} para entender em detalhes cada ferramenta!"

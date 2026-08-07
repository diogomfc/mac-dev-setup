# ==============================================================================
# Configurações de Shell Customizadas (Fullstack & AI Setup)
# ==============================================================================

# --- Histórico ---
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY          # Compartilha histórico entre abas do terminal
setopt HIST_IGNORE_DUPS       # Ignora comandos duplicados consecutivos
setopt HIST_IGNORE_SPACE      # Comandos iniciados com espaço não vão para o histórico

# --- Inicialização do Starship Prompt ---
if command -v starship &> /dev/null; then
  eval "$(starship init zsh)"
fi

# --- Inicialização do Zoxide (Substituto inteligente do `cd`) ---
if command -v zoxide &> /dev/null; then
  eval "$(zoxide init zsh)"
fi

# --- Inicialização do FNM (Fast Node Manager) ---
if command -v fnm &> /dev/null; then
  eval "$(fnm env --use-on-cd)"
fi

# --- Inicialização do fzf (Fuzzy Finder) ---
if [ -f ~/.fzf.zsh ]; then
  source ~/.fzf.zsh
elif command -v fzf &> /dev/null; then
  source <(fzf --zsh 2>/dev/null)
fi

# --- Homebrew Plugins (Auto-suggestions e Syntax Highlighting) ---
HOMEBREW_PREFIX="$(brew --prefix 2>/dev/null || echo '/opt/homebrew')"

if [ -f "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]; then
  source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi

if [ -f "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
  source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# --- Aliases Úteis para Produtividade ---

# Substituto do `ls` usando `eza`
if command -v eza &> /dev/null; then
  alias ls="eza --icons --group-directories-first"
  alias ll="eza -la --icons --group-directories-first"
  alias lt="eza --tree --level=2 --icons"
fi

# Substituto do `cat` usando `bat`
if command -v bat &> /dev/null; then
  alias cat="bat --paging=never"
fi

# Navegação Rápida
alias dev="cd ~/Developer/projects"
alias personal="cd ~/Developer/personal"
alias ai="cd ~/Developer/ai-experiments"
alias work="cd ~/Developer/work"

# --- Automações Git & GitHub CLI ---
alias g="git"
alias gs="git status"
alias gl="git log --oneline --graph --decorate"
alias gpl="git pull"
alias gps="git push"

# Quick Commit: Adiciona tudo, comita com mensagem e faz push em 1 atalho
gqc() {
  if [ -z "$1" ]; then
    echo "Uso: gqc \"sua mensagem de commit\""
  else
    git add . && git commit -m "$1" && git push
  fi
}

# Criar Repositório no GitHub instantaneamente (repo-create meu-projeto [public|private])
repo-create() {
  local repo_name="$1"
  local visibility="${2:-public}"

  if [ -z "$repo_name" ]; then
    echo "Uso: repo-create <nome-do-repositorio> [public|private]"
    return 1
  fi

  if [ ! -d ".git" ]; then
    git init
    git branch -M main
  fi

  git add .
  git commit -m "feat: initial commit" 2>/dev/null || true

  echo "🚀 Criando repositório $repo_name no GitHub ($visibility)..."
  gh repo create "$repo_name" --"$visibility" --source=. --remote=origin --push
}

# Ollama / IA Local
alias ai-run="ollama run"

# --- Gerenciamento de Bancos de Dados Locais ---
alias db-up="docker compose -f ~/Developer/databases/docker-compose.yml up -d"
alias db-down="docker compose -f ~/Developer/databases/docker-compose.yml down"
alias db-logs="docker logs -f local_postgres"
alias db-psql="docker exec -it local_postgres psql -U postgres -d devdb"

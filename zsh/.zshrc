# =========================================================
# ZSHRC
# Lives at ~/.config/zsh/.zshrc, symlinked from ~/.zshrc
#
# Load order matters in the plugin section at the bottom —
# read the comments there before rearranging.
# =========================================================

setopt NO_CASE_GLOB
setopt EXTENDED_GLOB

# History behaviour
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE      # a leading space keeps a command out of history
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY            # expand !! and confirm before running
setopt SHARE_HISTORY          # append as you go and read other shells' commands

# Directory navigation
setopt AUTO_CD                # `nvim/` instead of `cd nvim/`
setopt AUTO_PUSHD             # every cd pushes onto the dir stack
setopt PUSHD_IGNORE_DUPS
setopt PUSHD_SILENT

setopt INTERACTIVE_COMMENTS   # allow # comments when typing commands

# Emacs-style line editing. Must come before any plugin binds a key:
# EDITOR=nvim makes zsh start in vi mode, and bindings made there are
# lost on switching.
bindkey -e

# -------------------------
# Paths
#
# Earlier entries win, so Homebrew's tools beat the macOS copies.
# typeset -U drops duplicates; (N-/) drops directories that don't exist.
# -------------------------
export SCRIPTS="$HOME/.config/scripts"

# Homebrew's prefix differs by machine: Apple Silicon, Intel, Linux.
# Probed because `brew --prefix` would cost a subprocess per shell.
if [[ -z ${HOMEBREW_PREFIX:-} ]]; then
  for _p in /opt/homebrew /usr/local /home/linuxbrew/.linuxbrew; do
    if [[ -x $_p/bin/brew ]]; then
      export HOMEBREW_PREFIX=$_p
      break
    fi
  done
  unset _p
fi

path=(
  $HOME/bin
  # claude, uv, pipx
  $HOME/.local/bin
  $SCRIPTS
  ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/bin}
  ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/sbin}
  /usr/local/bin
  $path
)

typeset -U path
path=($^path(N-/))
export PATH

# -------------------------
# History config
# -------------------------
export HISTFILE="$HOME/.zsh_history"
export HISTSIZE=50000
export SAVEHIST=50000

# -------------------------
# Editor
# -------------------------
export EDITOR="nvim"
export VISUAL="nvim"

# k9s ignores XDG on macOS; keep its config in this repo.
export K9S_CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/k8s/k9s"

# =========================================================
# Theme
#
# theme/palettes/<name>.sh holds the THEME_* colours; theme/current names
# the active one. Sourced before bat and fzf below, which read them.
# =========================================================
export THEME_CONFIG="$HOME/.config/theme"

_load_theme() {
  local name='' f
  # current.shell (from `theme <name> shell`) overrides theme/current.
  for f in "$THEME_CONFIG/current.shell" "$THEME_CONFIG/current"; do
    if [[ -r $f ]]; then
      name=${"$(<"$f")"//[[:space:]]/}
      [[ -n $name ]] && break
    fi
  done
  [[ -z $name ]] && name='tokyonight'

  local palette="$THEME_CONFIG/palettes/$name.sh"
  [[ -r $palette ]] || palette="$THEME_CONFIG/palettes/tokyonight.sh"
  [[ -r $palette ]] && source "$palette"
}
_load_theme

# -------------------------
# Less / bat paging
# -------------------------
export LESS="-R --mouse --wheel-lines=3"
export LESSOPEN="| bat --paging=never --style=plain %s"
export BAT_THEME="${THEME_BAT:-ansi}"
export MANPAGER="sh -c 'col -bx | bat -l man -p'"   # syntax-highlighted man pages
export MANROFFOPT="-c"

# =========================================================
# Completion system
# =========================================================
autoload -Uz compinit

# Load the completion cache as-is; this is the single biggest zsh startup
# win. Rebuild it only when it is missing, a day old, or older than a
# completion directory -- brew touches those on install, so a new tool
# completes in the next shell. Deleted first because compinit keeps an
# old dump whose file count happens to match.
_zcompdump="${ZDOTDIR:-$HOME}/.zcompdump"
_stale=($_zcompdump(N.mh+24))
for _d in $fpath; do
  [[ $_d -nt $_zcompdump ]] && _stale+=($_d)
done
if (( $#_stale )); then
  command rm -f "$_zcompdump"
  compinit -d "$_zcompdump"
else
  compinit -C -d "$_zcompdump"
fi
unset _zcompdump _stale _d

zstyle ':completion:*' menu no                      # fzf-tab replaces the menu
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'   # case-insensitive
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '[%d]'

# Preview the directory you're about to cd into, and files you're completing.
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always --icons $realpath'
zstyle ':fzf-tab:complete:z:*' fzf-preview 'eza -1 --color=always --icons $realpath'
zstyle ':fzf-tab:complete:*:*' fzf-preview \
  '[[ -d $realpath ]] && eza -1 --color=always --icons $realpath || bat --color=always --style=plain --line-range=:50 $realpath 2>/dev/null'
zstyle ':fzf-tab:*' fzf-flags --height=60% --layout=reverse --border=rounded
zstyle ':fzf-tab:*' switch-group ',' '.'

# =========================================================
# Aliases
# =========================================================

# --- eza: ls with icons, colour and git status ---
if command -v eza &>/dev/null; then
  alias ls='eza --icons --group-directories-first'
  alias ll='eza -lah --icons --group-directories-first --git --time-style=relative'
  alias la='eza -a  --icons --group-directories-first'
  alias l='eza -1   --icons --group-directories-first'
  alias lt='eza --tree --level=2 --icons --group-directories-first'
  alias ltt='eza --tree --level=3 --icons --group-directories-first'
  # llg, not lg: lg is lazygit (git/aliases.sh)
  alias llg='eza -lah --icons --git --git-ignore --group-directories-first'
else
  alias ls='ls -G'
  alias ll='ls -lahG'
  alias la='ls -AG'
  alias l='ls -CFG'
fi

alias cl='clear'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Safer defaults
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# Editor muscle memory
alias vi='nvim'
alias vim='nvim'
alias v='nvim'

# Config shortcuts
alias zshrc='nvim ~/.config/zsh/.zshrc'
alias zreload='exec zsh'
alias nvimrc='nvim ~/.config/nvim/init.lua'

# -------------------------
# Git / Docker / K8s aliases
# -------------------------
[ -f ~/.config/k8s/aliases.sh ] && source ~/.config/k8s/aliases.sh
[ -f ~/.config/docker/aliases.sh ] && source ~/.config/docker/aliases.sh
[ -f ~/.config/git/aliases.sh ] && source ~/.config/git/aliases.sh

# -------------------------
# Command cheatsheets
# -------------------------
# The live ones (git-commands, tmux-commands, ...) are in scripts/. Don't
# alias those names: an alias would shadow the script.
alias k8s-commands='kube-commands'
alias docker-commands='bat ~/.config/command-cheatsheets/docker.md'
alias zsh-commands='bat ~/.config/command-cheatsheets/zsh.md'
alias vim-commands='bat ~/.config/command-cheatsheets/vim.md'
alias theme-commands='bat ~/.config/command-cheatsheets/theme.md'

# =========================================================
# Functions
# =========================================================

# mkdir + cd
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# Jump to git repo root
cdr() {
  local root
  root=$(git rev-parse --show-toplevel 2>/dev/null) && cd "$root" || echo "Not in a git repo"
}

# Show active listening ports
ports() {
  lsof -iTCP -sTCP:LISTEN -P
}

# Kill process by port
killport() {
  lsof -ti tcp:"$1" | xargs kill -9
}

# Fuzzy-find a file and open it in nvim
fv() {
  local file
  file=$(fzf --preview 'bat --color=always --style=numbers {}' --height=80% --layout=reverse --border=rounded) \
    && [ -n "$file" ] && nvim "$file"
}

# Fuzzy-switch git branch
fbr() {
  local branch
  branch=$(git branch --all | grep -v HEAD | sed 's/^[* ] //;s#remotes/origin/##' | sort -u \
    | fzf --height=40% --layout=reverse --border=rounded) \
    && [ -n "$branch" ] && git checkout "$branch"
}

# -------------------------
# theme — run scripts/theme, then restart the shell if colours changed
# -------------------------
theme() {
  command theme "$@" || return $?

  case "${1:-}" in
    ''|current|list|ls|show|swatch|regen|reload|commands|cheat|cheatsheet|find|search|add|import|remove|rm|-h|--help|help) return 0 ;;
  esac

  exec zsh
}

# -------------------------
# tmux theme ... — status line styles (scripts/tmux-theme)
# -------------------------
tmux() {
  if [[ ${1:-} == theme || ${1:-} == themes ]]; then
    shift
    command tmux-theme "$@"
  else
    command tmux "$@"
  fi
}

# -------------------------
# prompt NAME — switch to a starship preset; `prompt reset` for our own.
# Saved in starship-preset.toml (untracked). See starship-commands.
# -------------------------
prompt() {
  local file="$HOME/.config/starship-preset.toml" preset
  case "${1:-}" in
    '') starship-commands ;;
    reset)
      command rm -f "$file"
      exec zsh ;;
    *)
      preset=$(starship preset "$1") || return 1
      print -r -- "# preset: $1"$'\n'"$preset" >| "$file"
      export STARSHIP_CONFIG="$file" ;;
  esac
}

# -------------------------
# Docker / K8s helpers
# -------------------------
dkclean() {   # no -f, so docker lists what goes and asks first
  docker system prune -a --volumes
}

kctxp() {
  kubectl config current-context
}

# -------------------------
# tmux auto-attach (remote-friendly)
# -------------------------
if command -v tmux &>/dev/null; then
  if [[ -z "$TMUX" && -n "$SSH_CONNECTION" ]]; then
    tmux attach || tmux new
  fi
fi

# =========================================================
# Plugins & integrations
#
# ORDER IS LOAD-BEARING:
#   1. fzf            — defines the widgets fzf-tab builds on
#   2. fzf-tab        — must come after compinit, before autosuggestions
#   3. autosuggestions
#   4. syntax-highlighting — MUST BE LAST, it wraps every preceding widget
# =========================================================

# --- 1. fzf: Ctrl-R history, Ctrl-T files, Alt-C cd ---
if command -v fzf &>/dev/null; then
  # bg:-1 keeps fzf transparent so the terminal's blur shows through.
  export FZF_DEFAULT_OPTS="
    --height=60% --layout=reverse --border=rounded --info=inline
    --color=bg:-1,gutter:-1,bg+:$THEME_BG_HL
    --color=fg:$THEME_FG,fg+:$THEME_BR_WHITE
    --color=hl:$THEME_BR_BLUE,hl+:$THEME_BR_BLUE
    --color=pointer:$THEME_BR_BLUE,spinner:$THEME_BR_BLUE,header:$THEME_BR_BLUE
    --color=info:$THEME_ACCENT,prompt:$THEME_ACCENT
    --color=marker:$THEME_BR_GREEN,border:$THEME_GREY"

  if command -v fd &>/dev/null; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
  fi
  export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:200 {}'"
  export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --color=always --icons {}'"
  export FZF_CTRL_R_OPTS="--preview 'echo {}' --preview-window=down:3:hidden:wrap --bind '?:toggle-preview'"

  # fzf >= 0.48 prints its own integration; older ones ship scripts.
  if _fzf_init=$(fzf --zsh 2>/dev/null); then
    eval "$_fzf_init"
  else
    for _d in $HOMEBREW_PREFIX/opt/fzf/shell /usr/share/doc/fzf/examples ~/.fzf/shell; do
      [[ -f $_d/key-bindings.zsh ]] || continue
      source $_d/key-bindings.zsh
      [[ -f $_d/completion.zsh ]] && source $_d/completion.zsh
      break
    done
    unset _d
  fi
  unset _fzf_init
fi

# --- 2. fzf-tab: fuzzy tab completion with previews ---
[ -f ~/.config/zsh/plugins/fzf-tab/fzf-tab.plugin.zsh ] \
  && source ~/.config/zsh/plugins/fzf-tab/fzf-tab.plugin.zsh

# Source the first file that exists: Homebrew, distro package or git clone.
_source_first() {
  local f
  for f in "$@"; do
    [[ -f $f ]] && { source "$f"; return 0; }
  done
  return 1
}

# --- 3. autosuggestions: ghost text from history, -> to accept ---
if _source_first \
     ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh} \
     /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
     ~/.config/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
then
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=${THEME_GREY:-#565f89}"
  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
  bindkey '^ ' autosuggest-accept        # Ctrl-Space accepts the whole suggestion
fi

# --- 4. zoxide: `z <partial>` jumps to frecent dirs ---
command -v zoxide &>/dev/null && eval "$(zoxide init zsh)"

# --- 4b. mise: per-project node/python/go versions from mise.toml ---
command -v mise &>/dev/null && eval "$(mise activate zsh)"

# --- 5. prompt: starship ---
# First one that exists: a preset picked with `prompt`, our prompt in the
# active theme's colours (generated by `theme`), the tracked source.
if command -v starship &>/dev/null; then
  for _f in ~/.config/starship-{preset,current}.toml ~/.config/starship.toml; do
    [[ -r $_f ]] && { export STARSHIP_CONFIG=$_f; break; }
  done
  unset _f
  eval "$(starship init zsh)"
else
  PROMPT='%F{blue}%~%f %(?.%F{green}.%F{red})❯%f '
fi

# --- 6. syntax highlighting: MUST be the last plugin sourced ---
_source_first \
  ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh} \
  /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
  ~/.config/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# -------------------------
# Key bindings (emacs mode is selected near the top)
# -------------------------
# Up/Down search history for everything typed so far. The similarly named
# history-search-backward matches only the first word, so `git ch` + Up
# would land on any git command.
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[[1;5C' forward-word              # Ctrl-Right
bindkey '^[[1;5D' backward-word             # Ctrl-Left

# TUIs on a key, from any prompt; a half-typed line is kept.
_tui_lazygit()    { zle -I; lazygit    </dev/tty; zle reset-prompt; }
_tui_lazydocker() { zle -I; lazydocker </dev/tty; zle reset-prompt; }
zle -N _tui_lazygit
zle -N _tui_lazydocker
bindkey '^G' _tui_lazygit                   # Ctrl-G = lazygit
bindkey '^O' _tui_lazydocker                # Ctrl-O = lazydocker

# -------------------------
# Local overrides (never commit)
# -------------------------
[ -f ~/.zshrc.local ] && source ~/.zshrc.local

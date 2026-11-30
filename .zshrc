# ==============================================================================
# Environment & Paths
# ==============================================================================
# Deduplicate PATH entries automatically
typeset -U path PATH

# Prepend local user binaries
path=(
  "$HOME/.local/bin"
  "$HOME/.bin"
  "$HOME/bin"
  $path
)
export PATH

# Core applications
export EDITOR="nvim"
export VISUAL="nvim"
export MANPAGER="nvim +Man!"
export WWW_HOME="https://lite.duckduckgo.com/lite/"
export BAT_THEME="ansi"

# Tool-specific defaults
export FZF_DEFAULT_COMMAND="fd --type f --strip-cwd-prefix --hidden --follow --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type d --strip-cwd-prefix --hidden --follow --exclude .git"
export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border=none"

# ==============================================================================
# Shell Options & History
# ==============================================================================
setopt PROMPT_SUBST
setopt AUTO_CD              # Type directory name to cd into it
setopt HIST_IGNORE_DUPS     # Don't record consecutive duplicate commands
setopt HIST_IGNORE_SPACE    # Prefix command with a space to omit from history
setopt SHARE_HISTORY        # Share history across concurrent terminal sessions

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

# Enable modern tab completion
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' # Case-insensitive completion

# ==============================================================================
# Functions & Keybindings
# ==============================================================================
# Yazi wrapper: changes shell CWD to the directory you exited yazi in
function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

# Set up fzf key bindings (Ctrl+R history, Ctrl+T files, Alt+C dirs) if installed
if command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh) 2>/dev/null
fi

# ==============================================================================
# Aliases
# ==============================================================================
# Core
alias v="nvim"
alias vi="nvim"
alias c="clear"
alias q="exit"
alias w="w3m"
alias reload="exec zsh"

# Navigation
alias ..="cd .."
alias ...="cd ../.."
alias -- -="cd -"

# Modern replacements (eza, fd, ripgrep)
if command -v eza >/dev/null 2>&1; then
  alias ls="eza --group-directories-first --icons=auto"
  alias l="eza -l --group-directories-first --git --icons=auto"
  alias la="eza -la --group-directories-first --git --icons=auto"
  alias lt="eza --tree --level=2 --group-directories-first --icons=auto"
fi

# C/C++ quick compile aliases (strict warnings, modern standards)
alias cc99="cc -std=c99 -Wall -Wextra -pedantic"
alias cc11="cc -std=c11 -Wall -Wextra -pedantic"
alias cpp20="c++ -std=c++20 -Wall -Wextra -pedantic"

# ==============================================================================
# Prompt & Terminal Title
# ==============================================================================
# Quietly update the terminal title bar with current directory
function set_win_title() {
  print -Pn "\e]0;%~\a"
}
precmd_functions+=(set_win_title)

# Single-character prompt:
# - Adds a subtle blank line before each prompt for "page" breathing room
# - Uses %F{#D8D3C8} (Warm Ink) on success, %F{#B85D55} (Rust Ink) on error
PROMPT=$'\n%(?.%F{#D8D3C8}.%F{#B85D55})›%f '

# Minimal right-hand prompt showing ONLY the active git branch in faded graphite
autoload -Uz vcs_info
precmd_functions+=(vcs_info)
zstyle ':vcs_info:git:*' formats '%F{#6E6A63}%b%f'
RPROMPT='${vcs_info_msg_0_}'

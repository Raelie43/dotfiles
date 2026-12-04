# ==============================================================================
# Environment & Paths
# ==============================================================================
typeset -U path PATH
path=(
  "$HOME/.local/bin"
  "$HOME/.bin"
  "$HOME/bin"
  $path
)
export PATH

export EDITOR="nvim"
export VISUAL="nvim"
export MANPAGER="nvim +Man!"
export WWW_HOME="https://lite.duckduckgo.com/lite/"
export BAT_THEME="ansi"

# ==============================================================================
# Shell Options & History
# ==============================================================================
setopt AUTO_CD              # Type directory name to cd into it
setopt PROMPT_SUBST         # Allow variable expansion in PROMPT
setopt COMPLETE_IN_WORD     # Complete from both ends of a word
setopt ALWAYS_TO_END        # Move cursor to end after completion
setopt HIST_IGNORE_DUPS     # Skip consecutive duplicate commands
setopt HIST_IGNORE_SPACE    # Prefix with space to omit from history
setopt SHARE_HISTORY        # Share history across concurrent sessions

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

# ==============================================================================
# Completions (Cached + Styled Menu Select)
# ==============================================================================
zmodload zsh/complist
autoload -Uz compinit

# Rebuild completion dump at most once every 24 hours
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi

zstyle ':completion:*' menu select
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompcache"
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}" 'ma=48;2;30;32;40;38;2;166;227;161'

# ==============================================================================
# FZF HUD Theme (#101214 + Blue/Green/Peach)
# ==============================================================================
if command -v fzf >/dev/null 2>&1; then
  export FZF_DEFAULT_COMMAND="fd --type f --strip-cwd-prefix --hidden --follow --exclude .git"
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND="fd --type d --strip-cwd-prefix --hidden --follow --exclude .git"
  export FZF_DEFAULT_OPTS="\
    --height=45% \
    --layout=reverse \
    --border=sharp \
    --info=inline \
    --color=bg:#101214,bg+:#1e2028,fg:#cdd6f4,fg+:#cdd6f4 \
    --color=hl:#89b4fa,hl+:#fab387,border:#89b4fa,prompt:#a6e3a1 \
    --color=pointer:#fab387,marker:#a6e3a1,info:#6c7086,spinner:#89b4fa"

  source <(fzf --zsh) 2>/dev/null
fi

# ==============================================================================
# Functions & Aliases
# ==============================================================================
# Yazi wrapper: sync shell CWD on exit
function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(command cat -- "$tmp")" && [[ -n "$cwd" && "$cwd" != "$PWD" ]]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

# Core & Navigation
alias v="nvim"
alias vi="nvim"
alias c="clear"
alias q="exit"
alias w="w3m"
alias reload="exec zsh"
alias ..="cd .."
alias ...="cd ../.."
alias -- -="cd -"

# Modern replacements
if command -v eza >/dev/null 2>&1; then
  alias ls="eza --group-directories-first --icons=auto"
  alias l="eza -l --group-directories-first --git --icons=auto"
  alias la="eza -la --group-directories-first --git --icons=auto"
  alias lt="eza --tree --level=2 --group-directories-first --icons=auto"
fi

# C/C++ quick compile aliases
alias cc99="cc -std=c99 -Wall -Wextra -pedantic"
alias cc11="cc -std=c11 -Wall -Wextra -pedantic"
alias cpp20="c++ -std=c++20 -Wall -Wextra -pedantic"

# ==============================================================================
# Prompt & Terminal Title (Native vcs_info)
# ==============================================================================
autoload -Uz add-zsh-hook vcs_info

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' formats ' %F{#6c7086}│%f %F{#fab387}%b%f'
zstyle ':vcs_info:git:*' actionformats ' %F{#6c7086}│%f %F{#fab387}%b%f %F{#f38ba8}(%a)%f'

function set_win_title() {
  print -Pn "\e]0;%~\a"
}

add-zsh-hook precmd vcs_info
add-zsh-hook precmd set_win_title

PROMPT=$'\n%F{#89b4fa}%~%f${vcs_info_msg_0_} %(?.%F{#a6e3a1}.%F{#f38ba8})›%f '

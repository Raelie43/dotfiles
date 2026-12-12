# ==============================================================================
# Environment & Paths
# ==============================================================================
set -g fish_greeting # Disable default greeting for a clean HUD

fish_add_path -g "$HOME/.local/bin" "$HOME/.bin" "$HOME/bin"

set -gx EDITOR "nvim"
set -gx VISUAL "nvim"
set -gx MANPAGER "nvim +Man!"
set -gx WWW_HOME "https://lite.duckduckgo.com/lite/"
set -gx BAT_THEME "ansi"

# ==============================================================================
# FZF HUD Theme (#101214 + Blue/Green/Peach)
# ==============================================================================
if type -q fzf
    set -gx FZF_DEFAULT_COMMAND "fd --type f --strip-cwd-prefix --hidden --follow --exclude .git"
    set -gx FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"
    set -gx FZF_ALT_C_COMMAND "fd --type d --strip-cwd-prefix --hidden --follow --exclude .git"
    set -gx FZF_DEFAULT_OPTS "
        --height=45%
        --layout=reverse
        --border=sharp
        --info=inline
        --color=bg:#101214,bg+:#1e2028,fg:#cdd6f4,fg+:#cdd6f4
        --color=hl:#89b4fa,hl+:#fab387,border:#89b4fa,prompt:#a6e3a1
        --color=pointer:#fab387,marker:#a6e3a1,info:#6c7086,spinner:#89b4fa"

    fzf --fish | source
end

# ==============================================================================
# Functions & Aliases
# ==============================================================================
# Yazi wrapper: sync shell CWD on exit
function y
    set -l tmp (mktemp -t "yazi-cwd.XXXXXX")
    yazi $argv --cwd-file="$tmp"
    if read -z cwd < "$tmp"; and test -n "$cwd"; and test "$cwd" != "$PWD"
        builtin cd -- "$cwd"
    end
    rm -f -- "$tmp"
end

alias python="python3"

# Core & Navigation
alias v="nvim"
alias vi="nvim"
alias c="clear"
alias q="exit"
alias w="w3m"
alias reload="exec fish"
alias ..="cd .."
alias ...="cd ../.."
abbr -a -- - "cd -"

# Modern replacements
if type -q eza
    alias ls="eza --group-directories-first --icons=auto"
    alias l="eza -l --group-directories-first --git --icons=auto"
    alias la="eza -la --group-directories-first --git --icons=auto"
    alias lt="eza --tree --level=2 --group-directories-first --icons=auto"
end

# C/C++ quick compile aliases
alias cc99="cc -std=c99 -Wall -Wextra -pedantic"
alias cc11="cc -std=c11 -Wall -Wextra -pedantic"
alias cpp20="c++ -std=c++20 -Wall -Wextra -pedantic"

# ==============================================================================
# Terminal Title & Marathon-Inspired Prompt
# ==============================================================================
function fish_title
    prompt_pwd
end

function fish_prompt
    set -l last_status $status

    # Marathon Palette (Volt Green, Cyber Cyan, Tactical Gray, Alert Crimson)
    set -l c_dim   (set_color 52525b)
    set -l c_cyan  (set_color 00f0ff)
    set -l c_volt  (set_color c2fe0a)
    set -l c_alert (set_color ff003c)
    set -l c_reset (set_color normal)

    # Lightweight git branch lookup (avoids slow repo-wide status scans)
    set -l git_branch (command git symbolic-ref --short HEAD 2>/dev/null; or command git rev-parse --short HEAD 2>/dev/null)
    set -l git_segment ""
    if test -n "$git_branch"
        set git_segment " $c_dim::$c_reset $c_volt$git_branch$c_reset"
    end

    # Status-reactive chevron
    set -l chevron "$c_volt▸$c_reset"
    if test $last_status -ne 0
        set chevron "$c_alert▸ [$last_status]$c_reset"
    end

    printf '\n%s//%s %s%s%s%s %s ' \
        $c_dim $c_reset \
        $c_cyan (prompt_pwd) $c_reset \
        $git_segment \
        $chevron
end


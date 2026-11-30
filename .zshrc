# Enable prompt substitution
setopt PROMPT_SUBST

# Quietly update the terminal title bar with current directory (e.g., ~/projects/app)
function set_win_title() {
  print -Pn "\e]0;%~\a"
}
precmd_functions+=(set_win_title)

# Single-character prompt:
# - Adds a subtle blank line before each prompt for "page" breathing room
# - Uses %F{#D8D3C8} (Warm Ink) on success, %F{#B85D55} (Rust Ink) on error
PROMPT=$'\n%(?.%F{#D8D3C8}.%F{#B85D55})›%f '

# Optional: Minimal right-hand prompt showing ONLY the active git branch in faded graphite
autoload -Uz vcs_info
precmd_functions+=(vcs_info)
zstyle ':vcs_info:git:*' formats '%F{#6E6A63}%b%f'
RPROMPT='${vcs_info_msg_0_}'

# dotfiles

Personal environment inventory and configuration reference.

## Tooling Stack

| Category | Tool | Role |
| :--- | :--- | :--- |
| **Shell** | `zsh` | Primary shell (`~/.zshrc`) |
| **Editor** | `nvim` | Primary text editor & `MANPAGER` |
| **File Manager** | `yazi` | TUI file navigation |
| **Search & Find** | `ripgrep` (`rg`) | Content search |
| | `fd` | File/directory discovery & `fzf` backend |
| | `fzf` | Fuzzy finder (`Ctrl+R`, `Ctrl+T`, `Alt+C`) |
| **Listing** | `eza` | `ls` replacement with Git status & tree views |
| **Web & Docs** | `w3m` | Terminal browser (defaults to DuckDuckGo Lite) |
| | `man` / `info` | System documentation (rendered in Neovim) |
| **Compilers** | `cc` / `c++` | C/C++ toolchains (`gcc`/`clang`) |

---

## Shell Reference

### Custom Functions
* **`y`**: Launches `yazi` and updates the shell's working directory to wherever you exit.
* **`set_win_title`**: Updates the terminal emulator window title to the current path (`%~`).

### Key Aliases

| Alias | Command | Purpose |
| :--- | :--- | :--- |
| `v` / `vi` | `nvim` | Launch editor |
| `w` | `w3m` | Launch terminal browser |
| `l` / `la` | `eza -l` / `eza -la` | Long listing with Git status |
| `lt` | `eza --tree --level=2` | Two-level directory tree |
| `..` / `...` | `cd ..` / `cd ../..` | Quick parent navigation |
| `-` | `cd -` | Jump to previous directory |
| `reload` | `exec zsh` | Reload shell configuration |
| `cc99` | `cc -std=c99 -Wall -Wextra -pedantic` | Strict C99 compile |
| `cc11` | `cc -std=c11 -Wall -Wextra -pedantic` | Strict C11 compile |
| `cpp20` | `c++ -std=c++20 -Wall -Wextra -pedantic` | Strict C++20 compile |

### Keybindings (`fzf`)
* **`Ctrl + R`**: Fuzzy search command history.
* **`Ctrl + T`**: Fuzzy find files via `fd` and paste path to prompt.
* **`Alt + C`**: Fuzzy find subdirectories via `fd` and `cd` into selection.

---

## Aesthetics & Palette

Minimal single-character prompt (`›`) with a leading blank line and a right-hand Git branch indicator (`vcs_info`).

* **Success Prompt**: `#D8D3C8` (Warm Ink)
* **Error Prompt**: `#B85D55` (Rust Ink)
* **Git Branch (`RPROMPT`)**: `#6E6A63` (Faded Graphite)

---

## Environment Paths & Variables

* **Local Binaries**: `~/.local/bin`, `~/.bin`, `~/bin` (deduplicated via `typeset -U path`)
* **`EDITOR` / `VISUAL`**: `nvim`
* **`MANPAGER`**: `nvim +Man!`
* **`WWW_HOME`**: `https://lite.duckduckgo.com/lite/`

# dotfiles

Personal environment inventory and configuration reference. Designed around a minimal, chrome-free **"Sumi & Cardstock"** dark paper aesthetic.

## Tooling Stack

| Category | Tool | Role |
| :--- | :--- | :--- |
| **Terminal & Multiplexer** | `alacritty` | GPU-accelerated terminal emulator (`alacritty.toml`) |
| | `tmux` / `psmux` | Terminal multiplexer (hidden status bar; toggle with `Prefix + b`) |
| **Shells** | `zsh` | Primary Linux/Unix shell (`~/.zshrc`) |
| | `pwsh` | PowerShell 7+ on Windows (`$PROFILE`) |
| **Editors** | `nvim` | Primary text editor & `MANPAGER` (`darkpaper` colorscheme, chrome-free UI) |
| **Communication** | `aerc` | Terminal email client (`darkpaper` styleset, collapsed sidebar) |
| | `profanity` | XMPP client (`darkpaper` theme, hidden roster/occupants) |
| | `weechat` | IRC/Matrix client (hidden buflist/nicklist/title bars) |
| **File Manager & Viewer** | `yazi` | TUI file navigation (`ratio = [0, 1, 1]`, `linemode = "none"`) |
| | `bat` | Syntax-highlighted `cat` replacement (`BAT_THEME="ansi"`) |
| **Search & Find** | `ripgrep` (`rg`) | Recursive content search |
| | `fd` | File/directory discovery & `fzf` backend |
| | `fzf` | Fuzzy finder (`Ctrl+R`, `Ctrl+T`, `Alt+C`) |
| **Listing & System** | `eza` | `ls` replacement with Git status & tree views |
| | `dust` | Disk usage tree & visual analyzer |
| | `btop` | Terminal system monitor (`TTY` theme, transparent background) |
| **Security & Auth** | `gnupg` (`gpg`) | File-based secret encryption & email/Git signing (`pinentry-tty` / `pinentry-basic`) |
| | `openssh` | Key-based authentication & host aliases (`AddKeysToAgent yes`) |
| **Web & Docs** | `w3m` | Terminal browser (defaults to DuckDuckGo Lite) |
| | `man` / `info` | System documentation (rendered in Neovim) |
| **Compilers** | `cc` / `c++` | C/C++ toolchains (`gcc`/`clang`) |

---

## Aesthetics & Palette ("Sumi & Cardstock")

A low-contrast, warm charcoal cardstock palette that relies on typographic hierarchy (bold, italic, dim) rather than heavy syntax coloring, paired with stripped-down window chrome across all TUI apps.

| Role | Hex | Usage |
| :--- | :--- | :--- |
| **Paper (Background)** | `#181715` | Primary terminal, editor, and TUI background |
| **Elevated Paper** | `#211F1C` | Popups, splits, and cursor line |
| **Selection** | `#322F2B` | Visual selections and marked items |
| **Pencil Lead** | `#45423D` | Hairline borders, guides, and inline predictions |
| **Faded Ink** | `#6E6A63` | Comments, inactive UI, and `RPROMPT` Git branch |
| **Dim Ink** | `#9E9990` | Keywords, operators, and secondary metadata |
| **Warm Ink (Foreground)** | `#D8D3C8` | Primary text and success prompt (`›`) |
| **Ochre Ink** | `#C89B6E` | Strings, constants, and active highlights |
| **Sage Ink** | `#8A9A86` | Diff additions and success states |
| **Rust Ink** | `#B85D55` | Errors, warnings, and failed command prompt (`›`) |

### Prompt Behavior
- Single-character prompt (`›`) preceded by a blank line for vertical breathing room.
- Shifts from **Warm Ink** (`#D8D3C8`) to **Rust Ink** (`#B85D55`) on non-zero exit codes (`$?` / `$LASTEXITCODE`).
- Pushes the current working directory (`%~`) quietly into the Alacritty window title bar.

---

## Shell Reference

### Custom Functions
- **`y`**: Launches `yazi` and updates the shell's working directory to wherever you exit.
- **`set_win_title`**: Updates the terminal emulator window title to the current path (`%~`).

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
- **`Ctrl + R`**: Fuzzy search command history.
- **`Ctrl + T`**: Fuzzy find files via `fd` and paste path to prompt.
- **`Alt + C`**: Fuzzy find subdirectories via `fd` and `cd` into selection.

---

## Local Org Cheatsheets & References

Plain-text `.org` quick-reference sheets stored alongside configurations for fast lookup in Neovim (`<leader>ff`) or Emacs (`C-x C-f`):

- `~/.config/aerc/cheatsheet.org` — Navigation, reading/replying, and basic commands.
- `~/.config/aerc/power-features.org` — Threading, bulk triage, search filters, and PGP signing/encryption.
- `~/.config/profanity/cheatsheet.org` — Window navigation, MUC rooms, and OMEMO commands.
- `~/.config/weechat/cheatsheet.org` — Buffer switching, IRC essentials, and bar toggles.
- `~/.config/tmux/cheatsheet.org` — Sessions, window/pane splits, and copy mode.
- `~/.config/git/cheatsheet.org` — Everyday workflow, branching, stashing, and history recovery.
- `~/.config/gnupg/keys-refresher.org` — SSH homelab/Git setup and GPG file-based secret encryption.
- `~/.config/modern-cli-cheatsheet.org` — `rg`, `fd`, `yazi`, `bat`, `dust`, and `btop` reference.

---

## Environment Paths & Variables

- **Local Binaries**: `~/.local/bin`, `~/.bin`, `~/bin` (deduplicated via `typeset -U path`)
- **`EDITOR` / `VISUAL`**: `nvim`
- **`MANPAGER`**: `nvim +Man!`
- **`BAT_THEME`**: `ansi`
- **`GPG_TTY`**: `$(tty)` (routes GPG passphrase prompts inline to the terminal)
- **`SSH_ASKPASS_REQUIRE`**: `never` (disables desktop GUI askpass dialogs)
- **`WWW_HOME`**: `https://lite.duckduckgo.com/lite/`

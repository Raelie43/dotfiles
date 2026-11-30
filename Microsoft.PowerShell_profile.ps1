# ==============================================================================
# Environment & Paths
# ==============================================================================
# Prepend local user binaries (deduplicated)
$localPaths = @(
    "$HOME\.local\bin",
    "$HOME\.bin",
    "$HOME\bin"
)
$currentPaths = $env:PATH -split ';'
foreach ($p in $localPaths) {
    if ((Test-Path $p) -and ($currentPaths -notcontains $p)) {
        $env:PATH = "$p;$env:PATH"
    }
}

# Core applications
$env:EDITOR = "nvim"
$env:VISUAL = "nvim"

# Tool-specific defaults (mirrors your .zshrc)
$env:FZF_DEFAULT_COMMAND = "fd --type f --strip-cwd-prefix --hidden --follow --exclude .git"
$env:FZF_CTRL_T_COMMAND  = $env:FZF_DEFAULT_COMMAND
$env:FZF_ALT_C_COMMAND   = "fd --type d --strip-cwd-prefix --hidden --follow --exclude .git"
$env:FZF_DEFAULT_OPTS    = "--height 40% --layout=reverse --border=none"

# Disable directory highlighting in file listings
$PSStyle.FileInfo.Directory = ''

# ==============================================================================
# PSReadLine (Completion, History & Keybindings)
# ==============================================================================
# Built-in PowerShell equivalent to zsh-autosuggestions + menu completion
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle InlineView
Set-PSReadLineOption -EditMode Windows
Set-PSReadLineOption -BellStyle None
Set-PSReadLineOption -HistoryNoDuplicates

# Tab opens interactive visual menu (like zsh menu select)
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
# Up/Down arrows search history matching what you have already typed
Set-PSReadLineKeyHandler -Key UpArrow -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward

# PSFzf integration (Ctrl+R history, Ctrl+T files, Alt+C dirs) if installed
if (Get-Module -ListAvailable -Name PSFzf) {
    Import-Module PSFzf
    Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+t' -PSReadlineChordReverseHistory 'Ctrl+r' -PSReadlineChordAltC 'Alt+c'
}

# ==============================================================================
# Functions & Aliases
# ==============================================================================
# Yazi wrapper: changes shell CWD to the directory you exited yazi in
function y {
    $tmp = [System.IO.Path]::GetTempFileName()
    yazi @args --cwd-file="$tmp"
    $cwd = Get-Content -Path $tmp -ErrorAction SilentlyContinue
    if (-not [String]::IsNullOrEmpty($cwd) -and $cwd -ne $PWD.Path) {
        Set-Location -LiteralPath $cwd
    }
    Remove-Item -Path $tmp -ErrorAction SilentlyContinue
}

# Core shortcuts
Set-Alias -Name v  -Value nvim
Set-Alias -Name vi -Value nvim
Set-Alias -Name c  -Value Clear-Host
Set-Alias -Name q  -Value exit

# Reload profile cleanly
function reload { . $PROFILE }

# Navigation
function ..  { Set-Location .. }
function ... { Set-Location ..\.. }
function -   { Set-Location - }

# eza shortcuts (mirrors your .zshrc + keeps your existing lz* names)
if (Get-Command eza -ErrorAction SilentlyContinue) {
    function ls { eza --group-directories-first --icons=auto @args }
    function l  { eza -l --group-directories-first --git --icons=auto @args }
    function la { eza -la --group-directories-first --git --icons=auto @args }
    function lt { eza --tree --level=2 --group-directories-first --icons=auto @args }

    # Your original shortcuts
    Set-Alias -Name lz -Value eza
    function lza { eza --all @args }
    function lzl { eza --long --all @args }
    function lzt { eza --tree @args }
}


# --- MARATHON SCI-FI PROMPT ---
function prompt {
    # Capture last command status immediately
    $lastSuccess = $?

    $esc   = [char]27
    $reset = "$esc[0m"
    $bold  = "$esc[1m"

    # Marathon 24-bit ANSI Palette
    $fgInk   = "$esc[38;2;16;18;20m"      # #101214
    $fgWhite = "$esc[38;2;255;255;255m"   # #FFFFFF
    $fgVolt  = "$esc[38;2;200;255;0m"     # #C8FF00

    $bgVolt   = "$esc[48;2;200;255;0m"    # #C8FF00
    $bgSignal = "$esc[48;2;255;59;29m"    # #FF3B1D
    $bgChalk  = "$esc[48;2;234;236;239m"  # #EAECEF
    $bgCyan   = "$esc[48;2;0;229;255m"    # #00E5FF

    # 1. Status Block
    if ($lastSuccess) {
        $statusBlock = "${bgVolt}${fgInk}${bold} OK ${reset}"
    } else {
        $statusBlock = "${bgSignal}${fgWhite}${bold} ERR ${reset}"
    }

    # 2. Directory Block (shortens $HOME to ~)
    $path = $PWD.Path.Replace($HOME, "~")
    $dirBlock = "${bgChalk}${fgInk}${bold} ${path} ${reset}"

    # 3. Git Branch Block (only if inside a repo)
    $gitBlock = ""
    if (Get-Command git -ErrorAction SilentlyContinue) {
        $branch = git rev-parse --abbrev-ref HEAD 2>$null
        if ($branch) {
            $gitBlock = " ${bgCyan}${fgInk}${bold} ${branch} ${reset}"
        }
    }

    return "${statusBlock} ${dirBlock}${gitBlock} ${fgVolt}▸${reset} "
}

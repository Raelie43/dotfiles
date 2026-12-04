# ==============================================================================
# 1. Environment & Paths
# ==============================================================================
$currentPaths = $env:PATH -split ';'
foreach ($p in @("$HOME\.local\bin", "$HOME\.bin", "$HOME\bin")) {
    if ((Test-Path $p) -and ($currentPaths -notcontains $p)) {
        $env:PATH = "$p;$env:PATH"
    }
}

$env:EDITOR    = "nvim"
$env:VISUAL    = "nvim"
$env:BAT_THEME = "ansi"

$env:FZF_DEFAULT_COMMAND = "fd --type f --strip-cwd-prefix --hidden --follow --exclude .git"
$env:FZF_CTRL_T_COMMAND  = $env:FZF_DEFAULT_COMMAND
$env:FZF_ALT_C_COMMAND   = "fd --type d --strip-cwd-prefix --hidden --follow --exclude .git"
$env:FZF_DEFAULT_OPTS    = @(
    "--height=45%"
    "--layout=reverse"
    "--border=sharp"
    "--info=inline"
    "--color=bg:#101214,bg+:#1e2028,fg:#cdd6f4,fg+:#cdd6f4"
    "--color=hl:#89b4fa,hl+:#fab387,border:#89b4fa,prompt:#a6e3a1"
    "--color=pointer:#fab387,marker:#a6e3a1,info:#6c7086,spinner:#89b4fa"
) -join " "

$PSStyle.FileInfo.Directory = ""

# ==============================================================================
# 2. PSReadLine & PSFzf
# ==============================================================================
Set-PSReadLineOption `
    -EditMode Windows `
    -BellStyle None `
    -HistoryNoDuplicates `
    -PredictionSource History `
    -PredictionViewStyle InlineView `
    -Colors @{
        Command          = "#89b4fa"
        Parameter        = "#fab387"
        Operator         = "#6c7086"
        Variable         = "#a6e3a1"
        String           = "#a6e3a1"
        Number           = "#fab387"
        Type             = "#89b4fa"
        Comment          = "#6c7086"
        Keyword          = "#fab387"
        Error            = "#f38ba8"
        InlinePrediction = "#6c7086"
        Selection        = "`e[48;2;30;32;40m"
    }

Set-PSReadLineKeyHandler -Key Tab       -Function MenuComplete
Set-PSReadLineKeyHandler -Key UpArrow   -Function HistorySearchBackward
Set-PSReadLineKeyHandler -Key DownArrow -Function HistorySearchForward

if (Import-Module PSFzf -PassThru -ErrorAction SilentlyContinue) {
    Set-PsFzfOption `
        -PSReadlineChordProvider 'Ctrl+t' `
        -PSReadlineChordReverseHistory 'Ctrl+r' `
        -PSReadlineChordAltC 'Alt+c'
}

# ==============================================================================
# 3. Functions & Aliases
# ==============================================================================
# Yazi wrapper: sync shell CWD on exit
function y {
    $tmp = [System.IO.Path]::GetTempFileName()
    yazi @args --cwd-file="$tmp"
    $cwd = Get-Content -Path $tmp -ErrorAction SilentlyContinue
    if (-not [String]::IsNullOrEmpty($cwd) -and $cwd -ne $PWD.Path) {
        Set-Location -LiteralPath $cwd
    }
    Remove-Item -Path $tmp -ErrorAction SilentlyContinue
}

# Core & Navigation
Set-Alias -Name v  -Value nvim
Set-Alias -Name vi -Value nvim
Set-Alias -Name c  -Value Clear-Host
function q      { exit }
function reload { . $PROFILE }
function ..     { Set-Location .. }
function ...    { Set-Location ..\.. }
function -      { Set-Location - }

# Modern replacements (eza)
if (Get-Command eza -ErrorAction SilentlyContinue) {
    Remove-Item Alias:ls -Force -ErrorAction SilentlyContinue
    function ls { eza --group-directories-first --icons=auto @args }
    function l  { eza -l --group-directories-first --git --icons=auto @args }
    function la { eza -la --group-directories-first --git --icons=auto @args }
    function lt { eza --tree --level=2 --group-directories-first --icons=auto @args }
}

# ==============================================================================
# 4. Zero-Chrome Futuristic HUD Prompt
# ==============================================================================
$script:HasGit   = [bool](Get-Command git -ErrorAction SilentlyContinue)
$script:HomeRx   = "^$([regex]::Escape($HOME))"
$script:C_Reset  = "`e[0m"
$script:C_Blue   = "`e[38;2;137;180;250m"
$script:C_Green  = "`e[38;2;166;227;161m"
$script:C_Peach  = "`e[38;2;250;179;135m"
$script:C_Red    = "`e[38;2;243;139;168m"
$script:C_Dim    = "`e[38;2;108;112;134m"

function prompt {
    $ok   = $?
    $path = $PWD.Path -ireplace $script:HomeRx, "~"
    $Host.UI.RawUI.WindowTitle = $path

    $git = ""
    if ($script:HasGit) {
        $branch = git rev-parse --abbrev-ref HEAD 2>$null
        if ($branch) {
            $git = " $($script:C_Dim)│$($script:C_Reset) $($script:C_Peach)$branch$($script:C_Reset)"
        }
    }

    $glyph = if ($ok) { $script:C_Green } else { $script:C_Red }
    return "`n$($script:C_Blue)$path$($script:C_Reset)$git ${glyph}›$($script:C_Reset) "
}

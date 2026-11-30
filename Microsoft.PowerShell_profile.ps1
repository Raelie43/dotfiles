# Disable directory highlighting in file listings.
$PSStyle.FileInfo.Directory = ''

# Minimalist "Dark Paper" PowerShell 7+ Prompt
function prompt {
    # 1. Capture both PowerShell cmdlet errors ($?) and native CLI exit codes ($LASTEXITCODE)
    $cmdSuccess = $?
    $nativeCode = $LASTEXITCODE
    $failed = (-not $cmdSuccess) -or ($null -ne $nativeCode -and $nativeCode -ne 0)

    # 2. Quietly update the terminal window title bar with current directory (replacing home with ~)
    $homePath = $HOME -replace '\\', '\\'
    $shortPath = $PWD.Path -replace "^$homePath", "~"
    $Host.UI.RawUI.WindowTitle = $shortPath

    # 3. ANSI Truecolor escape codes matching the Sumi & Cardstock palette
    $esc   = [char]27
    $ink   = "$esc[38;2;216;211;200m"  # #D8D3C8 (Warm Ink)
    $rust  = "$esc[38;2;184;93;85m"    # #B85D55 (Rust Ink)
    $reset = "$esc[0m"

    $glyphColor = if ($failed) { $rust } else { $ink }

    # Reset native exit code so pressing Enter on a blank line returns to normal ink
    $global:LASTEXITCODE = 0

    # 4. Output blank line for vertical breathing room + single glyph
    return "`n${glyphColor}›${reset} "
}


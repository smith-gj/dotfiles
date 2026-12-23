# Restores the Retro Dusk setup. Close Windows Terminal, btop and cava, then run
# this from a plain PowerShell window. Files it replaces are kept as *.bak
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot

$apps = 'DEVCOM.JetBrainsMonoNerdFont', 'Starship.Starship', 'chrisant996.Clink',
        'Fastfetch-cli.Fastfetch', 'aristocratos.btop4win', 'karlstav.cava', 'Microsoft.PowerToys',
        'Git.Git', 'eza-community.eza', 'sxyazi.yazi', 'ajeetdsouza.zoxide', 'junegunn.fzf',
        'sharkdp.fd', 'BurntSushi.ripgrep.MSVC', '7zip.7zip'
foreach ($a in $apps) { winget install -e --id $a --accept-source-agreements --accept-package-agreements }

function Put($from, $to) {
    New-Item -ItemType Directory -Force (Split-Path $to) | Out-Null
    if (Test-Path $to) { Copy-Item $to "$to.bak" -Force }
    Copy-Item (Join-Path $here $from) $to -Force
}

Put 'terminal\settings.json' "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
Put 'starship\starship.toml' "$HOME\.config\starship.toml"
Put 'cava\config'            "$HOME\.config\cava\config"
Put 'clink\clink_settings'   "$env:LOCALAPPDATA\clink\clink_settings"
Put 'clink\starship.lua'     "$env:LOCALAPPDATA\clink\starship.lua"
Put 'clink\clink_start.cmd' "$env:LOCALAPPDATA\clink\clink_start.cmd"
Put 'clink\zoxide.lua'       "$env:LOCALAPPDATA\clink\zoxide.lua"
Put 'clink\y.cmd'            "$env:LOCALAPPDATA\clink\y.cmd"
Put 'yazi\theme.toml'        "$HOME\.config\yazi\theme.toml"

Put 'fastfetch\retro.txt'    "$HOME\.config\fastfetch\retro.txt"
Put 'fastfetch\config.jsonc' "$HOME\.config\fastfetch\config.jsonc"
# The logo path is absolute, so point it at this user's folder
$ff = "$HOME\.config\fastfetch\config.jsonc"
$text = [IO.File]::ReadAllText($ff).Replace('C:/Users/Geb', $HOME.Replace('\', '/'))
[IO.File]::WriteAllText($ff, $text)

$bt = Get-ChildItem "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\aristocratos.btop4win*" -Recurse -Filter btop4win.exe | Select-Object -First 1
if ($bt) {
    Put 'btop\btop.conf' (Join-Path $bt.DirectoryName 'btop.conf')
    Put 'btop\themes\retro_dusk.theme' (Join-Path $bt.DirectoryName 'themes\retro_dusk.theme')
}

$fz = "$env:LOCALAPPDATA\Microsoft\PowerToys\FancyZones"
foreach ($f in 'custom-layouts.json', 'layout-hotkeys.json', 'settings.json') { Put "fancyzones\$f" "$fz\$f" }

Write-Host 'Done. Restart PowerToys, then open Windows Terminal.'

# Copies the live configs into this repo, shows what changed, then commits and
# pushes if you say yes. Only the files listed here are ever copied.
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot

git -C $here pull --ff-only
if ($LASTEXITCODE) { Write-Host 'Could not pull. Fix that first, nothing was copied.'; exit 1 }

$files = @{
    'terminal\settings.json'         = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
    'starship\starship.toml'         = "$HOME\.config\starship.toml"
    'fastfetch\config.jsonc'         = "$HOME\.config\fastfetch\config.jsonc"
    'fastfetch\retro.txt'            = "$HOME\.config\fastfetch\retro.txt"
    'cava\config'                    = "$HOME\.config\cava\config"
    'clink\clink_settings'           = "$env:LOCALAPPDATA\clink\clink_settings"
    'clink\starship.lua'             = "$env:LOCALAPPDATA\clink\starship.lua"
    'clink\clink_start.cmd'          = "$env:LOCALAPPDATA\clink\clink_start.cmd"
    'clink\zoxide.lua'               = "$env:LOCALAPPDATA\clink\zoxide.lua"
    'clink\y.cmd'                    = "$env:LOCALAPPDATA\clink\y.cmd"
    'yazi\theme.toml'                = "$HOME\.config\yazi\theme.toml"
    'fancyzones\custom-layouts.json' = "$env:LOCALAPPDATA\Microsoft\PowerToys\FancyZones\custom-layouts.json"
    'fancyzones\layout-hotkeys.json' = "$env:LOCALAPPDATA\Microsoft\PowerToys\FancyZones\layout-hotkeys.json"
    'fancyzones\settings.json'       = "$env:LOCALAPPDATA\Microsoft\PowerToys\FancyZones\settings.json"
}
$bt = Get-ChildItem "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\aristocratos.btop4win*" -Recurse -Filter btop4win.exe -ErrorAction SilentlyContinue | Select-Object -First 1
if ($bt) {
    $files['btop\btop.conf'] = Join-Path $bt.DirectoryName 'btop.conf'
    $files['btop\themes\retro_dusk.theme'] = Join-Path $bt.DirectoryName 'themes\retro_dusk.theme'
}

foreach ($f in $files.Keys) {
    if (Test-Path $files[$f]) { Copy-Item $files[$f] (Join-Path $here $f) -Force }
    else { Write-Host "Skipped $f (not found)" }
}

$paths = @($files.Keys | ForEach-Object { $_.Replace('\', '/') })
git -C $here add -- $paths
git -C $here diff --cached --quiet -- $paths
if ($LASTEXITCODE -eq 0) { Write-Host 'Already up to date.'; exit 0 }

git -C $here --no-pager diff --cached -- $paths
if ((Read-Host 'This repo is public. Commit and push these changes? (y/n)') -ne 'y') {
    git -C $here reset -q -- $paths
    Write-Host 'Not committed.'
    exit 0
}
git -C $here commit -m "Sync configs $(Get-Date -Format yyyy-MM-dd)" -- $paths
if ($LASTEXITCODE) { exit 1 }
git -C $here push
if ($LASTEXITCODE) { exit 1 }

# Windows 11: Retro Dusk

Dark plum, warm cream and burnt orange.

| Folder | What it is | Where it goes |
|---|---|---|
| `terminal` | Windows Terminal scheme and settings | `%LOCALAPPDATA%\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState` |
| `starship` | Prompt | `~\.config` |
| `clink` | cmd history, colors, Starship hook | `%LOCALAPPDATA%\clink` |
| `fastfetch` | Config and sun/pyramid logo | `~\.config\fastfetch` |
| `cava` | Audio visualizer | `~\.config\cava` |
| `btop` | Config and theme | next to `btop4win.exe` |
| `fancyzones` | PowerToys window layouts | `%LOCALAPPDATA%\Microsoft\PowerToys\FancyZones` |

`install.ps1` installs the apps and copies everything into place. The file it replaces is kept as `.bak`.
The logo path in `fastfetch/config.jsonc` is absolute; the script fixes it.

## Colors

| Use | Hex |
|---|---|
| Background | `#1D1518` |
| Text | `#DDD3BC` |
| Accent | `#E0622F` |
| Selection | `#5A3A40` |
| LEDs | `#FF3C00` |

## Firefox (color.firefox.com)

| Setting | Hex |
|---|---|
| Toolbar, popup background | `#1D1518` |
| Toolbar and popup text | `#DDD3BC` |
| Background | `#151012` |
| Background tab text | `#9A8D86` |
| Search bar / text | `#282023` / `#F3EAD6` |
| Tab highlight | `#E0622F` |
| Popup highlight / text | `#5A3A40` / `#F3EAD6` |

`about:config`: `ui.textSelectDisabledBackground` = `#5A3A40`, `browser.newtabpage.activity-stream.showSearch` = `false`

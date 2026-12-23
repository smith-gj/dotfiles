# Windows 11: Retro Dusk

Dark plum, warm cream and burnt orange.

| Folder | What it is | Where it goes |
|---|---|---|
| `terminal` | Windows Terminal scheme and settings | `%LOCALAPPDATA%\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState` |
| `starship` | Prompt | `~\.config` |
| `clink` | cmd history, colors, Starship hook, `y` (Yazi) and `z` (zoxide) | `%LOCALAPPDATA%\clink` |
| `fastfetch` | Config and sun/pyramid logo | `~\.config\fastfetch` |
| `cava` | Audio visualizer | `~\.config\cava` |
| `btop` | Config and theme | next to `btop4win.exe` |
| `yazi` | File manager theme | `~\.config\yazi` (set by `YAZI_CONFIG_HOME` in `clink_start.cmd`) |
| `fancyzones` | PowerToys window layouts | `%LOCALAPPDATA%\Microsoft\PowerToys\FancyZones` |

`install.cmd` installs the apps and copies everything into place. The file it replaces is kept as `.bak`.
The logo path in `fastfetch/config.jsonc` is absolute; the script fixes it.

`sync.cmd` goes the other way: it copies the live configs here, shows the changes, and asks before it commits and pushes.
`schedule.cmd` sets that up to open every Sunday at 6 PM. Run it once.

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

## Reddit (old Reddit + RES)

`reddit/retro-dusk.css` is a RES snippet. Turn on RES night mode, then paste the file into
RES settings > Stylesheet Loader as a snippet that applies everywhere.

It lives inside RES, so `sync` and `install` do not touch it. After editing it in RES, copy it back here by hand.

## 4chan (OneeChan)

Import `oneechan/retro-dusk.json` in OneeChan settings > Themes. Do not commit a full 4chan X or OneeChan
settings export; it can hold private data.

## Yomitan

Turn on Advanced, then Appearance > Configure custom CSS. `yomitan/popup.css` goes in Popup CSS and
`yomitan/popup-outer.css` in Popup outer CSS. The popup theme has to be dark.

Like the Reddit theme, these live inside the browser, so `sync` and `install` do not touch them.

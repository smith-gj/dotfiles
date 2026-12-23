# Notes for Claude

Personal dotfiles. This repo is **public**: check diffs for anything private before pushing.

- `windows/` is the current setup. `linux-2017/` is an archive, leave it alone.
- Files in `windows/` are **copies**. The live configs are elsewhere on the PC (paths in `windows/README.md`).
  To change a config, edit the live file, then run `dots`. Editing only the copy gets overwritten by the next sync.
- `dots` is a doskey alias in `windows/clink/clink_start.cmd` that runs `windows/sync.cmd`. It is not called
  `sync` because Git ships a `sync.exe`. A scheduled task runs the same script on Sundays at 6 PM.
- Adding a config: list it in both `sync.ps1` and `install.ps1`, and in the README table.

## Gotchas

- The shell is cmd with Clink and Starship, not PowerShell. Scripts must work in Windows PowerShell 5.1.
- No file names ending in a dot or space. Windows cannot create them and the checkout fails.
- `.gitattributes` turns off line-ending conversion. Keep it, and keep `.cmd` files CRLF.
- btop saves its config only on quit, so close it before syncing or editing `btop.conf`.
- In eza aliases use `--icons=auto`. A bare `--icons` swallows the next argument.
- The fastfetch logo path is absolute; `install.ps1` rewrites it for the current user.
- `install.ps1` has not been tested on a clean machine.

Theme: Retro Dusk. Colors are in `windows/README.md`.

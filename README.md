# .dotfiles

Deployed by copying files by hand -- no stow, chezmoi or install script.
Copy `shared/` on every machine, then the matching `hosts/<hostname>/`.

## shared/ -- portable, same on every host

| Repo path                | Copy to                      |
| ------------------------ | ---------------------------- |
| `shared/ghostty/config`  | `~/.config/ghostty/config`   |
| `shared/nvim/`           | `~/.config/nvim/`            |
| `shared/herdr/config.toml` | `~/.config/herdr/config.toml` |

## hosts/<hostname>/ -- machine-specific, layered on top

Find the hostname with `hostnamectl hostname` on Linux, or `scutil --get HostName`
on macOS.

| Repo path                                  | Copy to                          |
| ------------------------------------------ | -------------------------------- |
| `hosts/archwork/ghostty/config.local`       | `~/.config/ghostty/config.local` |
| `hosts/archwork/hypr/*.lua`                 | `~/.config/hypr/`                |
| `hosts/archwork/omarchy/shell.json`         | `~/.config/omarchy/shell.json`   |
| `hosts/agt-mbp/zsh/.zshrc`                  | `~/.zshrc`                       |
| `hosts/agt-mbp/bash/.bash_profile`          | `~/.bash_profile`                |
| `hosts/macbook/bash/.bash_profile`          | `~/.bash_profile`                |

`shared/ghostty/config` ends with `config-file = ?config.local`, which ghostty
loads *after* the shared file, so host values win. The `?` makes it optional --
a machine with no `config.local` still starts.

## Adding a host

    mkdir -p hosts/$(hostnamectl hostname)/ghostty
    echo 'font-size = 20' > hosts/$(hostnamectl hostname)/ghostty/config.local

## Notes

- `~/.claude` is **not** here. It lives in the private `claude-config` repo,
  which backs up the whole directory. Do not re-add an `agentic/` copy: the two
  drifted apart last time.
- `hosts/archwork/hypr/monitors.lua` is worth re-copying after an Omarchy
  upgrade. Some Omarchy migrations write into `~/.config/hypr/` unconditionally,
  and this file carries a deliberate change (HDR disabled on DP-1).
- `agt-mbp` is the macOS agent host. Its `.zshrc` carries a UTF-8 locale fix
  (macOS hands sessions `LC_CTYPE=UTF-8` with no `LANG`, which is not a valid
  locale name) and a zsh translation of archwork's bash prompt. The prompt glyph
  is **U+EA9F**, private-use, so it needs a Nerd Font in whatever terminal draws
  it -- including when `herdr --remote` renders those panes elsewhere.
- `shared/herdr/config.toml` sets `ui.tab_bar_right` so the tab row names the
  host the panes actually run on -- resolved on the herdr server, so a
  `herdr --remote` attach shows the remote machine. Both hosts run this file
  byte-identical. Note herdr has **no include mechanism** like ghostty's
  `config-file = ?config.local`, so anything genuinely host-specific means
  forking the whole file into `hosts/<name>/herdr/`.
- `hosts/macbook/` is an **older, retired** Mac (iTerm2, adoptopenjdk-8), not
  `agt-mbp`. Kept for reference.
- `.bash_profile` is macOS-only, so it lives under a host directory rather than
  `shared/`. `archwork` uses the stock Arch three-liner and has nothing worth
  tracking. `hosts/agt-mbp/bash/.bash_profile` was written by the SDKMAN
  installer and is regenerable, but it is load-bearing: the interactive shell
  there is zsh, while builds run through `bash -lc`, which sources this file to
  put the pinned JDK/Gradle/Ant on PATH. `hosts/macbook/`'s copy is the older
  machine's and hardcodes `/Users/fgonzalez`; agt-mbp's uses `$HOME`.
- `shared/nvim/` was synced from `archwork` on 2026-08-13. Editor state
  (`swap/`, `undo/`, `backup/`) and `.bak` files are deliberately not tracked.
- This repo is **public**. Nothing with credentials goes in it.

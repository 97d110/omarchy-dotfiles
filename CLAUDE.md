# omarchy-dotfiles

This repo is the source of truth for this machine's Omarchy/Hyprland/shell/
git/ssh/gh and Claude Code configuration. `files/` holds real config content,
symlinked into `$HOME` by `modules/00-link-files.sh`; `modules/` holds numbered,
idempotent scripts for everything that isn't a file. Run `./install.sh` to apply
everything; it's safe to rerun.

## One machine: bebski-go

This repo configures a single machine, `bebski-go`: an ASUS ROG Strix G16
gaming laptop (user `bebskigo`). The home server `bebski-home` has its own repo,
`omarchy-dotfiles-bebski-home`; nothing server-specific lives here. The only
server touchpoints are the `Host bebski-home` SSH entry, its access key
(modules 32/33) and the `deploy-config` alias in `files/home/.bashrc`.

- **Never hardcode `/home/<user>`.** Use `~` where the consumer expands it
  (git path options do; `core.sshCommand` already relies on it) or `$HOME`
  where a shell evaluates it (Hyprland `exec`, Omarchy menu actions). A
  `.desktop` `Exec=` does *no* expansion, so it needs `sh -c '... "$HOME" ...'`.
- **Never pin a tool's versioned path.** Call it by name and let PATH resolve
  it, or a mise/pacman upgrade breaks it.
- **Gate hardware-specific modules.** Source `modules/lib/hardware.sh` and
  return early unless `is_asus_laptop`, as modules 35-38 and 41 do. No hostname
  checks - the repo assumes this one machine.
  ```sh
  source "$(dirname "${BASH_SOURCE[0]}")/lib/hardware.sh"

  if ! is_asus_laptop; then
    exit 0
  fi
  ```
- Tracked Hyprland files are `hyprland.lua`, `input.lua` and `bindings.lua`.
  `monitors.lua` is **not** tracked (it is loaded optionally); `looknfeel.lua`,
  `autostart.lua`, `hyprsunset.conf` and `xdph.conf` are machine-local too.

Any config change made on this machine that should survive a reinstall (a
Hyprland/git/gh setting, a shell dotfile, a systemd unit enabled, a CLI
shim, an always-on Claude Code rule) must be reflected here before the task is
done — either by tracking the file (if it's not already a symlink into this
repo) or by adding/updating a module script (if it's an imperative action).
See the `omarchy-dotfiles` skill for the exact workflow.

---
name: flakeos
description: >
  REQUIRED for end-user customization of an FlakeOS desktop, and when editing ANY file in ~/.config/
  (hypr, flakeos, alacritty, foot, kitty, ghostty). Triggers: Hyprland, keybindings, monitors, window
  rules, gaps, borders, blur, opacity, animations, workspaces, the bar, dock and widgets, themes, fonts,
  backgrounds, terminal config, default apps (browser, terminal, editor), web apps, installing software,
  environment variables, keyboard layouts, language, power profiles, night light, idle, lock screen,
  screenshots, screen recording, reminders, and user-facing flakeos commands. Not for FlakeOS source
  development (`flakeos dev link`). Making a new theme, shell plugin, app, or game follows
  flakeos-make-theme, flakeos-make-plugin, flakeos-make-app, or flakeos-make-game instead, and
  reporting a bug or contributing upstream follows flakeos-contribute.
---

# FlakeOS Skill

Manage [FlakeOS](https://flakeos.org/) Linux systems - a beautiful, fun, agentic Arch Linux distribution with Hyprland.

This skill is for end-user customization on installed systems.
It is not for contributing to FlakeOS source code.

## Topic Guides

Deeper instructions for common areas live next to this file. Read the
matching guide before starting:

- [`hyprland.md`](hyprland.md) - keybindings, monitors, window look and feel, keyboard and touchpad, window rules
- [`shell.md`](shell.md) - the FlakeOS shell: bar layout, dock, built-in widgets, idle behavior
- [`theming.md`](theming.md) - switching and tweaking themes, backgrounds, fonts, icons, and the boot screen
- [`apps.md`](apps.md) - default apps, web app and TUI launchers, installing and removing software
- [`system.md`](system.md) - environment variables, toggles, language, power, network, audio, security, updates
- [`hooks.md`](hooks.md) - automation hooks that run on system events
- [`capture.md`](capture.md) - screenshots, screen recordings, OCR and QR capture, and file sharing

Making something new has a skill of its own: `flakeos-make-theme`, `flakeos-make-plugin`, `flakeos-make-app`, and `flakeos-make-game`. Reporting a bug or contributing a fix upstream follows `flakeos-contribute`.

## Critical Safety Rules

Before any action that interrupts the session, including sleep, locking in Tiny (which signs out and closes apps), restarting the shell, or audio recovery, tell the user what will happen and wait for their go-ahead.

For privileged commands, follow the Privilege Escalation rules below: `sudo` when a terminal is available for the password prompt, `pkexec` with a reason for its dialog when it is not. Do not wrap commands that already manage privilege elevation themselves.

**For end-user customization tasks, NEVER modify anything in `/usr/share/flakeos/`** - but READING is safe and encouraged.

This directory is owned by the flakeos package. Any local changes will be
overwritten on the next `flakeos update`.

```
/usr/share/flakeos/     # READ-ONLY - NEVER EDIT (reading is OK)
├── bin/                    # Command source (packaged binaries are on PATH)
├── config/                 # Default config templates
├── themes/                 # Stock themes
├── default/                # System defaults
├── shell/                  # FlakeOS shell source and defaults
├── migrations/             # Update migrations
└── install/                # Installation scripts
```

**Reading `/usr/share/flakeos/` is SAFE and useful** - do it freely to:
- Understand how flakeos commands work: `flakeos theme set --help` or `cat $(which flakeos-theme-set)`
- See default configs before customizing: `cat "$FLAKEOS_PATH/config/flakeos/shell.json"`
- Check stock theme files to copy for customization
- Reference default hyprland settings: `cat /usr/share/flakeos/default/hypr/*`

**Always use these safe locations instead:**
- `~/.config/` - User configuration (safe to edit)
- `~/.config/flakeos/themes/<custom-name>/` - Custom themes
- `~/.config/flakeos/hooks/` - Custom automation hooks

If the request is to develop FlakeOS itself, this skill is out of scope. Follow repository development instructions instead of this skill.

## Privilege Escalation

For an interactive script or command run in a visible terminal, use `sudo` for
privileged work. FlakeOS may grant passwordless `sudo` access to particular
commands, and the terminal is the appropriate place to request a password
when one is needed.

Use `pkexec` only when the caller cannot interact with a terminal or cannot
enter a password there, such as a command launched by an agent or a graphical
background process. Do not replace `sudo` with `pkexec` merely because a
command changes system state.

The one exception is installing an app FlakeOS curates (a coding agent, an
_Install > CLI_ tool, `gh`, an AI desktop app): use `flakeos-pkg-add-curated`,
from a terminal or not. Its polkit action is what lets the machine's own
session install without a password while SSH still asks, which `sudo` can't
tell apart.

When you run `pkexec` yourself, give the password dialog a reason. Without one, the dialog shows who is asking (when it can tell) and the command, shortened once the command gets long. That tells the person what will run, but not why. Set the reason directly before `pkexec`, in the same shell command, using one array for both:

```bash
cmd=(install -d -m 0755 /etc/myapp)
flakeos-shell -q flakeos.polkit expect "${cmd[*]}" "Claude needs a system configuration directory for MyApp"
pkexec "${cmd[@]}"
```

The reason appears only on a prompt whose command line matches the one you gave it. That is the command after `pkexec`, with each argument joined by single spaces. A bare program name also matches the full path pkexec finds for it. Keep `pkexec`'s own options out of the array (`pkexec --user postgres "${cmd[@]}"`), because they are not part of the command line. The array keeps the two in step. Typing the command twice may not match, because globs, `$` and quoting expand differently inside a string. If they don't match, nothing fails: the dialog just has no reason. The reason replaces the line that names who is asking, and it is shown on a single line, so name yourself and keep it short. Your command still appears on its own line beneath the reason, so don't repeat it. A reason is used once, by the next matching prompt within a minute, and only the latest one is kept. Give each `pkexec` its own reason, and run them one at a time.

## System Architecture

FlakeOS is built on:

| Component | Purpose | Config Location |
|-----------|---------|-----------------|
| **Arch Linux** | Base OS | `/etc/`, `~/.config/` |
| **Hyprland** | Wayland compositor/WM | `~/.config/hypr/` |
| **FlakeOS shell** | Bar, dock, notifications, panels, OSD (Quickshell) | `~/.config/flakeos/shell.json` |
| **Launcher/menus** | Quickshell menu | `~/.config/flakeos/extensions/flakeos-menu.jsonc` |
| **foot** (default), Alacritty, Kitty, Ghostty | Terminals | `~/.config/<terminal>/` |
| **UWSM** | Session and its environment | `~/.config/uwsm/env.d/` |

The default apps are foot, Google Chrome, Plain (editor), Folio (files), and Omaview (images, video, music); [`apps.md`](apps.md) has the full list and how to change each.

## Command Discovery

FlakeOS ships a single `flakeos` CLI that dispatches to all `flakeos-*` binaries via `flakeos <group> <action>`. Always prefer this form — it is self-documenting and stable. The underlying `flakeos-*` binaries still exist on `PATH` and remain safe to read for source. The one exception is diagnostics: run `flakeos-debug --no-sudo --print` directly. On a package install it lives outside the directory the `flakeos` router searches, so `flakeos debug` can fail there with "Unknown FlakeOS command".

```bash
# List every documented command and its summary (--all includes hidden commands)
flakeos commands

# Show the commands inside a group
flakeos theme --help
flakeos refresh --help
flakeos restart --help

# Show help for a specific command (does not execute it)
flakeos theme set --help

# Machine-readable listing (binary, route, summary, args, aliases)
flakeos commands --json

# Read a command's source to understand it
cat $(which flakeos-theme-set)
```

### Command Groups

Run `flakeos --help` for the full list. The most common groups:

| Group | Purpose | Example |
|-------|---------|---------|
| `flakeos default` | Default browser, terminal, editor, dictation, agent | `flakeos default browser firefox` |
| `flakeos refresh` | Reset config to defaults (backs up first) | `flakeos refresh shell` |
| `flakeos restart` | Restart a service/app | `flakeos restart shell` |
| `flakeos toggle` | Toggle feature on/off | `flakeos toggle idle` |
| `flakeos theme` | Theme and background | `flakeos theme set <name>` |
| `flakeos font` / `icons` | Monospace font, app icon set | `flakeos font set <name>` |
| `flakeos bar` / `dock` | Bar and dock layout | `flakeos bar position bottom` |
| `flakeos hyprland` | Windows, monitors, layouts | `flakeos hyprland monitor scaling --monitor DP-1 1.5` |
| `flakeos display` | Text scaling everywhere | `flakeos display text size 14` |
| `flakeos device` | Touchpad, touchscreen, keyboard top row | `flakeos device touchpad off` |
| `flakeos plugin` | Manage/clone shell plugins | `flakeos plugin clone flakeos.clock` |
| `flakeos hook` | Install automation hooks | `flakeos hook install theme-set <script>` |
| `flakeos install` / `remove` | Curated software installers | `flakeos install browser firefox` |
| `flakeos pkg` | Package management | `flakeos pkg add <pkg>` |
| `flakeos webapp` / `tui` | Launchers for web apps and terminal apps | `flakeos webapp install` |
| `flakeos launch` | Launch apps | `flakeos launch browser` |
| `flakeos capture` | Screenshots, recordings, OCR, QR | `flakeos capture screenshot` |
| `flakeos language` / `region` | Display language, date and number formats | `flakeos language da` |
| `flakeos powerprofiles` | Power profile per power source | `flakeos powerprofiles set battery power-saver` |
| `flakeos setup` | Interactive setup wizards | `flakeos setup hostname` |
| `flakeos security` | Passwords, login, sudo, remote access, and Secure Boot | `flakeos security fingerprint` |
| `flakeos agent` | Coding agents, accounts, local models | `flakeos agent account list` |
| `flakeos reminder` | Desktop notification reminders | `flakeos reminder 15 "Pickup Jack"` |
| `flakeos update` / `snapshot` | System updates and snapshots | `flakeos update` |

## Configuration Locations

Hyprland config lives in `~/.config/hypr/` — see [`hyprland.md`](hyprland.md).
The FlakeOS shell (bar, notifications, plugins, idle) is configured in
`~/.config/flakeos/shell.json` — see [`shell.md`](shell.md).

### Terminals

```
~/.config/alacritty/alacritty.toml
~/.config/foot/foot.ini
~/.config/kitty/kitty.conf
~/.config/ghostty/config
```

**Command:** `flakeos restart terminal`

### Other Configs

| App | Location |
|-----|----------|
| btop | `~/.config/btop/btop.conf` |
| fastfetch | `/etc/fastfetch/config.jsonc` default; `~/.config/fastfetch/config.jsonc` user override |
| lazygit | `~/.config/lazygit/config.yml` |
| starship | `~/.config/starship.toml` |
| git | `~/.config/git/config` (name and email: `flakeos setup git`) |
| tmux | `~/.config/tmux/tmux.conf` (`flakeos restart tmux`) |
| Shell aliases and exports | `~/.bashrc` |
| Desktop environment variables | `~/.config/uwsm/env.d/` (see [`system.md`](system.md)) |
| Which app opens a file type | `~/.config/mimeapps.list` (see [`apps.md`](apps.md)) |

## Safe Customization Patterns

### Edit User Config Directly

For simple changes, edit the live path in `~/.config/`. If the config is a symlink to a regular file, write through the link and keep it in place. Before editing an existing config, record its device and inode and make a copy in a private, timestamped directory under `${XDG_STATE_HOME:-$HOME/.local/state}/flakeos/agent-backups/`. If the backup fails, stop before editing.

```bash
# 1. Read and back up the current config
config="$HOME/.config/hypr/bindings.lua"
backup_root="${XDG_STATE_HOME:-$HOME/.local/state}/flakeos/agent-backups"
[[ -f $config ]] &&
  original_id=$(stat -Lc '%d:%i' -- "$config") &&
  mkdir -p -- "$backup_root" &&
  backup_dir=$(mktemp -d -- "$backup_root/$(date +%Y%m%d-%H%M%S).XXXXXX") &&
  backup="$backup_dir/bindings.lua" &&
  cp -- "$config" "$backup" &&
  cat -- "$backup"

# 2. Edit the live config path only if its identity and contents still match
[[ -f $config && $(stat -Lc '%d:%i' -- "$config") == "$original_id" ]] &&
  cmp -s -- "$config" "$backup"

# 3. Apply changes
# - Hyprland: auto-reloads on save, but MUST validate with `hyprctl reload` and `hyprctl configerrors`
# - FlakeOS shell: shell.json and user plugin code under ~/.config/flakeos/plugins/ hot-reload on save
# - Menus/launcher: ~/.config/flakeos/extensions/flakeos-menu.jsonc hot-reloads on save
# - Terminals: apply with `flakeos restart terminal` (reloads running terminals; foot picks changes up in new windows)
```

After applying the edit, record the output of `stat -Lc '%d:%i' -- "$config"` as `edited_id` and the full output of `sha256sum < "$config"`, including the trailing `  -`, as `edited_checksum`. When giving the user the command below, include assignments for both recorded values and the two absolute paths, quoting each value so the command works in a new shell. Restore only when requested. If the guard fails, show what the restore would replace and ask before proceeding.

```bash
[[ -f $config && $(stat -Lc '%d:%i' -- "$config") == "$edited_id" &&
  $(sha256sum < "$config") == "$edited_checksum" ]] &&
  cp -- "$backup" "$config"
```

### Reset to Defaults -- ALWAYS SEEK USER CONFIRMATION BEFORE RUNNING

When customizations go wrong:

```bash
# Reset specific config (creates backup automatically)
flakeos refresh shell
flakeos refresh hyprland

# The refresh command:
# 1. Backs up current config with timestamp
# 2. Copies default from $FLAKEOS_PATH/config/
# 3. Restarts the component where the refresh needs it (e.g. `refresh shell`)
```

## Verify Desktop Changes

- Read the running value or observe the requested behavior in the desktop.
- Read the saved setting and check that it matches the running state and the user's request.
- Report any mismatch or check you could not make.

## System Commands

```bash
flakeos update                  # Full system update
flakeos version                 # Show FlakeOS version
flakeos-debug --no-sudo --print # Debug info (ALWAYS use these flags)
flakeos system lock             # Lock screen
flakeos system shutdown         # Shutdown
flakeos system reboot           # Reboot
flakeos system logout           # Log out
flakeos system firmware         # Reboot into the BIOS/UEFI setup
flakeos system tiny on          # Reboot into Tiny (until: flakeos system tiny off)
```

**IMPORTANT:** Always run `flakeos-debug` with `--no-sudo --print` flags to avoid interactive sudo prompts that will hang the terminal.

## Troubleshooting

```bash
# Get debug information (ALWAYS use these flags to avoid interactive prompts)
flakeos-debug --no-sudo --print

# Reset specific config to defaults
flakeos refresh <app>

# Refresh specific config file
# config-file path is relative to ~/.config/
# eg. `flakeos refresh config hypr/hyprland.lua` will refresh ~/.config/hypr/hyprland.lua
flakeos refresh config <config-file>

# Reset every FlakeOS config in $HOME to defaults (destructive)
flakeos reinstall configs

# Reinstall all FlakeOS packages and reset every config (nuclear option;
# interactive, needs sudo and a visible terminal, offers a reboot)
flakeos reinstall
```

Both reinstalls wipe customizations: confirm with the user before running either.

## Decision Framework

When user requests system changes:

1. **Is it a stock flakeos command?** Use it directly
2. **Is it a config edit?** Edit in `~/.config/`, never `/usr/share/flakeos/`
3. **Is it a theme customization?** Follow [`theming.md`](theming.md); overlay or fork into `~/.config/flakeos/themes/`, never edit a stock theme
4. **Is it automation?** Follow [`hooks.md`](hooks.md); use `flakeos hook install` and the hook `.d` directories
5. **Is it a package install?** Prefer a curated `flakeos install ...` when one exists, else `flakeos pkg add <pkgs...>` (or `flakeos pkg aur add <pkgs...>` for AUR-only packages); see [`apps.md`](apps.md)
6. **Is it which app opens something?** Use `flakeos default ...` or `xdg-mime`; see [`apps.md`](apps.md)
7. **Is it an environment variable?** `~/.bashrc` for terminals, `~/.config/uwsm/env.d/` for the desktop; see [`system.md`](system.md)
8. **Is it built-in shell/plugin code?** Follow [`shell.md`](shell.md); clone it with `flakeos plugin clone`, never edit the packaged copy
9. **Unsure if command exists?** Run `flakeos commands` (or `flakeos <group> --help` for one group)

### Reminder Requests

When the user asks to set a reminder, use `flakeos reminder <minutes> [message]` directly. Convert natural language durations to minutes and title-case short reminder labels when appropriate.

```bash
flakeos reminder 15 "Pickup Jack"
flakeos reminder 60 "Check laundry"
flakeos reminder show
flakeos reminder clear
```

## Out of Scope

This skill intentionally does not cover FlakeOS source development. Do not use this skill for:
- Editing files in `/usr/share/flakeos/` (`bin/`, `config/`, `default/`, `shell/`, `themes/`, `migrations/`, etc.)
- Creating or editing migrations
- Running `flakeos dev ...` commands

## Example Requests

- "Change my theme to catppuccin" -> `flakeos theme set catppuccin`
- "Add a keybinding for Super+E to open file manager" -> Check existing bindings first, then use `o.rebind` to replace one or `o.bind` to add one in `~/.config/hypr/bindings.lua`
- "Configure my external monitor" -> `flakeos hyprland monitor scaling|resolution|rotate --monitor <name> ...`; edit `~/.config/hypr/monitors.lua` only for the extras in hyprland.md (disabled outputs, 10-bit, VRR, unlisted modes)
- "Make the window gaps smaller" -> Edit `~/.config/hypr/looknfeel.lua` (`flakeos hyprland window gaps toggle` turns them off entirely)
- "Make windows square" -> `flakeos hyprland corners sharp`
- "Turn on night light" -> `flakeos toggle nightlight` (for a schedule, see `system.md`: hyprsunset must also be started from `autostart.lua`)
- "Make Firefox my default browser" -> `flakeos default browser firefox` (installs it first if it's missing)
- "Use Ghostty instead of foot" -> `flakeos install terminal ghostty` (installs it and makes it the default)
- "Open PDFs in another app" -> `xdg-mime default <app>.desktop application/pdf`
- "Add YouTube as an app" -> `flakeos webapp install "YouTube" https://youtube.com <icon-url>`
- "Show a 12-hour clock" -> `flakeos bar set flakeos.clock format "h:mm AP"`
- "Move the bar to the bottom" -> `flakeos bar position bottom`
- "Keep my laptop awake" -> `flakeos toggle idle stay-awake`
- "Add a Danish keyboard layout" -> `kb_layout = "us,dk"` in `~/.config/hypr/input.lua` (or `flakeos setup keyboard`)
- "Set an environment variable for all apps" -> A file in `~/.config/uwsm/env.d/`, applied at next login
- "Make text bigger everywhere" -> `flakeos display text size <9-20>`
- "Set a reminder to pickup jack in 15 minutes" -> `flakeos reminder 15 "Pickup Jack"`
- "Show my reminders" -> `flakeos reminder show`
- "Clear all reminders" -> `flakeos reminder clear`
- "Customize the catppuccin theme colors" -> Overlay: put an edited `colors.toml` in `~/.config/flakeos/themes/catppuccin/`, then re-apply the theme (see `theming.md`)
- "Run a script every time I change themes" -> Install it with `flakeos hook install theme-set <script>`
- "Change how workspace labels are rendered" -> Clone `flakeos.workspaces`, which switches the bar to `<username>.workspaces`, then edit the clone
- "Lock after ten minutes" -> Set `idle.lock` to `600` in `~/.config/flakeos/shell.json`
- "Reset shell/bar to defaults" -> `flakeos refresh shell`
- "Record my screen" -> `flakeos screenrecord --fullscreen`, then `flakeos screenrecord --stop-recording` (see `capture.md`)
- "Report this bug to FlakeOS" -> Follow the flakeos-contribute skill

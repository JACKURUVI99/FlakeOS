# Themes, Backgrounds, and Fonts

Read this before changing themes, backgrounds, fonts, theme colors, app icons, or the boot screen.
Making a new theme follows the flakeos-make-theme skill.

## Theme Commands

```bash
flakeos theme list              # Show available themes
flakeos theme current           # Show current theme
flakeos theme set <name>        # Apply theme ("Tokyo Night" and "tokyo-night" both work)
flakeos theme bg next           # Cycle background
flakeos theme bg set <path>     # Use any image or video as the background
flakeos theme bg intro <enable|disable>  # Background intros
flakeos theme install <url>     # Install from git repo
```

Additional user backgrounds for any theme (stock or custom) go in
`~/.config/flakeos/backgrounds/<theme-slug>/`.

A theme installed from a git repo keeps everything but what runs code: its
`*.lua`, terminal configs, and `vscode.json` are regenerated from its
`colors.toml` instead, and named on stderr.

To change how FlakeOS themes an app for every theme, write the template rather
than the theme: `~/.config/flakeos/themed/<config-name>.tpl` overrides the
built-in one. See `docs/theming.md` in the FlakeOS repo.

## Customizing a Stock Theme

Never edit stock themes under `/usr/share/flakeos/themes/` — changes are lost
on update. Two safe options:

**Overlay (preferred for small tweaks):** create a user theme directory with
the SAME slug containing only the files you want to change. When the theme is
applied, the stock theme is copied first and your files win on top:

```bash
mkdir -p ~/.config/flakeos/themes/catppuccin
cp /usr/share/flakeos/themes/catppuccin/colors.toml ~/.config/flakeos/themes/catppuccin/
# Edit the copied colors.toml, then re-apply:
flakeos theme set catppuccin
```

**Fork:** copy the whole stock theme under a new name for a fully independent
variant:

```bash
cp -r /usr/share/flakeos/themes/catppuccin ~/.config/flakeos/themes/catppuccin-custom
# Edit ~/.config/flakeos/themes/catppuccin-custom/, then:
flakeos theme set catppuccin-custom
```

## Fonts

```bash
flakeos font list               # Available fonts
flakeos font current            # Current font
flakeos font set <name>         # Change the monospace font used everywhere
flakeos font cjk [jp|kr|sc|tc|hk|default]  # Glyph forms for Chinese, Japanese, and Korean text
```

`flakeos font list` shows installed Nerd Fonts; a new one comes from the menu's Install > Style > Font, or `flakeos install font <display-name> <package> <family>`.

## App Icons

Icon sets are chosen apart from themes:

```bash
flakeos icons list
flakeos icons set <name>
flakeos icons install <git-repo-url>
```

## Branding

The boot splash, its disk-unlock prompt and the login screen follow the theme's colors on their own. On Apple Silicon the disk-unlock prompt keeps FlakeOS's default look, and nothing themes it.

```bash
flakeos branding about <image|text|reset> # The logo shown by About (flakeos launch about)
flakeos branding screensaver <image|text|reset>
```

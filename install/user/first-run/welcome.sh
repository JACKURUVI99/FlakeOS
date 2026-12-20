# Toasts stack newest-on-top, so the theme invitation goes first to sit below
# the keybindings one.
flakeos-notification-send -u critical -g 󰸌 "$(flakeos-i18n firstRun.themeTitle)" \
  "$(flakeos-i18n firstRun.themeBody)" \
  --exec flakeos-shell shell summon flakeos.image-picker '{"source":"themes"}'

# The catalog entry holds a real newline, not a literal \n: the card renders the
# body as it arrives, and elides past three lines.
flakeos-notification-send -u critical -g  "$(flakeos-i18n firstRun.keybindingsTitle)" \
  "$(flakeos-i18n firstRun.keybindingsBody)" \
  --exec flakeos-menu-keybindings

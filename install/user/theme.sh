# Setup user theme folder and seed the default only when no theme exists yet.
mkdir -p ~/.config/flakeos/themes

# A theme made for this computer comes first, then the one the region names (docs/regions.md).
default_theme=$(flakeos-theme-default)

if [[ ! -s $HOME/.local/state/flakeos/current/theme.name ]]; then
  # iso-chroot and provision-owner both run without a live session to notify.
  if [[ ${FLAKEOS_SETUP_CONTEXT:-runtime} != "runtime" ]]; then
    FLAKEOS_THEME_HEADLESS=1 flakeos-theme-set "$default_theme"
    rm -f ~/.config/google-chrome/SingletonLock ~/.config/chromium/SingletonLock # otherwise archiso owns the browser singleton
  else
    flakeos-theme-set "$default_theme"
  fi
fi
flakeos-theme-set-pi --activate
flakeos-theme-set-fcitx5 --activate
# A headless theme set skips the retints, so the seeded config would keep its
# default icon theme until the first switch.
flakeos-theme-set-qt

mkdir -p ~/.config/btop/themes
ln -snf "$HOME/.local/state/flakeos/current/theme/btop.theme" ~/.config/btop/themes/current.theme

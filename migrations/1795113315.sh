echo "Restage the current theme so it picks up its packaged background loops"

# 1795093470 installed flakeos-themes-loops, but the current theme is a copy
# staged by flakeos-theme-set, so its loops only arrive with the next theme
# switch. Refreshing restages it without playing an intro.
theme=$(cat "$HOME/.local/state/flakeos/current/theme.name" 2>/dev/null || true)
staged_backgrounds="$HOME/.local/state/flakeos/current/theme/backgrounds"
if [[ -n $theme && -d /usr/share/flakeos/themes/$theme/backgrounds/loops && -d $staged_backgrounds && ! -d $staged_backgrounds/loops ]]; then
  flakeos-theme-refresh
fi

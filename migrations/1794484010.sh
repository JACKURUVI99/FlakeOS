echo "Draw FlakeOS's own app icons in the current theme's colors"

# The refresh draws the icons in the current theme's colors and links them over
# the packaged ones. A theme the user removed can't be refreshed; its icons come
# with the next theme they pick.
theme=$(cat "$HOME/.local/state/flakeos/current/theme.name" 2>/dev/null || true)
if [[ -n $theme && ( -d $FLAKEOS_PATH/themes/$theme || -d $HOME/.config/flakeos/themes/$theme ) ]]; then
  flakeos-theme-refresh
fi

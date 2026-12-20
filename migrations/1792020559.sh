echo "Theme the Fcitx candidate window with the current FlakeOS theme"

# Activation selects the theme; the refresh then renders it, since the current
# theme was staged before its template existed.
flakeos-theme-set-fcitx5 --activate
flakeos-theme-refresh

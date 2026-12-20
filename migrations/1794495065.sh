echo "Add Terminal and Browser to the app launcher"

# Only these two, so apps the user removed from the launcher stay removed.
mkdir -p ~/.local/share/applications
cp "$FLAKEOS_PATH/applications/flakeos-terminal.desktop" "$FLAKEOS_PATH/applications/flakeos-browser.desktop" ~/.local/share/applications/
update-desktop-database ~/.local/share/applications
flakeos-theme-set-icons || true

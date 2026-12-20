echo "Install the Tiny status bar"

# Tiny shows a status bar with flakeos-tiny-status, now a base package, so it
# works offline. A checkout can run ahead of the package.
if ! pacman -Si flakeos-tiny-status &>/dev/null; then
  echo "Waiting for the flakeos-tiny-status package to reach the repository" >&2
  exit 75
fi

flakeos-pkg-add flakeos-tiny-status

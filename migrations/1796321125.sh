echo "Install the Tiny launcher"

# Tiny opens apps with flakeos-tiny-launcher on Super+Space, now a base
# package, so it works offline. A checkout can run ahead of the package.
if ! pacman -Si flakeos-tiny-launcher &>/dev/null; then
  echo "Waiting for the flakeos-tiny-launcher package to reach the repository" >&2
  exit 75
fi

flakeos-pkg-add flakeos-tiny-launcher

echo "Generate themed shutdown icon for the current theme"

[[ ! -f /var/lib/flakeos/login/shutdown.png ]] || exit 0

if [[ ! -x /usr/bin/flakeos-theme-set-splash-colors || ! -x /usr/bin/flakeos-theme-set-splash-icon ]]; then
  echo "Waiting for flakeos update with flakeos-theme-set-splash"
  exit 75
fi

flakeos-theme-set-splash

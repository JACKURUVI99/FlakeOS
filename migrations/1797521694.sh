echo "Set the Wi-Fi regulatory country from the current time zone"

(( EUID == 0 )) || id -nG | grep -qw wheel || exit 0

if flakeos-pkg-present wireless-regdb &&
  grep -qsE '^[[:blank:]]*(export[[:blank:]]+)?WIRELESS_REGDOM=' /etc/conf.d/wireless-regdom; then
  exit 0
fi

if [[ ! -x /usr/bin/flakeos-apply-wifi-country ]] || ! sudo -n true 2>/dev/null; then
  echo "Waiting for the packaged Wi-Fi country helper and sudo authorization. Run the update or upgrade as a wheel user."
  exit 75
fi

flakeos-pkg-present wireless-regdb || sudo -n /usr/bin/flakeos-pkg-add wireless-regdb
sudo -n /usr/bin/flakeos-apply-wifi-country

echo "Switch single-kernel linux-flakeos systems to the prebuilt Intel IPU7 modules"

flakeos-pkg-present intel-ipu7-drivers-dkms linux-flakeos || exit 0

# The prebuilt driver has modules for linux-flakeos only.
pkgbases=$(cat /usr/lib/modules/*/pkgbase 2>/dev/null | sort -u || true)
[[ $pkgbases == "linux-flakeos" ]] || exit 0

hard_dependents=$(expac -Q '%n %D' | awk '
  {
    for (i = 2; i <= NF; i++) {
      if ($i ~ /^intel-ipu7-drivers-dkms([<>=]|$)/) {
        print $1
        break
      }
    }
  }
' | paste -sd ' ' -)
if [[ -n $hard_dependents ]]; then
  echo "Keeping intel-ipu7-drivers-dkms for packages that require it: $hard_dependents"
  exit 0
fi

kernel_version=$(expac -Q '%v' linux-flakeos)
# The driver package can have its own release number.
driver_targets_installed_kernel() {
  expac "$1" -l $'\n' '%D' linux-flakeos-ipu7 2>/dev/null | grep -Fx -- "linux-flakeos=$kernel_version" >/dev/null
}

reason_flag="--asdeps"
if pacman -Qqe intel-ipu7-drivers-dkms &>/dev/null; then
  reason_flag="--asexplicit"
fi

if ! driver_targets_installed_kernel -Q; then
  if ! driver_targets_installed_kernel -S1; then
    echo "Waiting for linux-flakeos-ipu7 matching linux-flakeos $kernel_version"
    exit 75
  fi

  sudo pacman -S --noconfirm "$reason_flag" linux-flakeos-ipu7
elif [[ $reason_flag == "--asexplicit" ]] && ! pacman -Qqe linux-flakeos-ipu7 &>/dev/null; then
  sudo pacman -D --asexplicit linux-flakeos-ipu7
fi

flakeos-state set reboot-required

# Both packages provide IPU7-DRIVERS-MODULE, so the camera keeps its dependency.
flakeos-pkg-drop intel-ipu7-drivers-dkms

for pkgbase in /usr/lib/modules/*/pkgbase; do
  [[ -f $pkgbase ]] || continue
  kver=$(basename "$(dirname "$pkgbase")")
  mod_path=$(modinfo -k "$kver" -n intel_ipu7 2>/dev/null || true)
  if [[ $mod_path == */updates/* ]]; then
    sudo depmod "$kver"
  fi
done

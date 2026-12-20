echo "Repair console-only keymaps for the native boot splash"

# The runtime package installs flakeos-splashd before migrations run.
# Respect the effective hooks, including local overrides that keep Plymouth.
hooks=$(bash -c 'source <(cat -- /etc/mkinitcpio.conf /etc/mkinitcpio.conf.d/*.conf 2>/dev/null) && echo " ${HOOKS[*]} "')
[[ $hooks == *" flakeos-splash "* && $hooks != *" systemd "* ]] || exit 0

source "$FLAKEOS_PATH/install/provisioning/setup-form.sh"
vconsole_keymap=$(unset KEYMAP XKBLAYOUT; . /etc/vconsole.conf 2>/dev/null || true; [[ -n ${XKBLAYOUT:-} ]] || printf %s "${KEYMAP:-}")
rebuild=/var/lib/flakeos/migrations/1796615272.rebuild
if vconsole_xkb=$(flakeos_keymap_xkb_settings "$vconsole_keymap"); then
  sudo install -Dm644 /dev/null "$rebuild"
  { [[ -z $(tail -c 1 /etc/vconsole.conf) ]] || echo; printf '%s\n' "$vconsole_xkb"; } | sudo tee -a /etc/vconsole.conf >/dev/null
fi

# The package hook may already have rebuilt the images with the old keymap.
if [[ -e $rebuild ]]; then
  flakeos-state set reboot-required
  if ! sudo flakeos-update-boot-splash; then
    echo "A boot image was not rebuilt. Fix the error above, then run flakeos-migrate again before rebooting." >&2
    exit 1
  fi
  sudo rm -f "$rebuild"
fi

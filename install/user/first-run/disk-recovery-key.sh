#!/bin/bash

set -e

# Show the sticky recovery-key notification whenever a newly enrolled recovery
# key is waiting to be saved in the user's password manager.
key_file="${XDG_STATE_HOME:-$HOME/.local/state}/flakeos/disk-recovery-key"
if [[ -f $key_file && ! -L $key_file && -s $key_file ]]; then
  title=$(flakeos-i18n firstRun.recoveryKeyTitle)
  flakeos-notification-dismiss "$title" || true
  flakeos-notification-send -u critical --sticky -g 󰒃 \
    "$title" \
    "$(flakeos-i18n firstRun.recoveryKeyBody)" \
    --exec flakeos-shell shell summon flakeos.recoverykey
fi

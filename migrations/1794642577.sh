echo "Open Slack with its own launcher again, now that Slack theme sync is gone"

# Theme sync replaced Slack's launcher with one that runs flakeos-launch-slack,
# which no longer exists. Slack 4.53 refuses the debugging pipe it relied on.
override="$HOME/.local/share/applications/slack.desktop"
if [[ -f $override ]] && grep -qE '^Exec=flakeos-launch-slack( |$)' "$override"; then
  if [[ -f $override.before-flakeos ]]; then
    mv "$override.before-flakeos" "$override"
  else
    rm "$override"
  fi
  update-desktop-database "${override%/*}"
fi
rm -rf "$HOME/.local/state/flakeos/slack"

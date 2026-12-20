echo "Move the agent account dispatchers to ~/.local/state/flakeos"

# ~/.local/share/flakeos is a link to /usr/share/flakeos on an install upgraded
# from FlakeOS 3, where the dispatchers can't be written. Any an earlier release
# wrote in the old directory stay: a session from before this has only those.
pam_env=/etc/security/pam_env.conf
if grep -qF '@{HOME}/.local/share/flakeos/agent-accounts/bin' "$pam_env"; then
  sudo sed -i 's|@{HOME}/\.local/share/flakeos/agent-accounts/bin|@{HOME}/.local/state/flakeos/agent-accounts/bin|' "$pam_env"
fi

flakeos-agent-account-dispatch

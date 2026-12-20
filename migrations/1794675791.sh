echo "Give the HP OmniBook 3 working speakers and microphones"

# See install/hardware/hp/fix-hp-omnibook-3-speakers.sh. The sound card comes
# with linux-flakeos-dtbs' OmniBook 3 tree, so it comes up from the next boot.
# Migrations run once per user, so a later user finds the package installed
# and leaves the machine as it is.
if ! flakeos-hw-aarch64-qualcomm || ! flakeos-hw-match "OmniBook 3 Laptop" || flakeos-pkg-present hp-omnibook-3-audio; then
  exit 0
fi

flakeos-pkg-add hp-omnibook-3-audio
flakeos-state set reboot-required

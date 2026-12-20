echo "Give the Acer Aspire 16 AI (A16-11M) working speakers and microphones"

# See install/hardware/acer/fix-acer-aspire-16-ai-speakers.sh. The sound card
# comes with linux-flakeos-dtbs' Aspire 16 AI tree, so it comes up from the
# next boot. Migrations run once per user, so a later user finds the package
# installed and leaves the machine as it is.
if ! flakeos-hw-aarch64-qualcomm || ! flakeos-hw-match "Aspire A16-11M" || flakeos-pkg-present acer-aspire-16-ai-audio; then
  exit 0
fi

flakeos-pkg-add acer-aspire-16-ai-audio
flakeos-state set reboot-required

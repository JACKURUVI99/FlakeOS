echo "Offer to switch the default browser from Chromium to Google Chrome"

[[ $(flakeos-cmd-default-browser) == "chromium.desktop" ]] || exit 0

# The update that brings this ends by asking for a reboot, and an offer shown
# now competes with that prompt. Make it at the next login instead, which also
# covers an update run from a TTY or over SSH.
flakeos-provision-next-boot add flakeos-default-browser-offer-chrome

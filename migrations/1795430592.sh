echo "Stop the Lenovo Yoga Slim 7x DSPs and Wi-Fi around hibernation, so it resumes"

# Existing installs predate the hibernation service the board setup installs.
flakeos-hw-aarch64-qualcomm && flakeos-hw-match "83ED" || exit 0
[[ ! -e /etc/systemd/system/yoga-slim7x-hibernate.service ]] || exit 0

sudo FLAKEOS_PATH="$FLAKEOS_PATH" bash "$FLAKEOS_PATH/install/hardware/lenovo/yoga-slim7x.sh"
sudo systemctl daemon-reload

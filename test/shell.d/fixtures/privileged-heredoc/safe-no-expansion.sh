cat <<EOF | sudo tee /etc/udev/rules.d/99-flakeos.rules >/dev/null
SUBSYSTEM=="power_supply", ATTR{type}=="Mains", RUN+="/usr/bin/flakeos-powerprofiles-set"
EOF

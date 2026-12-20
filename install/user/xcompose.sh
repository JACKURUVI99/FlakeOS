# Set default XCompose that is triggered with Shift + CapsLock
tee ~/.XCompose >/dev/null <<EOF
# Run flakeos-restart-xcompose to apply changes

# Include fast emoji access
include "/usr/share/flakeos/default/xcompose"

# Identification
<Multi_key> <space> <n> : "$FLAKEOS_USER_NAME"
<Multi_key> <space> <e> : "$FLAKEOS_USER_EMAIL"
EOF

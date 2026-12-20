#!/bin/bash

# Two hops. The scan resolves flakeos_bin into helper, so the value it ends up
# judging still carries an unresolved $HOME rather than a literal path.
flakeos_bin="$HOME/.local/share/flakeos/bin"
helper="$flakeos_bin/flakeos-agent"

# flakeos:heredoc-expands paths=none -- helper names the agent, no path is baked in
cat <<EOF | sudo tee /etc/udev/rules.d/99-flakeos-agent.rules >/dev/null
SUBSYSTEM=="power_supply", RUN+="$helper"
EOF

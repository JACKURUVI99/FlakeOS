#!/bin/bash

# flakeos:heredoc-expands paths=none -- review regression fixture
sudo tee /etc/flakeos/review.conf >/dev/null <<EOF
ExecStart=${target:-$HOME/.local/bin/payload}
EOF

#!/bin/bash

cat <<EOF | \
  sudo tee /etc/flakeos/review.conf
ExecStart=$HOME/.local/bin/payload
EOF

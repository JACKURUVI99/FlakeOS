#!/bin/bash

cat <<EOF >/tmp/flakeos-review-unit
[Service]
ExecStart=$HOME/.local/bin/payload
EOF
sudo install -m 644 /tmp/flakeos-review-unit /etc/systemd/system/review.service

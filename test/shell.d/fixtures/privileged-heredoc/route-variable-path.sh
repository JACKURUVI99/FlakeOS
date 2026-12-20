DROP_IN=/etc/systemd/system/flakeos-agent.service.d/override.conf

cat <<EOF | sudo tee "$DROP_IN" >/dev/null
[Service]
ExecStart=$FLAKEOS_PATH/bin/flakeos-agent
EOF

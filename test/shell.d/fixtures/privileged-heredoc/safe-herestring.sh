resolved="RemoteCommand none"

grep -qvi '^remotecommand none$' <<<"$resolved" || true

sudo tee /etc/flakeos/plain.conf >/dev/null <<'EOF'
ok=1
EOF

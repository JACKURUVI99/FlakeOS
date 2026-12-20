tmp=$(mktemp)

cat >"$tmp" <<EOF
#!/bin/bash
exec "$HOME/.local/share/flakeos/bin/flakeos-agent" "$@"
EOF

sudo install -m 0755 "$tmp" /usr/local/bin/flakeos-agent-shim

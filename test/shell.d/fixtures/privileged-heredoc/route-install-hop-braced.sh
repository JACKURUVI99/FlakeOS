tmp=/tmp/flakeos-generated
cat >"$tmp" <<EOF
command=$HOME/.local/share/flakeos/bin/example
EOF
sudo install -m644 "${tmp}" /etc/flakeos/example.conf

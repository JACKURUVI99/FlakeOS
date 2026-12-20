tmp=/tmp/flakeos-generated
copy=$tmp
cat >"$tmp" <<EOF
command=$HOME/.local/share/flakeos/bin/example
EOF
sudo install -m644 "$copy" /etc/flakeos/example.conf

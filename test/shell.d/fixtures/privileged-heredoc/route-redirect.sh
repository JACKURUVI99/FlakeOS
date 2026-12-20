# A plain redirect into /etc, no sudo: the command re-execs itself as root.
cat >/etc/flakeos/agent.conf <<EOF
helper=$HOME/.local/share/flakeos/bin/flakeos-agent
EOF

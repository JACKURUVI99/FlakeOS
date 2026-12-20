# `>|` is a plain redirect with noclobber overridden, not a redirect into a pipe.
cat >|/etc/flakeos/agent.conf <<EOF
helper=$HOME/.local/share/flakeos/bin/flakeos-agent
EOF

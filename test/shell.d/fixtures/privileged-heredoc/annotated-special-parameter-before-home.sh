# flakeos:heredoc-expands paths=none -- the positional argument is a scalar
sudo tee /etc/flakeos/example.conf <<EOF
argument=$1
command=$HOME/.local/share/flakeos/bin/example
EOF

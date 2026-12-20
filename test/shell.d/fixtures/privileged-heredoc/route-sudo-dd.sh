sudo dd status=none of=/etc/flakeos/boot.conf <<EOF
cmdline=$boot_params
EOF

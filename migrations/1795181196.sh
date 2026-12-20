echo "Relink agent skills for the flakeos-diagnose-crash rename"

# diagnose-crash became flakeos-diagnose-crash. Relinking drops the links to
# the old name and adds the new one.
"$FLAKEOS_PATH/bin/flakeos-agent-skills-link"

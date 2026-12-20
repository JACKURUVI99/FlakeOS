echo "Relink agent skills for the flakeos-make-* and flakeos-contribute skills"

# web-game and flakeos-app became flakeos-make-game and flakeos-make-app, and
# flakeos-make-theme, flakeos-make-plugin and flakeos-contribute are new.
# Relinking drops the links to the old names and adds the new ones.
"$FLAKEOS_PATH/bin/flakeos-agent-skills-link"

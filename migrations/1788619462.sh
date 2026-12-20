echo "Hand Hermes Desktop the FlakeOS theme as a skin"

# Only the app FlakeOS installed under Install > AI follows the theme by itself.
# A Hermes the user set up some other way keeps whatever skin they chose.
flakeos-pkg-present hermes-desktop || exit 0

# The same hand-over a fresh install does. A Hermes that is not ready or refuses
# the write is reported and done with there; only FlakeOS's own failures return.
flakeos-theme-set-hermes --activate

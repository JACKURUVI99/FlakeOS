# A language the install media preset (/etc/flakeos/language) becomes this
# user's desktop language; the system step generated its locale.
code=
[[ -r /etc/flakeos/language ]] && read -r code </etc/flakeos/language
if [[ -n $code ]]; then
  "$FLAKEOS_PATH/bin/flakeos-language" seed "$code" || echo "Could not set the preset language $code" >&2
fi

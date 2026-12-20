#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export PATH="$ROOT/bin:$PATH"
# Reload this session's Hyprland, as a desktop does, even when run over ssh.
export HYPRLAND_INSTANCE_SIGNATURE=test

require_command jq
require_command lua
require_command python3

jq empty "$ROOT/config/flakeos/shell.json"
pass "default shell.json is valid JSON"

jq -e '.version == 1 and ([.bar.layout[("left", "centerBegin", "center", "centerEnd", "right")] | type == "array"] | all)' "$ROOT/config/flakeos/shell.json" >/dev/null
pass "default shell.json has versioned bar layout"

# Every CLI write goes through the normalizer, which keeps every bar section a
# list, the ones beside the center box included.
normalized=$(FLAKEOS_PATH="$ROOT" bash -c 'source "$FLAKEOS_PATH/bin/flakeos-shell-config" && jq -c "$NORMALIZE | .bar.layout" <<<"{\"bar\":{\"layout\":{\"centerBegin\":null}}}"')
[[ $normalized == '{"centerBegin":[],"left":[],"center":[],"centerEnd":[],"right":[]}' ]] ||
  fail "shell config normalizer keeps every bar section a list" "$normalized"
pass "shell config normalizer keeps every bar section a list"

ROOT="$ROOT" python3 <<'PY'
import json
import os
import sys
from pathlib import Path

root = Path(os.environ["ROOT"])
config = json.loads((root / "config/flakeos/shell.json").read_text())
manifests = {}
for manifest_path in (root / "shell/plugins").glob("**/*.manifest.json"):
  data = json.loads(manifest_path.read_text())
  manifests[data.get("id", "")] = (manifest_path, data)
for manifest_path in (root / "shell/plugins").glob("**/manifest.json"):
  data = json.loads(manifest_path.read_text())
  manifests[data.get("id", "")] = (manifest_path, data)

entries = []
for section in ("left", "centerBegin", "center", "centerEnd", "right"):
  entries.extend(config["bar"]["layout"][section])

missing = []
bad = []
for entry in entries:
  widget_id = entry["id"] if isinstance(entry, dict) else str(entry)
  if not widget_id.startswith("flakeos."):
    continue

  row = manifests.get(widget_id)
  if row is None:
    missing.append(widget_id)
    continue
  manifest_path, manifest = row

  if "bar-widget" not in manifest.get("kinds", []):
    bad.append(f"{widget_id}: missing bar-widget kind")
  entry_point = manifest.get("entryPoints", {}).get("barWidget")
  if not entry_point:
    bad.append(f"{widget_id}: missing barWidget entry point")
  elif not (manifest_path.parent / entry_point).exists():
    bad.append(f"{widget_id}: missing {entry_point}")

if missing or bad:
  for item in missing:
    print(f"missing manifest for {item}", file=sys.stderr)
  for item in bad:
    print(item, file=sys.stderr)
  sys.exit(1)
PY
pass "default bar widget ids resolve to manifests and entry points"

# The PKGBUILDs live in the flakeos-pkgs checkout, wherever this machine keeps it.
if find_flakeos_pkgs; then
  ROOT="$ROOT" FLAKEOS_PKGS_ROOT="$FLAKEOS_PKGS_ROOT" python3 <<'PY'
import os
import re
import sys
from pathlib import Path

root = Path(os.environ["ROOT"])
pkgs_root = Path(os.environ["FLAKEOS_PKGS_ROOT"])
settings_pkgbuild_path = pkgs_root / "flakeos-settings/PKGBUILD"
flakeos_pkgbuild_path = pkgs_root / "flakeos/PKGBUILD"
if not settings_pkgbuild_path.exists():
  settings_pkgbuild_path = pkgs_root / "flakeos-settings-dev/PKGBUILD"
if not flakeos_pkgbuild_path.exists():
  flakeos_pkgbuild_path = pkgs_root / "flakeos-dev/PKGBUILD"
pkgbuild = settings_pkgbuild_path.read_text()
flakeos_pkgbuild = flakeos_pkgbuild_path.read_text()
errors = []
package_defaults = [
  ("default/uwsm/env.d/10-flakeos", "/usr/share/uwsm/env.d/10-flakeos", "uwsm/env"),
  ("default/uwsm/default", None, "uwsm/default"),
  ("default/environment.d/10-flakeos-fcitx.conf", "/usr/lib/environment.d/10-flakeos-fcitx.conf", "environment.d/fcitx.conf"),
  ("default/fontconfig/conf.avail/50-flakeos.conf", "/usr/share/fontconfig/conf.avail/50-flakeos.conf", "fontconfig/fonts.conf"),
  ("default/xdg-terminal-exec/hyprland-xdg-terminals.list", "/usr/share/xdg-terminal-exec/hyprland-xdg-terminals.list", "xdg-terminals.list"),
  ("default/applications/mimeapps.list", "/usr/share/applications/mimeapps.list", "mimeapps.list"),
  ("etc/fastfetch/config.jsonc", "/etc/fastfetch/config.jsonc", "fastfetch/config.jsonc"),
  ("default/systemd/user/bt-agent.service", "/usr/lib/systemd/user/bt-agent.service", "systemd/user/bt-agent.service"),
  ("default/systemd/user/flakeos-sleep-lock.service", "/usr/lib/systemd/user/flakeos-sleep-lock.service", "systemd/user/flakeos-sleep-lock.service"),
  ("default/systemd/user/flakeos-recover-internal-monitor.service", "/usr/lib/systemd/user/flakeos-recover-internal-monitor.service", "systemd/user/flakeos-recover-internal-monitor.service"),
  ("default/systemd/user/flakeos-migrate-notify.service", "/usr/lib/systemd/user/flakeos-migrate-notify.service", "systemd/user/flakeos-migrate-notify.service"),
  ("default/systemd/user/flakeos-tailscale-receive.service", "/usr/lib/systemd/user/flakeos-tailscale-receive.service", "systemd/user/flakeos-tailscale-receive.service"),
  ("default/systemd/user/flakeos-fcitx5.service", "/usr/lib/systemd/user/flakeos-fcitx5.service", "systemd/user/flakeos-fcitx5.service"),
  ("default/systemd/user/flakeos-crash-watch.service", "/usr/lib/systemd/user/flakeos-crash-watch.service", "systemd/user/flakeos-crash-watch.service"),
  ("default/systemd/user/flakeos-clock-resync.service", "/usr/lib/systemd/user/flakeos-clock-resync.service", "systemd/user/flakeos-clock-resync.service"),
  ("default/systemd/user/flakeos-clock-resync.timer", "/usr/lib/systemd/user/flakeos-clock-resync.timer", "systemd/user/flakeos-clock-resync.timer"),
  ("default/systemd/user/wireplumber.service.d/10-flakeos-camera-access.conf", "/usr/lib/systemd/user/wireplumber.service.d/10-flakeos-camera-access.conf", "systemd/user/wireplumber.service.d/10-flakeos-camera-access.conf"),
  ("default/systemd/user/wireplumber.service.d/20-flakeos-soundwire.conf", "/usr/lib/systemd/user/wireplumber.service.d/20-flakeos-soundwire.conf", "systemd/user/wireplumber.service.d/20-flakeos-soundwire.conf"),
  ("default/systemd/zram-generator.conf.d/90-flakeos.conf", "/usr/lib/systemd/zram-generator.conf.d/90-flakeos.conf", "systemd/zram-generator.conf.d/90-flakeos.conf"),
  ("default/systemd/timesyncd.conf.d/10-flakeos.conf", "/usr/lib/systemd/timesyncd.conf.d/10-flakeos.conf", "systemd/timesyncd.conf.d/10-flakeos.conf"),
  ("default/systemd/system/plocate-updatedb.service.d/10-flakeos.conf", "/usr/lib/systemd/system/plocate-updatedb.service.d/10-flakeos.conf", "systemd/system/plocate-updatedb.service.d/10-flakeos.conf"),
  ("default/fonts/flakeos/flakeos.ttf", "/usr/share/fonts/flakeos/flakeos.ttf", "flakeos.ttf"),
  ("default/snapper/root", "/etc/snapper/config-templates/flakeos", "snapper/root"),
]

for source, destination, legacy in package_defaults:
  if not (root / source).exists():
    errors.append(f"missing package default source: {source}")
  if (root / "config" / legacy).exists():
    errors.append(f"legacy path still in config/: {legacy}")
  if destination and (source not in pkgbuild or destination not in pkgbuild):
    errors.append(f"PKGBUILD does not explicitly install {source} -> {destination}")

# A user unit has to be on the machine before anything turns it on: shipped in
# /usr/lib/systemd/user, or copied out of default/ by the command enabling it.
def installs_first(text):
  source = re.search(r'(\w+)="[^"\n]*default/systemd/user/', text)
  held = rf"|\$\{{?{source[1]}\b" if source else ""
  copy = re.search(rf"^[ \t]*(?:sudo[ \t]+)?(?:install|cp)\b[^\n]*(?:default/systemd/user/{held})", text, re.MULTILINE)
  enable = text.find("systemctl --user enable")
  return bool(copy) and (enable < 0 or copy.start() < enable)

named = 'unit="$FLAKEOS_PATH/default/systemd/user/a.service"\n'
if installs_first(named + "systemctl --user enable a.service\n"):
  errors.append("unit check accepts a command that names a unit's source but never installs it")
if installs_first(named + 'systemctl --user enable a.service\ninstall -Dm644 "$unit" "$target"\n'):
  errors.append("unit check accepts a command that installs a unit after enabling it")

scripts = [path.read_text(errors="ignore") for folder in ("bin", "install", "migrations")
           for path in (root / folder).rglob("*") if path.is_file()]
for unit in sorted(path.name for path in (root / "default/systemd/user").glob("*.service")):
  if f"/usr/lib/systemd/user/{unit}" in pkgbuild:
    continue
  named = [text for text in scripts if unit in text]
  if not any(installs_first(text) for text in named):
    errors.append(f"PKGBUILD does not ship default/systemd/user/{unit} and no command installs it")
  elif any("systemctl --user enable" in text and not installs_first(text) for text in named):
    errors.append(f"{unit} is enabled without being shipped by PKGBUILD or installed first")

# Existing users have an absolute wants symlink to the old unit path, and the
# migration that repoints it only runs for users who run an update -- the
# opposite of who the notifier is for. Dropping this alias strands them.
notify_alias = 'ln -sfn flakeos-migrate-notify.service "$pkgdir/usr/lib/systemd/user/flakeos-update-user-notify.service"'
if notify_alias not in pkgbuild:
  errors.append(
    "PKGBUILD does not ship the flakeos-update-user-notify.service compatibility "
    "alias, so users who have not run migration 1785095882 lose the login notifier"
  )

alpm_hooks = [
  "00-flakeos-update-guard.hook",
  "10-flakeos-hyprland-reload-pause.hook",
  "90-flakeos-hyprland-reload-resume.hook",
  "90-flakeos-boot-splash.hook",
]
for hook in alpm_hooks:
  source = f"default/libalpm/hooks/{hook}"
  destination = f"/usr/share/libalpm/hooks/{hook}"
  if not (root / source).exists():
    errors.append(f"missing package default source: {source}")
  if source not in flakeos_pkgbuild or destination not in flakeos_pkgbuild:
    errors.append(f"flakeos PKGBUILD does not install {source} -> {destination}")

if errors:
  print("\n".join(errors), file=sys.stderr)
  sys.exit(1)
PY
  pass "package-owned defaults live outside config"
else
  skip "package-owned defaults live outside config: needs the flakeos-pkgs checkout; set FLAKEOS_PKGS_PATH to it"
fi

FLAKEOS_PATH="$ROOT" lua - <<'LUA' || fail "Hyprland bootstrap reloads cached FlakeOS config modules"
package.loaded["default.hypr.flakeos"] = true
package.loaded["default.hypr.require_optional"] = true
package.loaded["hypr.looknfeel"] = true
package.loaded["flakeos.current.theme.hyprland"] = true
package.loaded["unrelated.module"] = true

dofile(os.getenv("FLAKEOS_PATH") .. "/default/hypr/bootstrap.lua")

assert(package.loaded["default.hypr.flakeos"] == nil)
assert(package.loaded["default.hypr.require_optional"] == nil)
assert(package.loaded["hypr.looknfeel"] == nil)
assert(package.loaded["flakeos.current.theme.hyprland"] == nil)
assert(package.loaded["unrelated.module"] == true)
LUA
pass "Hyprland bootstrap reloads cached FlakeOS config modules"

TMPDIR=$(mktemp -d)
mkdir -p "$TMPDIR/home/.config/flakeos"
# The bar keeps its blur toggle where Hyprland reads it, under XDG_STATE_HOME,
# so that points into the test home too.
export XDG_STATE_HOME="$TMPDIR/home/.local/state"

ipc_mock_bin="$TMPDIR/ipc-mock"
mkdir -p "$ipc_mock_bin"
cat >"$ipc_mock_bin/flakeos-shell" <<'SH'
#!/bin/bash
set -euo pipefail

mkdir -p "$HOME/.local/state/flakeos"
printf '%s\n' "$*" >>"$HOME/.local/state/flakeos/shell-ipc-calls"
printf 'ok\n'
SH
chmod +x "$ipc_mock_bin/flakeos-shell"
export PATH="$ipc_mock_bin:$PATH"

cat >"$TMPDIR/home/.config/flakeos/shell.json" <<'JSON'
{
  "version": 1,
  "bar": {
    "layout": {
      "left": [{ "id": "flakeos.menu" }, { "id": "flakeos.workspaces" }, { "id": "flakeos.active-window" }],
      "center": [{ "id": "flakeos.clock" }, { "id": "flakeos.weather" }, { "id": "flakeos.system-update" }, { "id": "flakeos.tailscale" }],
      "right": [{ "id": "flakeos.tray" }, { "id": "flakeos.microphone" }, { "id": "flakeos.bluetooth" }]
    }
  },
  "plugins": []
}
JSON

mkdir -p "$TMPDIR/home/.config/flakeos/plugins/local.demo-bar"
cat >"$TMPDIR/home/.config/flakeos/plugins/local.demo-bar/manifest.json" <<'JSON'
{
  "schemaVersion": 1,
  "id": "local.demo-bar",
  "name": "Demo bar",
  "version": "1.0.0",
  "author": "Test",
  "description": "Replacement bar for config tests",
  "kinds": ["bar"],
  "entryPoints": { "bar": "Bar.qml" }
}
JSON
touch "$TMPDIR/home/.config/flakeos/plugins/local.demo-bar/Bar.qml"

if HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar use local.nonexistent-bar 2>/dev/null; then
  fail "bar use accepted an unknown bar option"
fi
pass "bar use rejects an unknown bar option"

HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar use local.demo-bar
jq -e '.bar.id == "local.demo-bar"' "$TMPDIR/home/.config/flakeos/shell.json" >/dev/null
pass "shell config selects a bar option"

HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar reset
jq -e '.bar.id == null' "$TMPDIR/home/.config/flakeos/shell.json" >/dev/null
pass "shell config resets to built-in bar option"

HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar move flakeos.active-window right
grep -Fqx 'shell moveBarWidget flakeos.active-window {"section":"right"}' \
  "$TMPDIR/home/.local/state/flakeos/shell-ipc-calls"
pass "bar move accepts a positional target section"

HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar move flakeos.active-window left
grep -Fqx 'shell moveBarWidget flakeos.active-window {"section":"left"}' \
  "$TMPDIR/home/.local/state/flakeos/shell-ipc-calls"
pass "bar move can restore a widget with positional syntax"

if HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar move flakeos.active-window left --section right 2>/dev/null; then
  fail "bar move accepted positional and flagged target sections"
fi
pass "bar move rejects conflicting target section syntax"

HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar position bottom
jq -e '
  .bar.position == "bottom" and
  .plugins == []
' "$TMPDIR/home/.config/flakeos/shell.json" >/dev/null
pass "shell config sets bar position"

HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar transparent true
jq -e '
  .bar.background == "none" and
  .bar.position == "bottom" and
  .plugins == []
' "$TMPDIR/home/.config/flakeos/shell.json" >/dev/null
pass "shell config sets bar transparency"

HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar transparent toggle
jq -e '.bar.background == "opaque"' "$TMPDIR/home/.config/flakeos/shell.json" >/dev/null
pass "shell config toggles bar transparency"

# The bar background is opaque, glassy or none. A glassy bar needs Hyprland's
# blur, so the bar-glassy toggle follows it.
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"%s/hyprctl.log"\n' "$TMPDIR" >"$ipc_mock_bin/hyprctl"
chmod +x "$ipc_mock_bin/hyprctl"
glass_toggle="$TMPDIR/home/.local/state/flakeos/toggles/hypr/bar-glassy.lua"
bar_background() { HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar background "$@"; }

bar_background opaque >/dev/null
[[ $(bar_background) == "opaque" ]] || fail "an opaque bar background is reported"
bar_background glassy >/dev/null
jq -e '.bar.background == "glassy"' "$TMPDIR/home/.config/flakeos/shell.json" >/dev/null ||
  fail "shell config sets a glassy bar"
[[ $(bar_background) == "glassy" ]] || fail "a glassy bar background is reported"
[[ -f $glass_toggle ]] || fail "a glassy bar turns on Hyprland's blur behind it"
grep -qx 'reload' "$TMPDIR/hyprctl.log" || fail "a glassy bar reloads Hyprland"
bar_background none >/dev/null
jq -e '.bar.background == "none"' "$TMPDIR/home/.config/flakeos/shell.json" >/dev/null ||
  fail "a bar without a background is stored as none"
[[ ! -f $glass_toggle ]] || fail "a bar without a background turns Hyprland's blur off again"
pass "shell config sets the bar background, and Hyprland's blur follows a glassy one"

seen=()
for _ in 1 2 3; do
  bar_background cycle >/dev/null
  seen+=("$(bar_background)")
done
[[ ${seen[*]} == "glassy opaque none" ]] || fail "the bar background cycles from clear to glassy to opaque and around" "${seen[*]}"
if bar_background frosted 2>/dev/null; then
  fail "an unknown bar background is refused"
fi
: >"$TMPDIR/hyprctl.log"
bar_background opaque >/dev/null
[[ ! -s $TMPDIR/hyprctl.log ]] || fail "Hyprland reloads only when the bar's glass changes"
pass "the bar background cycles through its looks and refuses unknown ones"

# transparent stays for scripts written against it: true is none, false opaque.
bar_background glassy >/dev/null
HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar transparent true >/dev/null
[[ $(bar_background) == "none" ]] || fail "transparent true leaves the bar without a background"
HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar transparent toggle >/dev/null
[[ $(bar_background) == "opaque" ]] || fail "toggling transparency off makes the bar opaque"
# A shell.json from before background says transparent, which reads as none
# when true and opaque when false, and is dropped once a background is set.
# Omitting both falls back to none.
jq '.bar.transparent = true | del(.bar.background)' "$TMPDIR/home/.config/flakeos/shell.json" >"$TMPDIR/legacy.json" &&
  mv "$TMPDIR/legacy.json" "$TMPDIR/home/.config/flakeos/shell.json"
[[ $(bar_background) == "none" ]] || fail "an older transparent bar reads as no background"
jq '.bar.transparent = false | del(.bar.background)' "$TMPDIR/home/.config/flakeos/shell.json" >"$TMPDIR/legacy.json" &&
  mv "$TMPDIR/legacy.json" "$TMPDIR/home/.config/flakeos/shell.json"
[[ $(bar_background) == "opaque" ]] || fail "an older opaque bar reads as opaque"
jq 'del(.bar.background, .bar.transparent)' "$TMPDIR/home/.config/flakeos/shell.json" >"$TMPDIR/legacy.json" &&
  mv "$TMPDIR/legacy.json" "$TMPDIR/home/.config/flakeos/shell.json"
[[ $(bar_background) == "none" ]] || fail "a bar without a background key defaults to none"
bar_background glassy >/dev/null
jq -e '.bar.background == "glassy" and (.bar | has("transparent") | not)' "$TMPDIR/home/.config/flakeos/shell.json" >/dev/null ||
  fail "setting a background drops the older transparent flag"
pass "the older transparent form still sets and reads as the bar background"

# Restoring the default bar also restores its clear background, and the blur
# behind a glassy one goes with it.
bar_background glassy >/dev/null
[[ -f $glass_toggle ]] || fail "a glassy bar has its blur on before defaults"
HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar defaults >/dev/null
[[ $(bar_background) == "none" && ! -f $glass_toggle ]] || fail "flakeos bar defaults restores the clear background and turns a glassy bar's blur off"
pass "restoring the default bar restores the clear background and turns a glassy bar's blur off"

# A background set by editing shell.json gets its blur when the shell syncs it.
jq '.bar.background = "glassy"' "$TMPDIR/home/.config/flakeos/shell.json" >"$TMPDIR/edited.json" &&
  mv "$TMPDIR/edited.json" "$TMPDIR/home/.config/flakeos/shell.json"
HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar sync-glass
[[ -f $glass_toggle ]] || fail "syncing a hand-edited glassy bar turns its blur on"
jq '.bar.background = "opaque"' "$TMPDIR/home/.config/flakeos/shell.json" >"$TMPDIR/edited.json" &&
  mv "$TMPDIR/edited.json" "$TMPDIR/home/.config/flakeos/shell.json"
HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar sync-glass
[[ ! -f $glass_toggle ]] || fail "syncing a hand-edited opaque bar turns its blur off"
pass "a bar background edited into shell.json gets its blur synced"

# A glassy bar whose blur can't be turned on keeps the background it had.
toggles_dir="${glass_toggle%/*}"
chmod a-w "$toggles_dir"
if bar_background glassy >/dev/null 2>&1; then
  chmod u+w "$toggles_dir"
  fail "a bar whose blur can't be turned on reports failure"
fi
chmod u+w "$toggles_dir"
[[ $(bar_background) == "opaque" && ! -f $glass_toggle ]] || fail "a bar whose blur can't be turned on keeps its old background" "$(bar_background)"
pass "a bar whose blur can't change keeps its old background"

# A clear bar picks whichever theme color reads over the wallpaper, and asks
# for a soft mist when neither holds legible contrast.
if command -v magick >/dev/null; then
  bar_text_over() {
    magick -size 64x64 "xc:$1" "$TMPDIR/wallpaper.png"
    flakeos-bar-text-color top 26 "#a9b1d6" "#1a1b26" --background "$TMPDIR/wallpaper.png" --screen 1920x1080
  }

  [[ $(bar_text_over "#1a1b26") == "#a9b1d6" ]] || fail "legible theme text stays as it is on a clear bar" "$(bar_text_over "#1a1b26")"
  [[ $(bar_text_over "#e8e8f0") == "#1a1b26" ]] || fail "light wallpaper switches a clear bar to the dark theme color" "$(bar_text_over "#e8e8f0")"
  [[ $(bar_text_over "#595c6e") == "mist" ]] || fail "low-contrast mid-tone wallpaper requests a soft mist" "$(bar_text_over "#595c6e")"
  pass "a clear bar picks a legible theme color or requests a soft mist over the wallpaper"
fi

HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar set flakeos.bluetooth enabled false --json
grep -Fqx 'shell setBarWidget flakeos.bluetooth enabled false {}' \
  "$TMPDIR/home/.local/state/flakeos/shell-ipc-calls"
pass "bar set accepts false JSON values"

HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar set flakeos.bluetooth optional null --json
grep -Fqx 'shell setBarWidget flakeos.bluetooth optional null {}' \
  "$TMPDIR/home/.local/state/flakeos/shell-ipc-calls"
pass "bar set accepts null JSON values"

if HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar set flakeos.bluetooth broken '{' --json 2>/dev/null; then
  fail "bar set accepted malformed JSON"
fi
pass "bar set rejects malformed JSON"

if HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" flakeos-bar set flakeos.bluetooth broken 'false null' --json 2>/dev/null; then
  fail "bar set accepted multiple JSON values"
fi
pass "bar set rejects multiple JSON values"

mock_bin="$TMPDIR/mock-bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/flakeos-refresh-config" <<'SH'
#!/bin/bash
set -euo pipefail

relative_path="${1:-}"
[[ -n $relative_path ]] || exit 1
mkdir -p "$HOME/.config/$(dirname "$relative_path")"
cp "$FLAKEOS_PATH/config/$relative_path" "$HOME/.config/$relative_path"
SH

cat >"$mock_bin/flakeos-restart-shell" <<'SH'
#!/bin/bash
set -euo pipefail

mkdir -p "$HOME/.local/state/flakeos"
touch "$HOME/.local/state/flakeos/restart-shell-called"
SH

cat >"$mock_bin/flakeos-shell" <<'SH'
#!/bin/bash
[[ ${FLAKEOS_TEST_SHELL_DOWN:-0} == "1" ]] && exit 1
printf 'ok\n'
SH

cat >"$mock_bin/flakeos-runs-dropbox" <<'SH'
#!/bin/bash
set -euo pipefail

[[ ${FLAKEOS_TEST_DROPBOX:-0} == "1" ]]
SH

cat >"$mock_bin/flakeos-runs-tailscale" <<'SH'
#!/bin/bash
set -euo pipefail

[[ ${FLAKEOS_TEST_TAILSCALE:-0} == "1" ]]
SH

chmod +x "$mock_bin"/*
mock_path="$mock_bin:$ROOT/bin:$PATH"

HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" PATH="$mock_path" FLAKEOS_TEST_DROPBOX=0 FLAKEOS_TEST_TAILSCALE=0 flakeos-bar defaults
jq -e --slurpfile defaults "$ROOT/config/flakeos/shell.json" '
  .bar == $defaults[0].bar and
  .plugins == []
' "$TMPDIR/home/.config/flakeos/shell.json" >/dev/null
pass "bar defaults restores the stock bar"

HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" PATH="$mock_path" FLAKEOS_TEST_DROPBOX=1 FLAKEOS_TEST_TAILSCALE=1 flakeos-bar defaults
jq -e '
  def ids: map(.id // .);
  (.bar.layout.right | ids) as $right |
  ($right | index("flakeos.tray")) as $tray |
  ($right | index("flakeos.tailscale") == $tray + 1) and
  ($right | index("flakeos.dropbox") == $tray + 2) and
  ([.bar.layout[]] | map(ids) | add | map(select(. == "flakeos.tailscale")) | length == 1)
' "$TMPDIR/home/.config/flakeos/shell.json" >/dev/null
pass "bar defaults places plugins for running optional services"

HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" PATH="$mock_path" \
  FLAKEOS_TEST_SHELL_DOWN=1 FLAKEOS_TEST_DROPBOX=1 FLAKEOS_TEST_TAILSCALE=1 \
  flakeos-bar defaults
jq -e '
  def ids: map(.id // .);
  (.bar.layout.right | ids) as $right |
  ($right | index("flakeos.tray")) as $tray |
  ($right | index("flakeos.tailscale") == $tray + 1) and
  ($right | index("flakeos.dropbox") == $tray + 2) and
  ([.bar.layout[]] | map(ids) | add | map(select(. == "flakeos.tailscale")) | length == 1)
' "$TMPDIR/home/.config/flakeos/shell.json" >/dev/null
pass "bar defaults places service widgets without a running shell"

HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" PATH="$mock_path" FLAKEOS_TEST_DROPBOX=0 FLAKEOS_TEST_TAILSCALE=0 flakeos-refresh-shell
jq -e '
  def ids: map(.id // .);
  ([.bar.layout[]] | map(ids) | add) as $all |
  ($all | index("flakeos.dropbox") == null) and
  ($all | index("flakeos.tailscale") == null)
' "$TMPDIR/home/.config/flakeos/shell.json" >/dev/null
pass "shell refresh keeps optional service widgets absent when services are unavailable"

HOME="$TMPDIR/home" FLAKEOS_PATH="$ROOT" PATH="$mock_path" FLAKEOS_TEST_DROPBOX=1 FLAKEOS_TEST_TAILSCALE=1 flakeos-refresh-shell
jq -e '
  def ids: map(.id // .);
  (.bar.layout.right | ids) as $right |
  ($right | index("flakeos.tray")) as $tray |
  ($right | index("flakeos.tailscale") == $tray + 1) and
  ($right | index("flakeos.dropbox") == $tray + 2) and
  ([.bar.layout[]] | map(ids) | add | map(select(. == "flakeos.tailscale")) | length == 1)
' "$TMPDIR/home/.config/flakeos/shell.json" >/dev/null
[[ -f $TMPDIR/home/.local/state/flakeos/restart-shell-called ]] || fail "shell refresh restarts shell"
pass "shell refresh places optional service widgets when services are available"

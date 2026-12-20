#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
git_log="$test_tmp/git.log"
mkdir -p "$stub_bin"

cat >"$stub_bin/checkupdates" <<'SH'
#!/bin/bash
case "${TEST_CHECKUPDATES:-updates}" in
  updates)
    printf 'linux 6.1-1 -> 6.1-2\nflakeos 4.0.0-1 -> 4.0.1-1\nflakeos-settings 4.0.0-1 -> 4.0.1-1\nflakeos-dev 4.1.0-1 -> 4.1.1-1\nflakeos-settings-dev 4.1.0-1 -> 4.1.1-1\n'
    exit 0
    ;;
  unrelated)
    printf 'linux 6.1-1 -> 6.1-2\n'
    ;;
  none)
    exit 2
    ;;
  fail)
    echo "check failed" >&2
    exit 1
    ;;
esac
SH
chmod +x "$stub_bin/checkupdates"

cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
case "$1" in
  -Qq)
    case "${TEST_INSTALLED_PACKAGE:-flakeos}" in
      flakeos)
        [[ $2 == "flakeos" ]]; exit $?
        ;;
      flakeos-dev)
        [[ $2 == "flakeos-dev" ]]; exit $?
        ;;
      both)
        [[ $2 == "flakeos" || $2 == "flakeos-dev" ]]; exit $?
        ;;
      none)
        exit 1
        ;;
    esac
    ;;
esac
exit 0
SH
chmod +x "$stub_bin/pacman"

cat >"$stub_bin/git" <<'SH'
#!/bin/bash

printf '%s\n' "$*" >>"$TEST_GIT_LOG"

[[ $1 == "-C" ]] || exit 1
shift 2

case "$1" in
  fetch)
    [[ ${TEST_GIT_FETCH:-ok} == "ok" ]]
    ;;
  rev-parse)
    case "$2" in
      --is-inside-work-tree)
        [[ ${TEST_GIT_CHECKOUT:-yes} == "yes" ]] || exit 1
        echo true
        ;;
      --abbrev-ref)
        [[ ${TEST_GIT_UPSTREAM:-origin/quattro} != "none" ]] || exit 1
        echo "${TEST_GIT_UPSTREAM:-origin/quattro}"
        ;;
      *)
        exit 1
        ;;
    esac
    ;;
  rev-list)
    echo "${TEST_GIT_BEHIND:-0}"
    ;;
  *)
    exit 1
    ;;
esac
SH
chmod +x "$stub_bin/git"

# Test the real checker against isolated machine state and account homes.
checker="$test_tmp/flakeos-update-available"
sed "s#/var/lib/flakeos/first-update#$test_tmp/first-update#" "$ROOT/bin/flakeos-update-available" >"$checker"

# Most cases describe an account with the old per-user marker.
mkdir -p "$test_tmp/home/.local/state/flakeos/done"
touch "$test_tmp/home/.local/state/flakeos/done/first-update"

run_checker() {
  FLAKEOS_PATH="${TEST_FLAKEOS_PATH:-/usr/share/flakeos}" \
    HOME="${TEST_HOME:-$test_tmp/home}" \
    TEST_GIT_LOG="$git_log" \
    PATH="$stub_bin:$ROOT/bin:$PATH" \
    /bin/bash "$checker"
}

capture_checker() {
  local stdout_file="$1"
  local stderr_file="$2"
  shift 2

  set +e
  (
    export "$@"
    run_checker
  ) >"$stdout_file" 2>"$stderr_file"
  local status=$?
  set -e
  return "$status"
}

stdout="$test_tmp/stdout"
stderr="$test_tmp/stderr"

if capture_checker "$stdout" "$stderr" TEST_CHECKUPDATES=updates TEST_INSTALLED_PACKAGE=flakeos; then
  status=0
else
  status=$?
fi
[[ $status -eq 0 ]] || fail "update checker exits successfully when flakeos update is available"
grep -q '^flakeos ' "$stdout" || fail "update checker prints flakeos updates"
! grep -q '^flakeos-settings ' "$stdout" || fail "update checker ignores flakeos-settings updates"
! grep -q '^linux ' "$stdout" || fail "update checker ignores non-FlakeOS package updates"
! grep -q '^flakeos-dev ' "$stdout" || fail "update checker ignores flakeos-dev when flakeos is installed"
pass "update checker detects installed flakeos package updates"

if capture_checker "$stdout" "$stderr" TEST_CHECKUPDATES=updates TEST_INSTALLED_PACKAGE=flakeos-dev; then
  status=0
else
  status=$?
fi
[[ $status -eq 0 ]] || fail "update checker exits successfully when flakeos-dev update is available"
grep -q '^flakeos-dev ' "$stdout" || fail "update checker prints flakeos-dev updates"
! grep -q '^flakeos-settings-dev ' "$stdout" || fail "update checker ignores flakeos-settings-dev updates"
! grep -q '^flakeos ' "$stdout" || fail "update checker ignores flakeos when flakeos-dev is installed"
pass "update checker detects installed flakeos-dev package updates"

if capture_checker "$stdout" "$stderr" TEST_CHECKUPDATES=updates TEST_INSTALLED_PACKAGE=both; then
  status=0
else
  status=$?
fi
[[ $status -eq 0 ]] || fail "update checker prefers flakeos-dev when both packages are installed"
grep -q '^flakeos-dev ' "$stdout" || fail "update checker prints flakeos-dev when both packages are installed"
! grep -q '^flakeos ' "$stdout" || fail "update checker ignores flakeos when flakeos-dev is installed"
pass "update checker prefers flakeos-dev over flakeos"

if capture_checker "$stdout" "$stderr" TEST_CHECKUPDATES=updates TEST_INSTALLED_PACKAGE=none; then
  status=0
else
  status=$?
fi
[[ $status -eq 1 ]] || fail "update checker exits non-zero when no FlakeOS package is installed"
[[ ! -s $stderr ]] || fail "update checker is quiet when no FlakeOS package is installed"
pass "update checker ignores systems without flakeos or flakeos-dev installed"

if capture_checker "$stdout" "$stderr" TEST_CHECKUPDATES=none TEST_INSTALLED_PACKAGE=flakeos; then
  status=0
else
  status=$?
fi
[[ $status -eq 1 ]] || fail "update checker exits non-zero when no updates are available"
grep -q '^FlakeOS is up to date$' "$stdout" || fail "update checker prints up-to-date message"
pass "update checker reports up-to-date FlakeOS packages"

: >"$git_log"
if capture_checker "$stdout" "$stderr" \
  TEST_CHECKUPDATES=none \
  TEST_INSTALLED_PACKAGE=none \
  TEST_FLAKEOS_PATH="$test_tmp/checkout" \
  TEST_GIT_BEHIND=2; then
  status=0
else
  status=$?
fi
[[ $status -eq 0 ]] || fail "update checker exits successfully when dev commits are available"
grep -Fx 'flakeos-dev-checkout 2 new commits on origin/quattro' "$stdout" >/dev/null ||
  fail "update checker reports available dev commits" "$(cat "$stdout")"
grep -Fx -- "-C $test_tmp/checkout fetch --quiet" "$git_log" >/dev/null ||
  fail "update checker fetches the dev checkout upstream" "$(cat "$git_log")"
pass "update checker detects new commits in the dev checkout"

if capture_checker "$stdout" "$stderr" \
  TEST_CHECKUPDATES=none \
  TEST_INSTALLED_PACKAGE=none \
  TEST_FLAKEOS_PATH="$test_tmp/checkout" \
  TEST_GIT_BEHIND=0; then
  status=0
else
  status=$?
fi
[[ $status -eq 1 ]] || fail "update checker exits non-zero when the dev checkout is current"
grep -q '^FlakeOS is up to date$' "$stdout" || fail "update checker reports a current dev checkout"
pass "update checker ignores a current dev checkout"

if capture_checker "$stdout" "$stderr" \
  TEST_CHECKUPDATES=none \
  TEST_INSTALLED_PACKAGE=none \
  TEST_FLAKEOS_PATH="$test_tmp/checkout" \
  TEST_GIT_BEHIND=1 \
  TEST_GIT_FETCH=fail; then
  status=0
else
  status=$?
fi
[[ $status -eq 0 ]] || fail "update checker uses cached upstream state when fetch fails"
grep -Fx 'flakeos-dev-checkout 1 new commit on origin/quattro' "$stdout" >/dev/null ||
  fail "update checker reports cached dev commits after a fetch failure" "$(cat "$stdout")"
[[ ! -s $stderr ]] || fail "update checker keeps dev fetch failures quiet" "$(cat "$stderr")"
pass "update checker uses cached dev state when fetching is unavailable"

if capture_checker "$stdout" "$stderr" \
  TEST_CHECKUPDATES=none \
  TEST_INSTALLED_PACKAGE=flakeos-dev \
  TEST_FLAKEOS_PATH="$test_tmp/checkout" \
  TEST_GIT_FETCH=fail \
  TEST_GIT_BEHIND=0; then
  status=0
else
  status=$?
fi
[[ $status -eq 2 ]] || fail "a failed fetch with no known updates needs a retry"
[[ ! -s $stdout ]] || fail "a cached ref alone cannot establish that a dev checkout is up to date" "$(cat "$stdout")"
pass "update checker distinguishes a failed dev fetch from a current checkout"

if capture_checker "$stdout" "$stderr" \
  TEST_CHECKUPDATES=updates \
  TEST_INSTALLED_PACKAGE=flakeos \
  TEST_HOME="$test_tmp/fresh-home"; then
  status=0
else
  status=$?
fi
[[ $status -eq 0 ]] || fail "update checker reports package updates before the first flakeos update"
grep -q '^linux ' "$stdout" || fail "update checker counts any package before the first flakeos update" "$(cat "$stdout")"
pass "update checker counts any package update before the first flakeos update"

touch "$test_tmp/first-update"
for account in "$test_tmp/home" "$test_tmp/fresh-home"; do
  if capture_checker "$stdout" "$stderr" TEST_CHECKUPDATES=unrelated TEST_HOME="$account"; then
    status=0
  else
    status=$?
  fi
  (( status == 1 )) || fail "after a machine update, unrelated packages do not trigger either account's reminder"

  capture_checker "$stdout" "$stderr" TEST_CHECKUPDATES=updates TEST_HOME="$account" ||
    fail "both accounts still get FlakeOS package updates"
  grep -qx 'flakeos 4.0.0-1 -> 4.0.1-1' "$stdout" ||
    fail "the shared marker preserves the FlakeOS package update notice"
done
rm "$test_tmp/first-update"
pass "update checker shares first-update completion across accounts"

if capture_checker "$stdout" "$stderr" TEST_CHECKUPDATES=fail TEST_INSTALLED_PACKAGE=flakeos; then
  status=0
else
  status=$?
fi
(( status == 2 )) || fail "update checker exits 2 when checkupdates fails" "got exit $status"
[[ ! -s $stdout ]] || fail "update checker does not report up-to-date when checkupdates fails" "$(cat "$stdout")"
[[ -s $stderr ]] || fail "update checker prints an error to stderr when checkupdates fails"
pass "update checker distinguishes checkupdates failure from up-to-date"

if capture_checker "$stdout" "$stderr" \
  TEST_CHECKUPDATES=fail \
  TEST_INSTALLED_PACKAGE=flakeos \
  TEST_HOME="$test_tmp/fresh-home"; then
  status=0
else
  status=$?
fi
(( status == 2 )) || fail "update checker exits 2 when checkupdates fails before the first update" "got exit $status"
[[ ! -s $stdout ]] || fail "update checker does not report up-to-date on failure before the first update" "$(cat "$stdout")"
[[ -s $stderr ]] || fail "update checker prints an error to stderr on failure before the first update"
pass "update checker reports checkupdates failure before the first flakeos update"

if capture_checker "$stdout" "$stderr" \
  TEST_CHECKUPDATES=fail \
  TEST_INSTALLED_PACKAGE=flakeos \
  TEST_FLAKEOS_PATH="$test_tmp/checkout" \
  TEST_GIT_BEHIND=1; then
  status=0
else
  status=$?
fi
(( status == 0 )) || fail "update checker still reports known dev commits when checkupdates fails" "got exit $status"
grep -Fx 'flakeos-dev-checkout 1 new commit on origin/quattro' "$stdout" >/dev/null ||
  fail "update checker prints dev commits even when checkupdates fails" "$(cat "$stdout")"
pass "update checker preserves dev checkout updates when checkupdates fails"

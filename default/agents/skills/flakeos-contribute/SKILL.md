---
name: flakeos-contribute
description: >
  Report an FlakeOS bug, suggest a feature, or submit a fix upstream to omacom/flakeos: deciding whether it is FlakeOS's bug at all, where it belongs (issue, Discussions, Discord), gathering diagnostics and a capture, searching for duplicates, getting the user's go-ahead, filing or commenting with gh, and opening a pull request from a fork. Triggers: report a bug, file an issue, is this an FlakeOS bug, feature request, suggestion, contribute, submit a fix, open a PR to FlakeOS.
---

# Contributing to FlakeOS

FlakeOS lives at https://github.com/omacom/flakeos. Route each request to the right place:

- **Verified bugs** -> GitHub issues. Issues are for validated bugs only, not support requests.
- **Feature ideas and suggestions** -> https://github.com/omacom/flakeos/discussions/categories/suggestions
- **Support and "is this a bug?" questions** -> the Discord community at https://flakeos.org/discord. Start here when the problem isn't clearly a bug in FlakeOS itself.

## Is It Even FlakeOS's Bug?

Be strict here. FlakeOS is a configuration layer over Arch Linux, so a bug inside a third-party application — a file manager, a browser, a GNOME or Qt library — is almost always an upstream bug in **that** project, not in FlakeOS.

FlakeOS's sphere of control is roughly:

- the `flakeos-*` commands
- the Quickshell shell and its plugins
- the Hyprland and terminal configuration it ships
- its themes
- its install and migration scripts
- how it packages and configures what it installs

A bug in a program FlakeOS merely installs is **not** an FlakeOS bug unless FlakeOS's own packaging or configuration is implicated. If it is not FlakeOS's, say so and stop. Suggesting the right upstream project is useful; filing there yourself is not part of this.

## Three Conditions, All Required

1. **It is a verified bug in FlakeOS's sphere**, established on evidence.
2. **The user has explicitly agreed.** Show them the exact title and body you propose, and wait for a yes. Never file unprompted.
3. **The machine can file it** — `gh auth status` must succeed. If `gh` is missing or unauthenticated, do not install or authenticate it. Say so, and hand the user the finished text to submit themselves.

## Gather the Details

The bug template asks for system details (CPU, GPU, FlakeOS version), a description with steps to reproduce, and diagnostics:

```bash
flakeos version

# Generate the diagnostic log (also written to /tmp/flakeos-debug.log)
flakeos-debug --no-sudo --print

# Interactive variant: `flakeos-debug` offers to upload the log to
# logs.flakeos.org (expires after 24h) and prints a shareable URL to
# include in the issue.
```

**Capture the problem on screen.** A screenshot or short recording of the bug is often worth more than the description: `flakeos capture screenshot region`, or `flakeos screenrecord --fullscreen` and `flakeos screenrecord --stop-recording`. Keep recordings short and focused on the misbehavior. When the bug or feature is visual, attach the capture with `gh --attach` wherever you file, comment, or open a PR (below).

For screen-recording failures specifically, rerun with `FLAKEOS_SCREENRECORD_DEBUG=true` and paste the contents of `$XDG_RUNTIME_DIR/flakeos-screenrecord.log` (or `${XDG_STATE_HOME:-$HOME/.local/state}/flakeos/flakeos-screenrecord.log` without a session runtime directory).

## Search Before Filing

A duplicate issue costs a maintainer more time than no report at all.

```bash
gh search issues --repo omacom/flakeos "<program> <symptom>"
gh issue list --repo omacom/flakeos --state all --search "<distinctive words>"
```

Search on the program, the symptom, and distinctive details (an error message, a symbol from a backtrace) — not on the wording of the title you were about to write.

`gh search issues` accepts only `open` or `closed` for `--state`, and errors on anything else. Leaving it off searches both, which is what you want here.

Include **closed** issues. A matching issue closed as fixed, when the bug still reproduces on a current system, is a regression — and reporting that is worth far more than another duplicate.

## Adding to an Existing Report

If a plausible match comes back, read it properly first:

```bash
gh issue view <number> --repo omacom/flakeos --comments
```

Confirm it is genuinely the same failure. The same program misbehaving is not the same bug if the trigger or the cause differs.

If it is the same, add to that issue rather than opening a new one — but only when you have something the thread does not already contain: a different reproduction, a symbolized stack where it has none, a narrower trigger, a version where it regressed. A comment that only says the bug happens to you too is noise. If that is all you have, tell the user so and file nothing.

```bash
gh issue comment <number> --repo omacom/flakeos --body "..." [--attach './bug.png#What the bug looks like']
```

## Filing a New Issue

Only when the search turns up nothing that matches:

```bash
gh issue create --repo omacom/flakeos --title "..." --body "..." [--attach './bug.png#What the bug looks like']
```

Include what happened, what was expected, steps to reproduce, system details, and the debug log URL (or the log itself). For a visual problem, attach the screenshot or recording with `--attach` (repeat it for several files; alt text for an image goes after `#`, and a video has none).

## Signing

End the issue or comment with a line naming the model and agent harness that produced it, so a human reader knows it was machine-authored:

> Filed by \<model name\> via \<agent harness\>.

Use your actual model and harness names. If you are not certain of them, say so plainly rather than inventing a version string.

## Submitting a PR

Never develop against `/usr/share/flakeos`. Clone a working copy instead:

```bash
gh repo fork omacom/flakeos --clone
cd flakeos
```

Follow the repository's own `AGENTS.md` for style, testing, and commit conventions — it is the authority on contributions. Keep commits atomic, run `./test/all` before pushing, and open the PR with `gh pr create`. A PR that fixes a visual problem or adds a visual feature includes screenshots or a screencast of it, before and after when something changed, attached with `gh pr create --attach './before.png#Before' --attach './after.png#After'`.

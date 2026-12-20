# Command Metadata

Read this before adding or changing commands in `bin/`.

Commands in `bin/` can declare CLI metadata in comments near the top of the
file. `bin/flakeos` scans the first 80 lines, and tests expect command metadata
to remain valid.

Supported metadata keys:

- `# flakeos:group=...` - override the command group inferred from the filename
- `# flakeos:name=...` - override the command name inferred from the filename
- `# flakeos:summary=...` - short help text
- `# flakeos:args=...` - usage arguments
- `# flakeos:subcommand=<args> — <summary>` - one line per subcommand, for a command that takes subcommands (`flakeos bar use <id>`, `flakeos bar reset`, ...); listings and help show each on its own row with its own summary, and `args` is derived from them
- `# flakeos:complete=<command> [args]` - an `flakeos-*` command whose output, one per line, completes the first argument (`flakeos-theme-set` uses `flakeos-theme-list --folders`)
- `# flakeos:examples=...` - examples separated with ` | `
- `# flakeos:alias=...` / `# flakeos:aliases=...` - alternate routes
- `# flakeos:hidden=true` - hide from default command listings
- `# flakeos:requires-sudo=true` - mark commands that require sudo

Only use `flakeos:examples` where there are args that need explaining.

Prefer explicit metadata for user-facing commands. Keep routes consistent with
the filename unless there is a deliberate alias or compatibility route.

Example:

```bash
# flakeos:summary=Take a screenshot
# flakeos:args=[smart|region|windows|fullscreen] [slurp|copy]
# flakeos:examples=flakeos screenshot | flakeos capture screenshot region
```

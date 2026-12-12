---
name: ak-browser-check
description: Check a flow or a UI in a real browser at low token cost
argument-hint: <flow to check, and the URL>
disable-model-invocation: true
---

# Check in a browser

Target: $ARGUMENTS

## Pick the cheapest level
1. A saved browser test covers the flow: run it and read pass/fail. Stop there.
2. No test, or it fails for a reason the error doesn't explain: explore with `playwright-cli`.
3. The question is how it looks: screenshot.

## Before starting
- Check the machine's resource rule, and that the app is running.
- Missing tool: `npm install -g @playwright/cli`, then `playwright-cli install-browser` if no browser is found.
- Only local or test sites unless I say otherwise. No real mail, payments or deletion on live data.

## Explore
Run from a temporary directory: the tool writes `.playwright-cli/` where it runs.
Use a named session: `-s=<name>` on every command.

- `open <url>`: the reply links a snapshot file. Don't read the whole file.
- `find "<text>"` or `snapshot <ref> --depth=4` to get element refs.
- `click <ref>`, `fill <ref> <text>`: read the "changes" section of the reply, not a new snapshot.
- On failure only: `console error`, `requests`.
- `--help <command>` for anything else.

## Save it
1. `recording-start`, repeat the flow, `recording-stop` prints Playwright code.
2. Put it in the project's browser tests and add assertions for the expected result.
3. Run it and see it pass. If the project has no browser tests, ask before adding a setup.

## UI/UX
One `screenshot --filename=<temp path>` per changed screen. Check a narrow screen too
(`resize 390 844`) if the change is visible there. Give me the paths.

## Finish
`close` your own session (never `close-all` or `kill-all`). Keep saved login state out of git.
Report: what was checked, result, the saved test or screenshot paths, what was not checked.

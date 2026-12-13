---
name: ak-browser-check
description: Check a flow or a UI in a real browser at low token cost
argument-hint: <flow to check, and the URL>
disable-model-invocation: true
---

# Check in a browser

Target: $ARGUMENTS

## Pick the cheapest level
1. A saved browser test covers the flow (the project's CLAUDE.md says how to run them): run it
   and read pass/fail. Stop there.
2. No test, or it fails for a reason the error doesn't explain: explore with `playwright-cli`.
3. The question is how it looks: screenshot.

## Who explores
A saved test runs in this session. Exploring a flow to write or fix a test goes to a subagent;
this is me asking for one. If you are that subagent, skip this section and do the work.
Do it here instead if this session already runs Haiku, or the flow is only a few steps.

- **Model:** `haiku`. If it fails twice on the same step, hand over to `sonnet` with what was
  tried. If that fails too, tell me.
- **Brief:** this file's path, URL, how to log in, the steps, the expected result, where the test
  goes, and the machine's resource rule. It can't see this conversation. Check first that the
  site has what the flow needs (edition, add-ons, flags, user role).
- **Limits:** it writes test files only (step 5 of "Save it" is this session's). If the app
  doesn't do what the brief expects, it reports that and never changes an assertion to match.
  No commits.
- **Report back:** test path, run command, result, what it couldn't check. No snapshots or logs.
- **Check here:** read the assertions against the expected result and run the test once.

## Before starting
- Check the machine's resource rule, and that the app is running.
- Missing tool: `npm install -g @playwright/cli`, then `playwright-cli install-browser` if no browser is found.
  Download blocked but Chrome is installed (cloud): set `PLAYWRIGHT_MCP_EXECUTABLE_PATH=$CHROME_PATH`
  and drop `--browser`.
- Only local or test sites unless I say otherwise. No real mail, payments or deletion on live data.

## Explore
Run from a temporary directory: the tool writes `.playwright-cli/` where it runs.
Use a named session: `-s=<name>` on every command.

- `open --browser=chromium <url>` (the default wants Google Chrome). The reply links a snapshot
  file. Don't read the whole file.
- `find "<text>"` or `snapshot <ref> --depth=4` to get element refs. `find` takes plain text, not
  `/regex/`.
- `click <ref>`, `fill <ref> <text>`: read the "changes" section of the reply, not a new snapshot.
- On failure only: `console error`, `requests`.
- `--help <command>` for anything else.

## Save it
1. Build the test from the Playwright code printed after each action while exploring. Don't use
   `recording-stop`, which can record the wrong element.
2. Put it in the project's browser tests, named after the flow, using their login and fixtures.
   If the project has no browser tests, ask before adding a setup (suggest `@playwright/test`).
   With no login fixture, read a test account from environment variables, never from the file.
3. Add what the printed code lacks: assertions (reload first when checking that something was
   saved), a unique name for anything created, repeated buttons scoped to their own item, and
   cleanup. For "does not show", first make sure it had its chance to; never just wait and look.
4. Run it and see it pass. Break one assertion, see it fail, then restore it.
5. If the project's CLAUDE.md doesn't say how to run its browser tests (setup, server, command),
   add it there in a few lines.

## UI/UX
One `screenshot --filename=<temp path>` per changed screen. Check a narrow screen too
(`resize 390 844`) if the change is visible there. Give me the paths.

## Finish
`close` your own session (never `close-all` or `kill-all`). Keep saved login state out of git.
Report: what was checked, result, the saved test or screenshot paths, what was not checked.

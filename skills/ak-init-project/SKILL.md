---
name: ak-init-project
description: Set up a project to be worked on with AshKit
argument-hint: <path, or leave empty for the current project>
disable-model-invocation: true
---

# Set up a project

Project: $ARGUMENTS (empty means the current directory)

Follow AshKit's `conventions.md`; read it from AshKit (`~/AshKit`, or the attached repo) if not loaded.
Never overwrite a file that exists: propose the change instead.

## 1. Look
Run `git status`; uncommitted work: stop and tell me. Read only the README, package manifests, CI
config, `.gitignore` and any existing `CLAUDE.md`, `docs/` or `openspec/`.
Note whether the project spans several repos.

## 2. Ask, then stop
In one list, only what you couldn't find:
- What the project is and who uses it
- Commands to run, test, lint and build
- High-risk areas
- How to open it in a browser, if it has a UI
- Use OpenSpec?

Then list the files you will create or change. **Wait for my approval.**

## 3. Create
- `CLAUDE.md`, under 40 lines:
  - What this is (2 lines)
  - Commands: run, test, lint, build
  - Always: safety rules for this project
  - High risk: areas that need a plan and my review
  - Read only when needed: `<topic>: <path>` (plain paths, no `@`)
- `docs/<topic>.md` only for what doesn't fit and already needs writing down.
- `backlog.md`: `## Now` (one item), `## Next` (ranked), `## Done`. Each item: what, and "done when".
  Leave it empty apart from items I give you.
- OpenSpec, if approved: `openspec init --tools claude`.
- Several repos: the shared `CLAUDE.md` in the main one, a short one in each of the others.
- Run `git check-ignore -v <file>` on each new file. If it is ignored, propose the `.gitignore` change.

## 4. Verify
Run each command you wrote down (check the machine's resource rule first). Mark any that
fails or wasn't run.

## 5. Report, then stop
Files created, commands verified, what's missing (tests, CI, browser tests), and one suggested
first task for `/ak-ship-feature`.

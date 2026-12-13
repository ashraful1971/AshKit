---
name: ak-ship-feature
description: Take one task from request to a tested change waiting for my review
argument-hint: <what to build or fix, or "resume">
disable-model-invocation: true
---

# Ship a feature

Task: $ARGUMENTS (in a cloud session, the task is in my message)

## 0. Start
- Follow AshKit's `conventions.md`. If it is not already in your context, read it from AshKit (`~/AshKit`, or the attached repo).
- Read the project's `CLAUDE.md` if it is not already loaded. If there is none, find the test and
  lint commands in CI config and package manifests, and list them in your report as a suggested CLAUDE.md.
- Run `git status`. Uncommitted work is a change still waiting for me (you never commit): stop and say
  so, unless the task is "resume" or continues that same change.
- Resume: rebuild state from `git status`, the diff and the OpenSpec change if there is one. If the
  approved plan isn't in this session or in OpenSpec, summarise what the diff does and ask before going on.

## 1. Size it
| Size | Examples | Process |
|---|---|---|
| Small | typo, style, one-file fix | Build and test, no plan stop |
| Medium | contained feature or bug | Plan in chat, stop |
| Large | new feature, new stored data, public API or hooks | OpenSpec if the project has it, else plan in chat; stop |

High risk, whatever the size: stored data or migrations, uninstall or deletion, security, payments,
public API, releases. High risk is always planned and stopped on. Unsure of the size: go one size up.

## 2. Plan (medium, large, high risk)
At most 15 lines, so I can approve it in two minutes:
- Questions for me, if any (first)
- Approach, and one alternative with why not
- What could break
- Files that change
- How you will prove it: tests to add, commands to run, flows to check (each with its steps and
  expected result, which become the browser test brief)

**Stop. Wait for my approval.** For OpenSpec, propose the change and stop the same way.

## 3. Build
- Create a branch from the current one. Don't archive an OpenSpec change unless I ask.
- Stay inside the approved plan. If it has to change, stop and ask.

## 4. Test
1. Run the tests for the code you touched, then the project's full gates once at the end.
2. Changed user flow: rerun its saved browser script. New flow: explore it once and save it in the
   project's browser tests. If the project has none, ask before adding a setup.
3. On failure: read the error first, then one element or screenshot if still needed.
4. UI change: one screenshot per changed screen, saved outside the repo; give the paths.
5. For 2 to 4, follow AshKit's `skills/ak-browser-check/SKILL.md`.
6. No browser tooling available: say so and give me the steps to check it by hand.

## 5. Review
Read the whole diff against the plan. Remove debug code and anything not needed.
List every deviation from the plan. For high risk, suggest an independent review.

## 6. Report, then stop
- Result in one line: done, or what blocks it
- Branch and its base; what changed, by file
- Proof: each command with its counts; tests that failed before the fix
- Not tested or not verified
- Where to look: the riskiest part, as file:line
- Decisions I need to make

**Stop.** Don't start another task; this change now waits for my review.

## 7. Improve the kit
If I corrected you during this task, propose (don't apply) the one-line fix: in AshKit if every
project would need it, otherwise in the project's CLAUDE.md.

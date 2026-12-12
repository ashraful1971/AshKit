---
name: ship-feature
description: Take one task from request to tested, reviewable change
argument-hint: <what to build or fix>
disable-model-invocation: true
---

# Ship a feature

Status: draft, not yet used on a real task.

Task: $ARGUMENTS

First read `conventions.md` at the root of AshKit (two folders above this file) and the project's `CLAUDE.md`.

Work yourself. Use subagents only if I ask.

## 1. Size it
| Size | Examples | Process |
|---|---|---|
| Small | typo, style, small fix | Do it and test |
| Medium | contained feature or bug | Short plan in chat |
| Large | new feature, stored data, public API or hooks | OpenSpec, if the project has it |

High risk, whatever the size: stored data or migrations, uninstall or deletion, security, payments, public API, releases.

## 2. Plan (medium and large)
Give me one page: the approach, one alternative, what could break, which files change.
Stop and wait for my approval.

## 3. Build
Work on a branch. Stay inside the approved plan; ask if it has to change.

## 4. Test
1. Run the project's tests.
2. New user flow: explore it once, then save it as a browser test.
3. On failure: read the error first, then one screenshot or element if needed.
4. UI change: screenshot each changed screen.

## 5. Review
Read the whole diff for bugs and unneeded code. For high risk, suggest an independent review.

## 6. Report, then stop
- What changed
- What was tested, with results
- What was not tested
- The riskiest part for me to read

## 7. Improve the kit
If I corrected you during this task, propose the change to AshKit that would prevent it next time.

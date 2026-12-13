# AshKit

My shared conventions and skills for building software with Claude Code.

- `conventions.md`: rules for every project, always loaded locally, so keep it short
- `skills/ak-ship-feature/`: one task from request to a tested change waiting for my review; runs only when I type it
- `skills/ak-browser-check/`: check a flow or UI in a browser cheaply; `ak-ship-feature` follows it too
- `skills/ak-init-project/`: set up a project (`CLAUDE.md`, backlog, OpenSpec)
- `ROADMAP.md`: goals and decisions; never loaded automatically

Rule: if every project can use it, it goes here. Anything that describes or checks one project
(commands, paths, architecture, tests) stays in that project's CLAUDE.md, specs and CI.

## Use it

**Local:** run this once, then remove any rule in `~/.claude/CLAUDE.md` that contradicts
`conventions.md`. It links the skills, imports the conventions and installs `playwright-cli`.

    ~/AshKit/install.sh

Then, in a project: `/ak-ship-feature <task>`, or `/ak-ship-feature resume` in a new session.
To continue the same session instead, `claude --continue` keeps the approved plan.

**Cloud:** nothing from your computer carries over. Attach this repo next to the project repos and
start with:

    Run AshKit/install.sh, read AshKit/conventions.md and follow AshKit/skills/ak-ship-feature/SKILL.md for this task: ...

The project needs its own `CLAUDE.md` (saved memory stays on your computer) and, for tests that
need services or downloads, a setup script and allowed domains in the cloud environment.

Assume uncommitted work is lost when a cloud session ends. If you want it kept, add "When I approve the
report, commit and push the branch." And a new cloud session cannot see changes still waiting
elsewhere, so the one-change-at-a-time limit is mine to keep there.

## My part of a task

1. Type the task. 2. Answer questions and approve the plan (skipped for small tasks).
3. Read the report: the riskiest part and the decisions. 4. Commit or discard the change myself,
or ask Claude to. Until then, Claude won't start another task in that repo.

## Improve it

When a task goes wrong or needs a correction, fix the rule or skill here, not only the code.
Add a line only after a real correction, and delete one that stopped earning its place.

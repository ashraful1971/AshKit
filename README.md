# AshKit

My shared conventions and skills for building software with Claude.

- `conventions.md`: rules that apply to every project
- `skills/`: workflows I run by name

Rule: if every project can use it, it goes here. If it describes or checks one project, it stays in that project.

## Use it

**Local:** link each skill, then import the conventions from `~/.claude/CLAUDE.md`.

    ln -s ~/AshKit/skills/ship-feature ~/.claude/skills/ship-feature
    # line to add to ~/.claude/CLAUDE.md:
    @~/AshKit/conventions.md

**Cloud:** add this repo to the session with the project repos, then say:

    Read AshKit/conventions.md and follow AshKit/skills/ship-feature/SKILL.md for this task: ...

## Improve it

When a task goes wrong or needs a correction, fix the rule or skill here, not only the code.

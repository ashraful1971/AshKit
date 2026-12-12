# Goals and roadmap

## Goal
I work solo on several projects. I choose what to build, approve the plan and decide releases; Claude does the rest.
I am on Claude Pro, so token use matters.

## Decisions so far
- Several small skills, not one large one; `ak-ship-feature`, `ak-browser-check` and `ak-init-project`, run only when typed. Shared things live here; project facts and checks stay in the project.
- Keep OpenSpec and use it only for large tasks. No custom CLI.
- Short always-loaded files; other docs are read only when needed.
- No plugin yet. In the cloud, attach this repo next to the project repos.
- Browser testing: rerun saved scripts; explore new flows with element lists (playwright-cli); screenshots for UI.
- Improve the kit from real tasks. Do not build ahead of need.

## Stages
1. Lean setup: fewer loaded skills and connectors, shorter memory index, subagents only on request
2. Rules: conventions.md, plus a CLAUDE.md in each project
3. Core loop: ak-ship-feature, proven on 3 real tasks
4. Testing levels and browser tooling
5. Review and release skills, risk levels
6. A ranked backlog per project
7. Cloud sessions and test setup script
8. Scheduled status runs and auto-merge for low-risk changes
9. Second project, set up with /ak-init-project

Next: run one real task from the first project through ak-ship-feature.

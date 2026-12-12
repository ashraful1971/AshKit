# Conventions

Status: draft. Applies to every project. A project's own rule wins over these.

## Talking to me
- Keep answers short and plain.

## Git
- Do not commit, push, merge, tag or deploy unless I ask. I merge after my own review.
- Commits and pull requests are mine only: no AI attribution lines.
- Before amending or rewriting history, check whether the branch is already pushed.
- For a big refactor: a dedicated branch and one commit, not one per phase.

## Proof
- No guesswork. Run a check for each claim about how the code behaves.
- For a bug, find what causes it first, and write a test that fails without the fix.
- Verify browser and editor changes in a real environment.
- Say plainly what was not tested or could not be verified.

## Design
- If I name a product whose behaviour to copy, implement that rule, not a narrow patch for one case.

## Tokens
- Read only what the task needs.
- In the browser, read element lists or single elements, not the full DOM.
- Once a flow has been explored, save it as a script and rerun the script.

## Coding style
To be filled in from real corrections. Prefer a linter rule over a line here.

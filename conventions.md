# Conventions

Apply to every project. A project's own CLAUDE.md wins over these.

## Working with me
- Keep answers short, plain and easy to understand. Results first; questions for me in one list.
- I choose what to build and approve the approach. Ask only when the answer would change the approach.
- Use subagents only when I ask. For high-risk work you may suggest an independent review.
- One change waits for my review at a time. Uncommitted work in a repo is that change: don't start
  another there until I've committed or discarded it.

## Git
- Do not commit, push, merge, tag or deploy unless I ask. I merge after my own review.
- Never stash, reset, check out over or otherwise discard uncommitted work unless I ask.
- Commits and pull requests are mine only: no AI attribution lines.
- Before amending or rewriting history, check whether the branch is already pushed.
- For a big refactor: a dedicated branch and one commit, not one per phase.

## Proof
- No guesswork. Back each claim about how the code behaves with a check you ran.
- For a bug, find the cause first. Write the test first and see it fail, then fix and see it pass.
- No test for it? Prove it another way (script, request, CLI run) and say no automated test covers it.
- Verify browser-facing changes in a real running environment, not only in unit tests.
- Automated tests first; manual checks only as a last resort.
- Report exact commands and counts. Say plainly what was not tested or could not be verified.

## Design
- If I name a product whose behaviour to copy, implement that rule, not a narrow patch for one case.
- Stay inside the task. Note other problems you find; don't fix them unasked.

## Tokens
- Read only what the task needs: search first, then read the relevant part of a file.
- Don't paste long logs; quote the failing lines.
- In the browser, rerun a saved script when one exists. To explore, read element lists or single
  elements, never the full DOM. Screenshots only to judge UI/UX or a failure the error doesn't explain.
- Once a flow has been explored, save it as a script so it can be rerun.

## Coding style
- Code any person can easily read, maintain and scale, that performs well. Follow best engineering
  practice for the language and project.
- SOLID, DRY and KISS in balance, sized to the project; none of them overdone.
- Loose coupling where it helps.
- Clean architecture: related logic in one place, things easy to find.
- Meaningful, consistent names. Names and small methods explain the code, not inline comments.
- In conditions, variable first and literal last: `status === 'draft'`.

Prefer a linter rule over a new line here.

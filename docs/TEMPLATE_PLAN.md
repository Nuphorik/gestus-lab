# Plan · US-xx [Story title]

From [spec.md](spec.md). [No code until a person has reviewed this file. Make each task small enough for one commit.]

## Phase 1 · [Name, such as API]
- [ ] [Task] · from S1, C1 · files: [path]
- [ ] [Task] · from S2 · files: [path]

**Check:** `[exact command or steps]` → [expected result, with real project codes]

**Stop:** a person reads the diff and runs the check before phase 2.

## Phase 2 · [Name, such as Page]
- [ ] [Task] · from S1 · files: [path]

**Check:** `[exact command or steps]` → [expected result]

**Stop:** a person reads the diff and tries it in the app.

## Blocked
- [ ] [Task] · from S4 · waiting for: [who must decide what]

[Don't build a blocked task or guess the answer.]

## New packages
| Package | Why we need it | Approved by |
| --- | --- | --- |
| | | |

[Write "None" if there are none. Ask before you add one.]

## Changed while building
| Task | What changed, and why | Spec updated? |
| --- | --- | --- |
| | | |

[If the behaviour changes, agree it and update the spec first, then the code.]

## Check before building
- [ ] Every agreed spec line (S and C) has a task.
- [ ] Every task names a spec line. Remove a task nobody asked for.
- [ ] Every OPEN spec line is under Blocked.

[For each task: build it, run its check, tick the box, then commit with the spec line in the message, such as "feat: filter by status (S2, S3)".]

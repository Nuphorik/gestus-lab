# Design · US-xx [Story title]

Story: [US-xx](US-xx.md). [Mark every change **[NEW]**. Link each part to an AC number. The spec comes after this file, so don't refer to spec lines. Link to the story's decisions instead of repeating them.]

## Current request
[Trace one request from screen to database as it works today. Number the steps and name the file and method in each. Open every file you name.]

## Sequence diagram
[One Mermaid diagram per flow that changes. Write the AC number where it is checked. Show what each call returns, including when the request is refused or nothing is found.]

## Database diagram
[Mermaid diagram of the tables this story reads or changes. If no table changes, say so and skip the table below.]

| Change | What happens to the records that exist today | How to check it |
| --- | --- | --- |
| | | |

## API contract
| AC | Method and route | Input | Response and saved state |
| --- | --- | --- | --- |
| | | | |

[One row per outcome, including refusals such as 400, 401 and 403. Add docs/openapi.yaml if needed. List any AC that needs no API change.]

## What could go wrong
| Case | What happens | AC, or who decides |
| --- | --- | --- |
| Two people change the same record at once | | |
| The same request arrives twice | | |
| The release fails: how do we roll back, and is any data lost? | | |
| A wrong input looks like a normal result | | |

[Write "Does not apply" with a reason. Don't delete a row.]

## ADR 001 · [Decision]
**Context:** [What needs a decision, and why now?]

| Criterion | Weight | 1 · [Option] | 2 · [Option] | 3 · [Option] |
| --- | --- | --- | --- | --- |
| | % | | | |
| | % | | | |
| **Total** | 100% | | | |

[Score each option 1 to 5 per criterion, so people can check the total. Under the table, give one benefit and one trade-off for each option.]

- **Decision:** [The choice, and why the other two lost.]
- **Roll back:** [How to undo it.]
- **Revisit when:** [What would change the decision?]

[List any other choice that is hard to undo, such as a new dependency or a schema tool. Each one needs its own ADR and a person's approval.]

## Still open
| What is not agreed, checked or built | Who can settle it | What it blocks |
| --- | --- | --- |
| | | |

[Before you write "None", read the story and this file again. A missing script, an untested step or an unanswered question belongs here.]

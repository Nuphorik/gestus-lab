# Spec · US-xx [Story title]

Joins [US-xx](US-xx.md) and [design.md](design.md). [No code. Add nothing that neither file asks for.]

## Behaviour
| Line | WHEN | THEN | Based on | Status |
| --- | --- | --- | --- | --- |
| S1 | | | AC1 | Agreed |
| S2 | | OPEN | No AC | OPEN: [who can decide] |

[One WHEN and one result per line, so one test can pass or fail it. If a line needs "and", split it. Use real project codes. Include refusals and nothing found. Give quality needs a line too.]

## API and data changes
| Line | Change | Based on |
| --- | --- | --- |
| C1 | | design.md: API contract |
| C2 | | design.md: Database diagram |

[Changes a user can't see, such as a new parameter, column or migration. Test targets belong in the test plan.]

## Check before planning
- [ ] Every AC and quality need has at least one line.
- [ ] Every line names an AC, a decided question or a design section.
- [ ] Every OPEN question in the story, and every row in the design's "Still open", is an OPEN line here.
- [ ] After a decision changed, no file still says the old thing. Search the story, design, ADR and API file.

[A person ticks these. The agent lists what it found for each one.]

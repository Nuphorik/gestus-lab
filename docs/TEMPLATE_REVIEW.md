# Review rules
Use only rules written in this repo, and name the file each comes from. Do not edit code.
If a [blank] is still here, stop and ask.

# Important
A finding is Important if it can:
- Show or save wrong data.
- Hide a failure, so the user thinks it worked.
- Break something that worked before.
- Expose private data or give someone access they should not have.
- Leave an agreed requirement unmet, even if the team already wrote the gap down.
- [What would hurt your users most? Such as: a customer is charged twice.]

Everything else is a nit. Five nits at most.

# Always check
**Story:** is every criterion met and tested? Was anything added without a reason?

**Code standards:** does the change follow AGENTS.md? Read the docs it touches, including design and handoff. Do they still match the code?

**Failure:** for each changed call, screen or job, what happens if:
- it fails, is slow, or runs twice?
- answers arrive in the wrong order?
- the user leaves and comes back? Does everything it started also stop?
- the data is empty, missing or old?

# Evidence
- **Pass** needs a test or steps you ran. Reading the code is not enough, except for docs.
- **Fail** goes in the fix list. Reproduce it first, or mark it "unconfirmed".
- **Not checked** must say what you tried. If the app is not running, write a small throwaway test outside the repo.

# Skip
- Formatting, and anything CI already checks.
- What is inside lockfiles and generated files. Do report a new lockfile or dependency.
- [What else? Write "nothing else" if there is none.]

# Output
**Summary:** Round 1 of 3 · 1 Important · 1 nit · 0 unconfirmed. Say so if all is fine.

**Fix list:** Important first. At most two short sentences per cell. Use the file name and line, not the full path.

| ID | Problem | Proof | Fix and check |
| --- | --- | --- | --- |
| ☐ I1 | A failed save closes the form, so the user thinks it worked. (form.js:42) | Reproduced: stopped the API, then pressed Save. | Keep the form open and show the error. Test a failed save. |
| ☐ N1 | The new helper is never used. (status.js:14) | Reproduced: searched for its name. | Delete it. The build still passes. |

☐ open · ☑ fixed and checked · ☒ rejected, with the reason

**Checks:** one row for each Story, Code standards and Failure question.

| Question | Result | Proof |
| --- | --- | --- |
| The save fails | Fail | I1 |
| The user leaves and comes back | Pass | Opened the page four times. Still one request per change. |

# Rounds
Start a new round only after something is fixed or rejected. Update the same list: check open rows and changed code.
Stop after three rounds. A person decides on anything still open.

[Delete this note when the blanks are filled in. Save findings in their own file or the pull request. When a review misses something, add one rule here, or a test if it can be tested.]

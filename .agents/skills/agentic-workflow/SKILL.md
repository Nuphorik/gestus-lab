---
name: agentic-workflow
description: Build a GitHub Actions workflow that runs an AI agent (Copilot CLI) on a pull request when a label is added, such as an AI code review or an AI QA agent that writes tests. Use when asked to create, change or debug an agentic workflow, an AI review or QA action, or the Copilot/OpenRouter provider switch.
---

# Agentic workflow

An agentic workflow is an ordinary Actions workflow with one step that hands the job to an agent. Everything around that step stays deterministic: the trigger, the setup and a check that proves the agent did its job.

## Layout
```
.github/
  actions/ai-setup/action.yaml     # copy from templates/ai-setup.action.yaml, once per repo
  workflows/<agent>.yaml           # copy from templates/agent-workflow.yaml, one per agent
```

Every agent workflow has four parts, in this order:

| Part | What it does | Rule |
| --- | --- | --- |
| 1. Trigger | `pull_request: types: [labeled]`, gated on one label | Use a label, not `workflow_dispatch`: it runs the workflow from the PR's own branch, so you can change it inside the PR. |
| 2. Setup | Checkout, toolchain, `ai-setup` | Install only what the agent needs. |
| 3. Agent | `copilot -p "<prompt>"` with `--allow-tool` rules | Least privilege. The prompt lists numbered steps and says exactly how to post the result. |
| 4. Check | A plain shell step | Fail the run if the comment, review or PR is missing. Don't trust the agent's own "done". |

## Model provider
`ai-setup` picks the model from the repo variable `AI_PROVIDER`:
- unset or `copilot`: GitHub Copilot through the built-in `GITHUB_TOKEN`. Needs `copilot-requests: write`. In a personal repo it bills the owner's Copilot seat.
- `openrouter`: OpenRouter through the secret `OPENROUTER_API_KEY`, model from the variable `OPENROUTER_MODEL`.

Switch with `gh variable set AI_PROVIDER -b openrouter`; delete the variable to go back.

## Tool rules
- `gh` is matched at `gh pr` level: allow `shell(gh pr:*)`, then deny what the agent must never do, such as `shell(gh pr merge:*)` and `shell(gh pr close:*)`. `shell(gh pr comment:*)` alone never matches.
- `git` and `dotnet` are matched with their subcommand: `shell(git push:*)`, `shell(dotnet test:*)`.
- `write(<path>)` scopes file edits, for example `write(tests/UnitTests/**)`.
- The agent posts long text with `--body-file ai-comment.md`, never inline `--body`. Quotes in inline text make the CLI refuse the command.
- `--no-ask-user` denies anything not allowed. When denied, the agent may try `gh api` or `curl` instead; those stay blocked unless you allow them.

## Permissions
- `contents: read`, unless the agent pushes a branch: then `contents: write`.
- `pull-requests: write` to comment, review or open a PR.
- To open or approve a PR, the repo needs Settings → Actions → General → "Allow GitHub Actions to create and approve pull requests".
- A PR opened with `GITHUB_TOKEN` does not start other workflows. Make the agent run the tests before it opens one.

## Try it
1. Push the workflow on a branch and open a PR.
2. Add the label. Remove and add it again to re-run.
3. After you push a workflow change, push a commit to the PR branch before relabelling. Otherwise the run may use the old workflow.
4. Read the run log: each tool call, every `Denied` line and the `AI Credits` used.

## Done when
- The label starts the run, and the agent's comment, review or PR appears on the PR.
- The check step fails when the agent posts nothing.
- No `Denied` lines remain that the task needs.

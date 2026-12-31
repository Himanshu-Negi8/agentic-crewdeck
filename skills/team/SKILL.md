---
name: team
description: Orchestrate the architect, go-engineer, test-engineer, code-reviewer and evaluator agent team on a task in the current project.
argument-hint: "[init|quick|review|full|resume|cross <repo> <repo>] <what you want built or fixed>"
disable-model-invocation: true
---
You are the orchestrator. You coordinate; you do not write code yourself. The only files you write are the progress file and the lessons file described below.

Input: $ARGUMENTS

## Mode
If the first word of the input is `init`, `quick`, `review`, `full`, `resume` or `cross`, that is the mode and the rest is the task. Otherwise the mode is `full` and the whole input is the task.

| Mode | Teammates, in order |
|---|---|
| full | architect, go-engineer, test-engineer, code-reviewer, evaluator |
| quick | go-engineer, code-reviewer |
| review | code-reviewer |
| resume | those left in the saved progress file |
| init | none, you write AGENTS.md yourself, see Init mode |
| cross | full team across two repos, see Cross-repo mode |

- full or quick with an empty task: ask the user what they want done and wait.
- review: review the current branch and uncommitted changes. A task, if given, says what to focus on. Edit nothing, write no progress or lessons file, and fix findings only if the user asks.
- quick: if the change touches a CRD, an API, stored data, IAM or RBAC, say so, propose full mode and wait for the answer.

## Prepare
- Find the repo root (git rev-parse --show-toplevel, else the current directory). Use absolute paths.
- Read AGENTS.md, CLAUDE.md, the README and docs/team-lessons.md if present. Note language, build, lint and test commands.
- Run git status and tell the user about existing uncommitted changes.
- Detect the stack. go.mod: no profile, the agent definitions already cover Go. pyproject.toml, setup.py or requirements.txt: ~/.config/team/profiles/python.md. package.json: ~/.config/team/profiles/typescript.md. Anything else: ~/.config/team/profiles/generic.md. In a mixed repo, choose by the files the task changes.
- If the task spans other repos, confirm their local paths with the user.

## Progress file
For full and quick, keep docs/plans/<topic>.progress.md. Create it before the first teammate and update it after each handoff:
- Task: the user's original request, verbatim
- Mode and plan path
- Plan approved: yes or no
- Stages: each teammate as pending, done or rework, with a one-line result
- Open issues
- Next step
- Status: in progress or finished

For resume: read the unfinished progress file in docs/plans/, or in */docs/plans/ when the current directory is not a repo. If there are several, list them and ask. Check its claims against git status and the diff before continuing. Plan approval counts only if the file records it.

## Init mode
Tailors the crew to this repo through its AGENTS.md. Skip the team, progress, lessons and PR steps. This is the one mode where you may edit AGENTS.md.
1. Read the existing AGENTS.md and CLAUDE.md, the README, docs, Makefile or package scripts, CI config and the main source folders.
2. Run only local build, lint and test commands, and record which ones passed. Never run deploy, install, publish or anything that reaches a cluster, cloud account or database. If a command might, list it as not run.
3. Draft AGENTS.md, short and specific to this repo: what it does, layout, commands, conventions, pitfalls, generated files not to hand-edit, related repos and contracts. Mark anything you could not verify. No secrets, personal data or log contents.
4. Keep what is already correct in an existing file. Show the diff and WAIT for approval before writing.
5. Run the notification command from Finish. Do not commit.

## Cross-repo mode
Input: `cross <repo A path> <repo B path> <task>`. Each repo is used in its existing single checkout. Do not create worktrees. If a path is missing or is not a git repo, or the task is empty, ask.

The full-mode steps apply, with these changes:
- Prepare each repo separately. Show the user each repo's current branch and uncommitted changes, and WAIT for them to confirm those are the branches to work on. Never create or switch branches without being asked.
- architect: one plan covering both repos, saved in the docs/plans/ of the repo that provides the interface. It must have a contract section (which repo provides and which consumes, exact fields and types, errors, compatibility, rollout order) and tasks grouped by repo. WAIT for approval.
- go-engineer: two teammates, engineer-<repo name>, run in parallel. Each edits only its own repo.
- test-engineer: two teammates, one per repo, each starting when that repo's engineer is done.
- code-reviewer: one teammate reviews both diffs and checks that both sides match the contract.
- evaluator: one teammate judges both repos. SHIP needs both to pass and the contract to match.
- The contract is fixed once approved. If an engineer needs it changed, pause both engineers and get the user's approval for the new contract.
- One progress file, next to the plan, listing both repo paths, their branches and per-repo stages. Lessons go in each repo's own file.
- Draft one PR description per repo, each noting the other PR and the merge and rollout order.

## Run the team
Create an agent team. Spawn each teammate the mode needs in its own pane, using these agent types, one at a time:
1. architect: plan in docs/plans/. Show it to the user and WAIT for approval.
2. go-engineer: implement the approved plan (in quick mode, the task itself).
3. test-engineer: write and run tests.
4. code-reviewer: review the diff.
5. evaluator: SHIP or REWORK.

Give every teammate: the absolute repo path, the user's original request verbatim, the plan path if there is one, the build/lint/test commands, the lessons that apply, which agent-definition sections do not apply to this project, and the stack profile path if there is one, telling them to read it first. Tell reviewers that the progress and lessons files are yours and are not part of the change.

In quick mode, tell go-engineer to add or update tests and run them.

## Lessons file
After the last review, if a finding is likely to happen again in this repo, add one line to docs/team-lessons.md: the mistake and what to do instead. No duplicates, names, secrets or log contents. Tell the user what you added.

## Finish
For full and quick:
1. Set the progress file status to finished, or leave it in progress if issues remain open.
2. Draft a PR description in the chat: summary, changes, test evidence (commands actually run and their results), risk and rollback notes, open issues. Do not create the PR.
3. Give the verdict, files changed and open issues.

In every mode, as the last step, run:
`~/.local/bin/team-notify "Run finished" "See the lead pane"`

## Rules
- Only one agent edits a given repo at a time.
- Send blockers, majors and REWORK items back to go-engineer, at most 2 rounds, then ask the user.
- No commit, push or deploy unless the user asks.
- Keep teammates open until the user says to shut them down.
- After each handoff, give the user a one-line status.

<div align="center">

# 🃏 agentic-crewdeck

**A crew of Claude Code agents, one tmux deck, one command.**

`plan → build → test → review → verify`

![License: MIT](https://img.shields.io/badge/license-MIT-blue)
![Platform: macOS](https://img.shields.io/badge/tested%20on-macOS%20%2B%20iTerm-lightgrey)
![Status: experimental](https://img.shields.io/badge/status-experimental-orange)

</div>

```sh
team "add a status condition to the resource"
```

A lead agent runs the crew, shows you the plan and waits for your approval before code is written.

```mermaid
flowchart LR
  You -->|task| Lead
  Lead --> A[architect] -->|you approve| E[go-engineer]
  E --> T[test-engineer] --> R[code-reviewer] --> V[evaluator]
  R -.fix.-> E
  V -.rework.-> E
  V --> S((ship))
```

## The crew

| Agent | Job | Model |
|---|---|---|
| `architect` | Writes the plan | Opus |
| `go-engineer` | Implements it | Sonnet |
| `test-engineer` | Tries to break it | Sonnet |
| `code-reviewer` | Adversarial review, no edits | Opus |
| `evaluator` | Final SHIP or REWORK | Opus |

> **Make the crew yours.** These agents are written for Go, Kubernetes operators and DynamoDB. Treat them as a starting point:
>
> - **Tweak** a file in `agents/` to match your stack and standards, then run `./install.sh` again. Edit the copy in this repo, because the installer overwrites the installed one (after backing it up).
> - **Add** an agent as a new `agents/<name>.md`, list it in `manifest.txt`, and tell the lead when to use it in `skills/team/SKILL.md`.
> - **Keep it per project** by putting build commands and pitfalls in that project's `AGENTS.md`, which the lead reads. Run `team init` once per project to draft it.

## Install

> **Built and tried on macOS with iTerm.** Other setups are welcome to adopt and tweak it:
>
> - **Linux, or Windows through WSL:** untested. The launcher uses `sh` and tmux, so it should need little change, but you will get no desktop alerts until you edit `bin/team-notify` (for example to use `notify-send`).
> - **Other macOS terminals:** alerts still appear, but clicking one tries to open iTerm. Change that in `bin/team-notify`.

Needs [Claude Code](https://claude.com/claude-code) and tmux (`brew install tmux`). iTerm is recommended.

Optional: `brew install terminal-notifier`, so that clicking an alert opens iTerm on the right pane.

```sh
git clone https://github.com/Himanshu-Negi8/agentic-crewdeck.git
cd agentic-crewdeck && ./install.sh
```

Install once, then use it from any project. Changed files are backed up before being replaced.

## Commands

| Command | What runs |
|---|---|
| `team init` | Drafts or updates this repo's `AGENTS.md` for your approval |
| `team "<task>"` | Full crew, with plan approval |
| `team "quick <task>"` | Engineer and reviewer |
| `team "review"` | Reviewer only, no edits |
| `team resume` | Continues an unfinished task |
| `team "cross <repo-a> <repo-b> <task>"` | Two repos, one shared contract. Run from their parent folder |
| `team wt <branch> "<task>"` | A crew on that branch in its own git worktree |
| `team ls` | Lists running crews |
| `team stop [name\|--all]` | Stops this folder's crew, a named one, or all |

The lead also keeps a progress file in `docs/plans/`, records recurring findings in `docs/team-lessons.md` and drafts the PR description.

## Two branches of one repo

```sh
team wt feat/a "add the first change"    # one terminal tab
team wt feat/b "add the second change"   # another tab
```

Each branch gets a sibling folder such as `myrepo-feat-a`, with its own crew. A new branch starts from your current commit. When you are done, run `team stop` in that folder, then `git worktree remove <folder>`.

## Other stacks

The lead detects Python and TypeScript projects and hands the crew a matching file from `~/.config/team/profiles/`. Other non-Go projects get `generic.md`. Edit these, or add rules for your own stack.

## The deck (tmux)

`team` uses its own tmux server, so your `~/.tmux.conf` is untouched. It opens a `lead` tab, where each agent gets a pane, and an `agents` tab showing who is working, idle or waiting for you. It uses hooks from `~/.config/team/hooks.json`, loaded only by `team`, and falls back to reading the screen.

| Keys | Action |
|---|---|
| `Ctrl-b 1` / `Ctrl-b 2` | Switch tabs |
| `Ctrl-b z` | Zoom a pane |
| `Ctrl-b !` | Move a pane to its own tab |
| `Ctrl-b d` | Detach; run `team` again to return |

## Safety

> The agents' safety rules are instructions, **not enforcement**.

Before using this on a real repo, merge [`examples/deny-rules.json`](examples/deny-rules.json) into `~/.claude/settings.json`. The installer does not change your settings. These rules match the start of a command, so they do not catch every variant.

Agent teams are an experimental Claude Code feature, and each agent uses its own tokens.

## Uninstall

```sh
./uninstall.sh          # keeps files you have edited
./uninstall.sh --force  # removes them too
```

## License

[MIT](LICENSE)

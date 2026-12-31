<div align="center">

# 🃏 agentic-crewdeck

**A crew of Claude Code agents, one tmux deck, one command.**

`plan → build → test → review → verify`

![License: MIT](https://img.shields.io/badge/license-MIT-blue)
![Platform: macOS](https://img.shields.io/badge/platform-macOS-lightgrey)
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

The agents are written for Go, Kubernetes operators and DynamoDB. Edit `agents/*.md` for your stack.

## Install

Needs macOS, [Claude Code](https://claude.com/claude-code) and tmux (`brew install tmux`). iTerm is recommended.

Optional: `brew install terminal-notifier`, so that clicking an alert opens iTerm on the right pane.

```sh
git clone https://github.com/Himanshu-Negi8/agentic-crewdeck.git
cd agentic-crewdeck && ./install.sh
```

Install once, then use it from any project. Changed files are backed up before being replaced.

## Commands

| Command | What runs |
|---|---|
| `team "<task>"` | Full crew, with plan approval |
| `team "quick <task>"` | Engineer and reviewer |
| `team "review"` | Reviewer only, no edits |
| `team resume` | Continues an unfinished task |
| `team "cross <repo-a> <repo-b> <task>"` | Two repos, one shared contract. Run from their parent folder |

The lead also keeps a progress file in `docs/plans/`, records recurring findings in `docs/team-lessons.md` and drafts the PR description.

## The deck (tmux)

`team` uses its own tmux server, so your `~/.tmux.conf` is untouched. It opens a `lead` tab, where each agent gets a pane, and an `agents` tab showing who is working, idle or waiting for you.

| Keys | Action |
|---|---|
| `Ctrl-b 1` / `Ctrl-b 2` | Switch tabs |
| `Ctrl-b z` | Zoom a pane |
| `Ctrl-b !` | Move a pane to its own tab |
| `Ctrl-b d` | Detach; run `team` again to return |

## Safety

> The agents' safety rules are instructions, **not enforcement**.

Before using this on a real repo, add deny rules to `permissions.deny` in `~/.claude/settings.json`:

```json
"Bash(git push:*)", "Bash(kubectl apply:*)", "Bash(kubectl delete:*)",
"Bash(helm:*)", "Bash(make deploy:*)", "Bash(terraform apply:*)"
```

Agent teams are an experimental Claude Code feature, and each agent uses its own tokens.

## License

[MIT](LICENSE)

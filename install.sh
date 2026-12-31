#!/bin/sh
# Copies the crew into your home folder. Existing files are backed up first.
set -eu
src=$(cd "$(dirname "$0")" && pwd)
stamp=$(date +%Y%m%d%H%M%S)
put() {
  mkdir -p "$(dirname "$2")"
  if [ -e "$2" ] && ! cmp -s "$src/$1" "$2"; then cp "$2" "$2.bak.$stamp"; fi
  cp "$src/$1" "$2"
  echo "installed $2"
}
for a in architect go-engineer test-engineer code-reviewer evaluator; do
  put "agents/$a.md" "$HOME/.claude/agents/$a.md"
done
put skills/team/SKILL.md "$HOME/.claude/skills/team/SKILL.md"
put bin/team "$HOME/.local/bin/team"
put bin/team-status "$HOME/.local/bin/team-status"
put bin/team-notify "$HOME/.local/bin/team-notify"
put config/tmux.conf "$HOME/.config/team/tmux.conf"
chmod +x "$HOME/.local/bin/team" "$HOME/.local/bin/team-status" "$HOME/.local/bin/team-notify"
for c in tmux claude; do
  command -v "$c" >/dev/null || echo "missing: $c"
done
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) echo 'Add to your shell profile: export PATH="$HOME/.local/bin:$PATH"' ;;
esac

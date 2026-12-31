#!/bin/sh
# Copies the crew into your home folder. Changed files are backed up first.
set -eu
src=$(cd "$(dirname "$0")" && pwd)
stamp=$(date +%Y%m%d%H%M%S)
while read -r from to; do
  dest="$HOME/$to"
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ] && ! cmp -s "$src/$from" "$dest"; then cp "$dest" "$dest.bak.$stamp"; fi
  cp "$src/$from" "$dest"
  case $from in bin/*) chmod +x "$dest" ;; esac
  echo "installed $dest"
done < "$src/manifest.txt"
for c in tmux claude; do
  command -v "$c" >/dev/null || echo "missing: $c"
done
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) echo 'Add to your shell profile: export PATH="$HOME/.local/bin:$PATH"' ;;
esac
echo "Safety: merge $src/examples/deny-rules.json into ~/.claude/settings.json yourself."

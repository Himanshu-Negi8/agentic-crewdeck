#!/bin/sh
# Removes what install.sh copied. Files you edited since are kept unless --force is given.
set -eu
src=$(cd "$(dirname "$0")" && pwd)
force=${1:-}
while read -r from to; do
  dest="$HOME/$to"
  [ -e "$dest" ] || continue
  if [ "$force" = --force ] || cmp -s "$src/$from" "$dest"; then
    rm "$dest"
    echo "removed $dest"
  else
    echo "kept (changed): $dest"
  fi
done < "$src/manifest.txt"
for d in .config/team/profiles .config/team .claude/skills/team; do
  rmdir "$HOME/$d" 2>/dev/null || true
done

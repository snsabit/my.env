#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

while IFS= read -r p; do
  [ -z "$p" ] && continue
  src="$HOME/$p"
  dst="home/$p"
  if [ -e "$src" ]; then
    mkdir -p "$(dirname "$dst")"
    cp -a "$src" "$dst"
  fi
done < paths.txt

git add -A
git commit -m "Update $(date +%F)" || true

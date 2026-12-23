#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

backup="$HOME/.my.env-backup/$(date +%F-%H%M)"
mkdir -p "$backup"

while IFS= read -r p; do
  [ -z "$p" ] && continue
  src="home/$p"
  dst="$HOME/$p"
  [ -e "$src" ] || continue

  if [ -e "$dst" ]; then
    mkdir -p "$(dirname "$backup/$p")"
    cp -a "$dst" "$backup/$p"
  fi

  mkdir -p "$(dirname "$dst")"
  cp -a "$src" "$dst"
done < paths.txt

omarchy restart shell

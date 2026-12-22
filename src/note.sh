#!/usr/bin/env bash
set -euo pipefail
DB_DIR=".notes/db"

cmd_add() {
  local text="$1"
  mkdir -p "$DB_DIR"
  local hash
  hash=$(printf '%s' "$text" | sha256sum | cut -d' ' -f1)
  printf '%s' "$text" > "$DB_DIR/$hash"
  echo "Added note $hash"
}

cmd_list() {
  [ -d "$DB_DIR" ] || { echo "No notes."; return; }
  for f in "$DB_DIR"/*; do
    [ -e "$f" ] || continue
    echo "$(basename "$f")  $(cat "$f")"
  done
}

cmd="${1:-}"; shift || true
case "$cmd" in
  add)  cmd_add "$@" ;;
  list) cmd_list ;;
  *) echo "not implemented" >&2; exit 1 ;;
esac

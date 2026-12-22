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

cmd_delete() {
  local hash="$1"
  local f="$DB_DIR/$hash"
  [ -e "$f" ] || { echo "No such note: $hash" >&2; exit 1; }
  rm "$f"
  echo "Deleted $hash"
}

cmd="${1:-}"; shift || true
case "$cmd" in
  add)    cmd_add "$@" ;;
  delete) cmd_delete "$@" ;;
  *) echo "not implemented" >&2; exit 1 ;;
esac

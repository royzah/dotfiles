#!/usr/bin/env bash
# The terminal AI for this machine: Copilot at work, Codex by local choice, else Claude
set -euo pipefail

# shellcheck source=bin/hw-profile.sh
source "$(dirname "$(readlink -f "$0")")/hw-profile.sh"

if is_work; then
  exec copilot "$@"
elif uses_codex; then
  if [[ ${1:-} == --continue ]]; then
    shift
    exec codex resume --last "$@"
  fi
  exec codex "$@"
else
  exec claude "$@"
fi

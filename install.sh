#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_SKILL="$SCRIPT_DIR/skills/security/SKILL.md"

install_to() {
  local target_dir="$1"
  mkdir -p "$target_dir"
  cp "$SRC_SKILL" "$target_dir/SKILL.md"
  echo "Installed /security skill to $target_dir/SKILL.md"
}

case "${1:---antigravity}" in
  --antigravity)
    install_to "$HOME/.gemini/config/skills/security"
    ;;
  --claude)
    install_to "$HOME/.claude/skills/security"
    ;;
  --all)
    install_to "$HOME/.gemini/config/skills/security"
    install_to "$HOME/.claude/skills/security"
    ;;
  *)
    echo "Usage: $0 [--antigravity | --claude | --all]" >&2
    exit 1
    ;;
esac

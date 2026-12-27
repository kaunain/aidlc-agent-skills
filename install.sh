#!/usr/bin/env bash
set -euo pipefail

# AIDLC Agent Skills Installer
# Installs skills, commands, and agents into Claude Code, Google Antigravity, or GitHub Copilot.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="all"
SCOPE="local"
DEST_ROOT="$(pwd)"
DRY_RUN=false

usage() {
  cat <<EOF
Usage: ./install.sh [OPTIONS]

Options:
  --target <claude|antigravity|copilot|all>   Target AI tool (default: all)
  --global                                    Install into user home (~/.claude, ~/.gemini)
  --local                                     Install into current working directory (default)
  --dest <path>                               Custom destination project root (implies --local)
  --dry-run                                   Print planned actions without copying files
  -h, --help                                  Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET="${2:-}"
      shift 2
      ;;
    --global)
      SCOPE="global"
      shift
      ;;
    --local)
      SCOPE="local"
      shift
      ;;
    --dest)
      DEST_ROOT="${2:-}"
      SCOPE="local"
      shift 2
      ;;
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

case "$TARGET" in
  claude|antigravity|copilot|all) ;;
  *)
    echo "Invalid --target '$TARGET'. Expected: claude, antigravity, copilot, or all." >&2
    exit 1
    ;;
esac

copy_dir() {
  local src="$1"
  local dst="$2"
  if [[ "$DRY_RUN" == true ]]; then
    echo "[dry-run] mkdir -p \"$dst\" && cp -R \"$src\"/* \"$dst\"/"
  else
    mkdir -p "$dst"
    cp -R "$src"/. "$dst"/
    echo "Installed -> $dst"
  fi
}

install_claude() {
  local base
  if [[ "$SCOPE" == "global" ]]; then
    base="$HOME/.claude"
  else
    base="$DEST_ROOT/.claude"
  fi
  echo "Installing AIDLC for Claude Code ($base)..."
  copy_dir "$SCRIPT_DIR/skills" "$base/skills"
  copy_dir "$SCRIPT_DIR/commands" "$base/commands"
  copy_dir "$SCRIPT_DIR/agents" "$base/agents"
}

install_antigravity() {
  local base
  if [[ "$SCOPE" == "global" ]]; then
    base="$HOME/.gemini"
  else
    base="$DEST_ROOT/.gemini"
  fi
  echo "Installing AIDLC for Google Antigravity ($base)..."
  copy_dir "$SCRIPT_DIR/skills" "$base/skills"
  copy_dir "$SCRIPT_DIR/commands" "$base/commands"
  copy_dir "$SCRIPT_DIR/agents" "$base/agents"
}

install_copilot() {
  if [[ "$SCOPE" == "global" ]]; then
    echo "Skipping GitHub Copilot: Copilot uses project-level .github/ directories (--local)."
    return 0
  fi
  local base="$DEST_ROOT/.github"
  echo "Installing AIDLC prompts for GitHub Copilot ($base)..."
  copy_dir "$SCRIPT_DIR/commands" "$base/prompts"
  copy_dir "$SCRIPT_DIR/skills" "$base/skills"
}

if [[ "$TARGET" == "claude" || "$TARGET" == "all" ]]; then
  install_claude
fi

if [[ "$TARGET" == "antigravity" || "$TARGET" == "all" ]]; then
  install_antigravity
fi

if [[ "$TARGET" == "copilot" || "$TARGET" == "all" ]]; then
  install_copilot
fi

echo "Done. AIDLC toolkit ready."

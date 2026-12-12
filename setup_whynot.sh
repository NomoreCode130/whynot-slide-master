#!/usr/bin/env bash
# Team WhyNot Slide Master - one-time setup for macOS / Linux
#
# Usage (in the repository folder):
#   bash setup_whynot.sh
#   bash setup_whynot.sh --with-playwright
#
# 1. Finds Python 3.10+   2. Creates .venv + installs requirements.txt
# 3. Installs Pretendard (TTF), Space Grotesk, IBM Plex Mono for the current user
# 4. Runs the environment preflight check
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"
step() { printf '\n==> %s\n' "$1"; }

step "Looking for Python 3.10+"
PY=""
for c in python3 python; do
  if command -v "$c" >/dev/null 2>&1 && "$c" -c 'import sys; sys.exit(0 if sys.version_info >= (3, 10) else 1)' 2>/dev/null; then
    PY="$c"; break
  fi
done
if [ -z "$PY" ]; then
  echo "Python 3.10 or newer was not found. Install it (macOS: https://www.python.org/downloads/ or 'brew install python') and run again."
  exit 1
fi
echo "Using $($PY --version)"

if [ ! -x .venv/bin/python ]; then
  step "Creating .venv"
  "$PY" -m venv .venv
fi
step "Installing Python packages (a few minutes the first time)"
.venv/bin/python -m pip install --upgrade pip --quiet
.venv/bin/python -m pip install -r requirements.txt --quiet

if [ "${1:-}" = "--with-playwright" ]; then
  step "Installing Playwright + Chromium (optional pixel checks)"
  .venv/bin/python -m pip install playwright --quiet
  .venv/bin/python -m playwright install chromium
fi

step "Installing Team WhyNot fonts for the current user"
FONT_ROOT=".claude/skills/ppt-master/assets/fonts"
case "$(uname -s)" in
  Darwin) DEST="$HOME/Library/Fonts" ;;
  *)      DEST="$HOME/.local/share/fonts" ;;
esac
mkdir -p "$DEST"
for d in Pretendard-TTF SpaceGrotesk IBMPlexMono; do
  cp "$FONT_ROOT/$d/"*.ttf "$DEST/"
done
command -v fc-cache >/dev/null 2>&1 && fc-cache -f "$DEST" >/dev/null 2>&1 || true
echo "Fonts copied to $DEST (restart PowerPoint/Keynote/browsers to pick them up)"

step "Checking the environment"
.venv/bin/python .claude/skills/ppt-master/scripts/preflight.py

echo
echo "Setup complete. Open this folder in Claude Code (or Codex), put your source files in projects/,"
echo "and ask for a deck in chat. Example requests are in README.md, section 2."

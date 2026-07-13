#!/usr/bin/env bash
# Install dlvideo and to-h264 into ~/bin (or PREFIX/bin).
set -euo pipefail

PREFIX="${PREFIX:-$HOME}"
BIN_DIR="${PREFIX}/bin"
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$BIN_DIR"
install -m 755 "$REPO_DIR/dlvideo" "$BIN_DIR/dlvideo"
install -m 755 "$REPO_DIR/to-h264" "$BIN_DIR/to-h264"

# Ensure ~/bin is on PATH for common shells
path_line='export PATH="$HOME/bin:$PATH"'
for rc in "$HOME/.zshrc" "$HOME/.bashrc" "$HOME/.bash_profile"; do
  if [[ -f "$rc" ]] || [[ "$rc" == "$HOME/.zshrc" ]]; then
    if [[ -f "$rc" ]] && grep -Fq 'export PATH="$HOME/bin:$PATH"' "$rc" 2>/dev/null; then
      continue
    fi
    if [[ ! -f "$rc" ]]; then
      # only create .zshrc if missing and we're targeting it
      [[ "$rc" == "$HOME/.zshrc" ]] || continue
      touch "$rc"
    fi
    {
      echo ""
      echo "# dlvideo"
      echo "$path_line"
    } >> "$rc"
    echo "Added ~/bin to PATH in $rc"
  fi
done

echo "Installed:"
echo "  $BIN_DIR/dlvideo"
echo "  $BIN_DIR/to-h264"
echo ""
echo "Open a new terminal (or: source ~/.zshrc), then run: dlvideo --help"

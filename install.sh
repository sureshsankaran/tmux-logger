#!/usr/bin/env bash
#
# install.sh — Install tmux-logger to ~/.local/bin
#

set -euo pipefail

INSTALL_DIR="${INSTALL_DIR:-$HOME/.local/bin}"

echo "Installing tmux-logger to $INSTALL_DIR ..."

mkdir -p "$INSTALL_DIR"

cp bin/tmux-logger "$INSTALL_DIR/tmux-logger"
cp bin/tmux-logger-filter "$INSTALL_DIR/tmux-logger-filter"

chmod +x "$INSTALL_DIR/tmux-logger"
chmod +x "$INSTALL_DIR/tmux-logger-filter"

mkdir -p "$HOME/.tmux-logs"

echo "Done."
echo ""
echo "Make sure $INSTALL_DIR is in your PATH:"
echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
echo ""
echo "Usage:"
echo "  tmux-logger start <session>   # Start logging"
echo "  tmux-logger stop  <session>   # Stop logging"
echo "  tmux-logger view  <session>   # Tail the log (read-only view)"
echo "  tmux-logger status            # Show active loggers"
echo "  tmux-logger list              # List all log files"

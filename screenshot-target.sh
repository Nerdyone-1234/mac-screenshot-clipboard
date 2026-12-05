#!/bin/zsh
# Sets where macOS screenshots go: clipboard or file.
set -eu

case "${1:-}" in
  clipboard) target=clipboard ;;
  file) target=file ;;
  *) echo "Usage: $0 clipboard|file" >&2; exit 1 ;;
esac

# Older macOS versions read "target", newer ones (e.g. 27) read "target-screenshot".
defaults write com.apple.screencapture target "$target"
defaults write com.apple.screencapture target-screenshot "$target"
killall SystemUIServer
echo "Screenshots now go to: $target"

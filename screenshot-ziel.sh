#!/bin/zsh
# Setzt das Ziel für Screenshots auf macOS: zwischenablage oder datei.
set -eu

case "${1:-}" in
  zwischenablage) ziel=clipboard ;;
  datei) ziel=file ;;
  *) echo "Benutzung: $0 zwischenablage|datei" >&2; exit 1 ;;
esac

# Ältere macOS-Versionen lesen "target", neuere (z. B. 27) "target-screenshot".
defaults write com.apple.screencapture target "$ziel"
defaults write com.apple.screencapture target-screenshot "$ziel"
killall SystemUIServer
echo "Screenshots gehen jetzt in: $ziel"

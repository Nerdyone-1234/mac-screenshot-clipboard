# screenshot-zwischenablage

Kleines Skript für macOS: Screenshots (`⌘⇧3`, `⌘⇧4`) landen in der Zwischenablage statt als Datei.

```bash
./screenshot-ziel.sh zwischenablage   # Screenshot -> Zwischenablage
./screenshot-ziel.sh datei            # Screenshot -> Datei (Standard)
```

Hinweis: Neuere macOS-Versionen (getestet mit 27) lesen den Schlüssel `target-screenshot`, ältere `target`. Das Skript setzt beide.

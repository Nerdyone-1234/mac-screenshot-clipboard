# mac-screenshot-clipboard

Small macOS script: screenshots (`⌘⇧3`, `⌘⇧4`) go to the clipboard instead of being saved as files.

```bash
./screenshot-target.sh clipboard   # screenshot -> clipboard
./screenshot-target.sh file        # screenshot -> file (default)
```

Note: newer macOS versions (tested on 27) read the `target-screenshot` key, older ones read `target`. The script sets both.

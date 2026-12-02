# Homebrew tap for Torrent Explorer

```bash
brew tap EganNguyen/torrent-explorer
brew install --cask torrent-explorer
```

Requirements: Apple Silicon Mac, macOS 13 (Ventura) or newer.

Downloads come from the public
[torrent-explorer-release](https://github.com/EganNguyen/torrent-explorer-release)
repository; source stays private.

The app is ad-hoc signed, not notarized. Homebrew installs it without the
download quarantine flag, so it usually opens directly. If macOS still blocks
it, allow it once in **System Settings → Privacy & Security → Open Anyway** or:

```bash
xattr -dr com.apple.quarantine "/Applications/torrentexplorer.app"
```

Uninstall:

```bash
brew uninstall --cask torrent-explorer
```

# Homebrew tap for Torrent Explorer

```bash
brew tap EganNguyen/torrent-explorer
brew trust EganNguyen/torrent-explorer
brew install --cask torrent-explorer
```

Requirements: Apple Silicon Mac, macOS 13 (Ventura) or newer.

Downloads come from the public
[torrent-explorer-release](https://github.com/EganNguyen/torrent-explorer-release)
repository; source stays private.

The app is ad-hoc signed, not notarized. Homebrew normally quarantines cask
downloads (which would make Gatekeeper block the first launch), so the cask
removes that one flag from the installed app. If macOS still blocks it, allow
it once in **System Settings → Privacy & Security → Open Anyway** or run:

```bash
xattr -dr com.apple.quarantine "/Applications/torrentexplorer.app"
```

Uninstall (and remove app data):

```bash
brew uninstall --cask torrent-explorer
brew uninstall --zap --cask torrent-explorer
```

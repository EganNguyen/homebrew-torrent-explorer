cask "torrent-explorer" do
  version "0.3.0"
  sha256 "304e4a811483b65925b96df006c9b2140dff28a367e0f796173b283ca6c2f735"

  url "https://github.com/EganNguyen/torrent-explorer-release/releases/download/v#{version}/TorrentExplorer-macos-arm64.dmg"
  name "Torrent Explorer"
  desc "Search, approve and download authorized torrents, with a builtin mpv player"
  homepage "https://github.com/EganNguyen/torrent-explorer-release"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "torrentexplorer.app"

  # Homebrew quarantines cask downloads. This build is ad-hoc signed (not
  # notarized), so the flag would block the first launch. Remove it from the
  # copy Homebrew just installed; nothing else is changed.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/torrentexplorer.app"]
  end

  caveats <<~EOS
    This build is ad-hoc signed, not notarized. If macOS blocks it on first
    launch, allow it once in System Settings -> Privacy & Security -> Open Anyway,
    or run:
      xattr -dr com.apple.quarantine "/Applications/torrentexplorer.app"
  EOS

  zap trash: [
    "~/Library/Application Support/TorrentExplorer",
    "~/Library/Caches/TorrentExplorer",
  ]
end

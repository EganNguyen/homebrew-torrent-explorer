cask "torrent-explorer" do
  version "0.2.0"
  sha256 "a0d794f6e6f330d455d026371305e05b0d49b0028d0fb198c2838c39aff3a2b4"

  url "https://github.com/EganNguyen/torrent-explorer-release/releases/download/v#{version}/TorrentExplorer-macos-arm64.dmg",
      verified: "github.com/EganNguyen/torrent-explorer-release/"
  name "Torrent Explorer"
  desc "Search, approve and download authorized torrents, with a builtin mpv player"
  homepage "https://github.com/EganNguyen/torrent-explorer-release"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "torrentexplorer.app"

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

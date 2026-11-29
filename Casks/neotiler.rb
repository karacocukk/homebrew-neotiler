cask "neotiler" do
  version "2.4.3"
  sha256 "f6341785b54c05c825ab78cdaadf6a669686c0a78aacbead130bba1baeb12412"

  url "https://github.com/karacocukk/neotiler-mac-window-manager/releases/download/v#{version}/NeoTiler_v#{version}.dmg",
      verified: "github.com/karacocukk/neotiler-mac-window-manager/"
  name "NeoTiler"
  desc "Native window manager with smart workspaces, custom snap areas, and gestures"
  homepage "https://getneotiler.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "NeoTiler.app"

  uninstall quit: "com.veysel.NeoTiler"

  zap trash: [
    "~/Library/Application Support/com.veysel.NeoTiler",
    "~/Library/Caches/com.veysel.NeoTiler",
    "~/Library/Preferences/com.veysel.NeoTiler.plist",
  ]
end

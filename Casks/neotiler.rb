cask "neotiler" do
  version "2.4.4"
  sha256 "e16e4f9755ad3787d0ed9e408fe7bc9d29a15877bce49c1ea1b34c64ba8500fe"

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

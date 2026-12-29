cask "lair" do
  version "0.8.0"
  sha256 "c73ab44c8e161629387d984b802b67f0ff689b4cefb93770667efef72108408f"

  url "https://github.com/areguig/lair/releases/download/v#{version}/Lair-v#{version}.dmg"
  name "Lair"
  desc "Menu bar app to talk with coding agents by voice, all speech on-device"
  homepage "https://lair.hacklee.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Lair.app"

  zap trash: [
    "~/Library/Caches/dev.lair.app",
    "~/Library/HTTPStorages/dev.lair.app",
    "~/Library/Preferences/dev.lair.app.plist",
  ]
end

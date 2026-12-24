cask "lair" do
  version "0.7.0"
  sha256 "a3c4ed0df65bd27ef4a70a973c00c1cfcd80e3c7c26d523f57461732fbd144c1"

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

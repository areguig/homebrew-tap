cask "lair" do
  version "0.5.0"
  sha256 "f908800321af2f3581d4da7d762f79dff3c1e0ae52a14e0ca1c20109423a84c4"

  url "https://github.com/areguig/lair/releases/download/v#{version}/Lair-v#{version}.dmg"
  name "Lair"
  desc "Menu bar app to talk with coding agents by voice, all speech on-device"
  homepage "https://areguig.github.io/lair/"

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

cask "lair" do
  version "0.6.0"
  sha256 "395eb8cacc57c27e397cce0e580a2fb7d74bcd6a3768ac9f4d068cba62a7b018"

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

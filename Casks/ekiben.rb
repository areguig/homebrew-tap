cask "ekiben" do
  version "1.1.0"
  sha256 "6672e1f3436b926c11fb0d57c8275b51b08cdbde39b0c1582bbb7b10f4735cc3"

  url "https://github.com/areguig/ekiben/releases/download/v#{version}/Ekiben-v#{version}.dmg"
  name "Ekiben"
  desc "Menu bar your AI agents fill with widget cards over MCP"
  homepage "https://areguig.github.io/ekiben/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Ekiben.app"

  zap trash: [
    "~/Library/Caches/app.ekiben.Ekiben",
    "~/Library/HTTPStorages/app.ekiben.Ekiben",
    "~/Library/Preferences/app.ekiben.Ekiben.plist",
  ]
end

cask "ekiben" do
  version "1.2.2"
  sha256 "719e3496374b5b0a517b658f2bfa4b970fdf3bbdf238b6938e2f17e965b448fa"

  url "https://github.com/areguig/ekiben/releases/download/v#{version}/Ekiben-v#{version}.dmg"
  name "Ekiben"
  desc "Widgets for your numbers and statuses in the menu bar"
  homepage "https://areguig.github.io/ekiben/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Ekiben.app"

  zap trash: [
    "~/Library/Caches/app.ekiben.Ekiben",
    "~/Library/HTTPStorages/app.ekiben.Ekiben",
    "~/Library/Preferences/app.ekiben.Ekiben.plist",
  ]
end

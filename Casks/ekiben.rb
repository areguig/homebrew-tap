cask "ekiben" do
  version "1.2.0"
  sha256 "b880ecd501e2de84ef7d42deeb046ea9f691ef73b2f55fa37e079651536e6c30"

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

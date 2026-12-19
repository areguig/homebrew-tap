cask "ekiben" do
  version "1.2.1"
  sha256 "ccea0798e1ee3958ca730be90474fbbf0a2cd1e466500e70d505df89e4ee03ef"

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

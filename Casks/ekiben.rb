cask "ekiben" do
  version "1.3.0"
  sha256 "a36abb3e41f155ec62ba6de10ee12f887ad7eb519cbdfcdddaebb6b60d8c6485"

  url "https://github.com/areguig/ekiben/releases/download/v#{version}/Ekiben-v#{version}.dmg"
  name "Ekiben"
  desc "Widgets for your numbers and statuses in the menu bar"
  homepage "https://ekiben.hacklee.dev/"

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

#!/usr/bin/env bash
# Rewrites the formula or cask of each named project (default: all) for its latest GitHub release.
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT

latest() { gh release view -R "areguig/$1" --json tagName -q .tagName | sed 's/^v//'; }
sha() { gh release download "v$2" -R "areguig/$1" -p "$3" -D "$work" --clobber; shasum -a 256 "$work/$3" | cut -d' ' -f1; }

petit_poucet() {
  local v; v=$(latest petit-poucet)
  local mac_arm mac_intel linux_arm linux_intel
  mac_arm=$(sha petit-poucet "$v" petit-poucet-aarch64-apple-darwin)
  mac_intel=$(sha petit-poucet "$v" petit-poucet-x86_64-apple-darwin)
  linux_arm=$(sha petit-poucet "$v" petit-poucet-aarch64-unknown-linux-musl)
  linux_intel=$(sha petit-poucet "$v" petit-poucet-x86_64-unknown-linux-musl)
  cat > Formula/petit-poucet.rb <<RUBY
class PetitPoucet < Formula
  desc "Shared Markdown memory for coding agents, served over MCP"
  homepage "https://areguig.github.io/petit-poucet/"
  version "$v"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/areguig/petit-poucet/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{base}/petit-poucet-aarch64-apple-darwin"
      sha256 "$mac_arm"
    end
    on_intel do
      url "#{base}/petit-poucet-x86_64-apple-darwin"
      sha256 "$mac_intel"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/petit-poucet-aarch64-unknown-linux-musl"
      sha256 "$linux_arm"
    end
    on_intel do
      url "#{base}/petit-poucet-x86_64-unknown-linux-musl"
      sha256 "$linux_intel"
    end
  end

  def install
    bin.install Dir["petit-poucet-*"].first => "petit-poucet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/petit-poucet --version")
  end
end
RUBY
}

lair() {
  local v s; v=$(latest lair); s=$(sha lair "$v" "Lair-v$v.dmg")
  cat > Casks/lair.rb <<RUBY
cask "lair" do
  version "$v"
  sha256 "$s"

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
RUBY
}

ekiben() {
  local v s; v=$(latest ekiben); s=$(sha ekiben "$v" "Ekiben-v$v.dmg")
  cat > Casks/ekiben.rb <<RUBY
cask "ekiben" do
  version "$v"
  sha256 "$s"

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
RUBY
}

projects=("$@"); [ ${#projects[@]} -gt 0 ] && [ "${projects[0]}" != all ] || projects=(petit-poucet lair ekiben)
for p in "${projects[@]}"; do
  case $p in
    petit-poucet) petit_poucet ;; lair) lair ;; ekiben) ekiben ;;
    *) echo "unknown project: $p" >&2; exit 1 ;;
  esac
  echo "$p: $(latest "$p")"
done

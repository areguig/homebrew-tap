class PetitPoucet < Formula
  desc "Shared Markdown memory for coding agents, served over MCP"
  homepage "https://areguig.github.io/petit-poucet/"
  version "0.8.0"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/areguig/petit-poucet/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{base}/petit-poucet-aarch64-apple-darwin"
      sha256 "7ee551229611594c548e72f11f43950166efe9bdaa5fcb480ad09997e59429a4"
    end
    on_intel do
      url "#{base}/petit-poucet-x86_64-apple-darwin"
      sha256 "06cdb4364294edb9bbb8b5bd1e996fd92ef8eff2f336880250da4439de0233fd"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/petit-poucet-aarch64-unknown-linux-musl"
      sha256 "a6b0beb9ce7890627e0c647a9c07e6dce0dea37d0a2c3b2358649618954da5d6"
    end
    on_intel do
      url "#{base}/petit-poucet-x86_64-unknown-linux-musl"
      sha256 "737c0b7de68c78d28fbde6673c5eca6515d8210e5a02237de32e4f181c01e6ed"
    end
  end

  def install
    bin.install Dir["petit-poucet-*"].first => "petit-poucet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/petit-poucet --version")
  end
end

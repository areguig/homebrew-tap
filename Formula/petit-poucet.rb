class PetitPoucet < Formula
  desc "Shared Markdown memory for coding agents, served over MCP"
  homepage "https://areguig.github.io/petit-poucet/"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/areguig/petit-poucet/releases/download/v0.9.0"

  on_macos do
    on_arm do
      url "#{base}/petit-poucet-aarch64-apple-darwin"
      sha256 "c9284b97c7ffe7ebc949397180dd6baccc36066e806f161b7115b4908599f5ce"
    end
    on_intel do
      url "#{base}/petit-poucet-x86_64-apple-darwin"
      sha256 "d190fd3b63e028ab8058b7c52fb264b7a80dca782b696e4091170e78948ba388"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/petit-poucet-aarch64-unknown-linux-musl"
      sha256 "fa8be0f8120c579881e76670b6f72d487fe726b952750698b1c52d86089bc541"
    end
    on_intel do
      url "#{base}/petit-poucet-x86_64-unknown-linux-musl"
      sha256 "2e52ba80133a2d76bbf1e6c9e6dfb70ad3abc5c39f5f4cfe3ef9f71d3d615efc"
    end
  end

  def install
    bin.install Dir["petit-poucet-*"].first => "petit-poucet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/petit-poucet --version")
  end
end

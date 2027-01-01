class PetitPoucet < Formula
  desc "Shared Markdown memory for coding agents, served over MCP"
  homepage "https://petit-poucet.hacklee.dev/"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/areguig/petit-poucet/releases/download/v0.10.0"

  on_macos do
    on_arm do
      url "#{base}/petit-poucet-aarch64-apple-darwin"
      sha256 "ad8606d198a9f33ecf02d0ea74d65efefd247cc060aa329659335c67cbb96da2"
    end
    on_intel do
      url "#{base}/petit-poucet-x86_64-apple-darwin"
      sha256 "e65b95d5018c0066edd912c10457b37d20fc52a7372aaa4888be09f7fa5a4458"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/petit-poucet-aarch64-unknown-linux-musl"
      sha256 "52809dd63a771134a2e96b8979001f9e99aa0b977ecc696a9c46dfb3c08b8c89"
    end
    on_intel do
      url "#{base}/petit-poucet-x86_64-unknown-linux-musl"
      sha256 "37977efb11d62697f49d916679919ce4f5260d0c7992fc5ff4ef0602c9747f12"
    end
  end

  def install
    bin.install Dir["petit-poucet-*"].first => "petit-poucet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/petit-poucet --version")
  end
end

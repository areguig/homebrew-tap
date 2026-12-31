class PetitPoucet < Formula
  desc "Shared Markdown memory for coding agents, served over MCP"
  homepage "https://petit-poucet.hacklee.dev/"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  base = "https://github.com/areguig/petit-poucet/releases/download/v0.9.1"

  on_macos do
    on_arm do
      url "#{base}/petit-poucet-aarch64-apple-darwin"
      sha256 "a6b0bbbc57ff6ae37fd0950cf7d2f51ba1633c25a44daa94abc387374fc1378f"
    end
    on_intel do
      url "#{base}/petit-poucet-x86_64-apple-darwin"
      sha256 "272b90ee27a665f339b8682a492248da6c0bbcbe3251307eea5f85000d6b7d4f"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/petit-poucet-aarch64-unknown-linux-musl"
      sha256 "0de5de8edfa0d925c1eb953d45c839136eb0136ace2006b1360a0cc276becf11"
    end
    on_intel do
      url "#{base}/petit-poucet-x86_64-unknown-linux-musl"
      sha256 "b220e48cb6dcf5d546293d388ee8da851c0015e0568fe25061d1258224d0dd05"
    end
  end

  def install
    bin.install Dir["petit-poucet-*"].first => "petit-poucet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/petit-poucet --version")
  end
end

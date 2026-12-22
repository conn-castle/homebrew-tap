class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.11.0/al-darwin-arm64", using: :nounzip
      sha256 "40f5fe02f1508786fb689b36ec381d7d6e873124e031ce6ee3f8f571e1dfe0ba"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.11.0/al-darwin-amd64", using: :nounzip
      sha256 "797be940b58674de6810ea4981b64c47093609d0ab3fe90e1238e9d4d2c83283"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.11.0/al-linux-arm64", using: :nounzip
      sha256 "45746108edc03e088d680faefca35476337e672a7cd8f9ba1f920753210ae420"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.11.0/al-linux-amd64", using: :nounzip
      sha256 "69165f7a4439879708a9cfa2c184d53f544db59092b31295c5ac0cfec60f7e04"
    end
  end

  def install
    bin.install Dir["al-*"].first => "al"
    chmod 0555, bin/"al" # generate_completions_from_executable fails otherwise
    generate_completions_from_executable(bin/"al", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/al --version")
  end
end

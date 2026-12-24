class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.12.1/al-darwin-arm64", using: :nounzip
      sha256 "fcb27f68190b1bcbc44e1172b50696c923c0a42a4307d5a595a05f776eca25f5"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.12.1/al-darwin-amd64", using: :nounzip
      sha256 "e7b2d7d0b01d13b426655eb9e4d1eeeb56ebf3f7db501c7010308f1011886672"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.12.1/al-linux-arm64", using: :nounzip
      sha256 "4b4bb20149074a411c4d2002a8fbc82ca00f18c4e630056cdb0b5720386323f0"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.12.1/al-linux-amd64", using: :nounzip
      sha256 "2c651796f9cee8e04e98ca63f7fc2f42f89f564373b5dd3de026880e4aa0a1e5"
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

class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.7/al-darwin-arm64", using: :nounzip
      sha256 "5b03f69e0d557a1e2e309bedb264c49fc3caf78532020f45573b5f8067571694"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.7/al-darwin-amd64", using: :nounzip
      sha256 "0789ec7f6037734c31874e2be32600876c69ab79735a324453e0f95f686542b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.7/al-linux-arm64", using: :nounzip
      sha256 "d0b50edd3d6e86cc5511dadbf4b92ffc6f4b9bec45c8286b431308fe57502cb4"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.7/al-linux-amd64", using: :nounzip
      sha256 "16e0cc02a60dc4b2ab18c9184b52f21a11cda43f2fa6c9965f54626a70c366cf"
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

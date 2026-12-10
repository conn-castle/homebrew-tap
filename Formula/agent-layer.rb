class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.0/al-darwin-arm64", using: :nounzip
      sha256 "dac31dae3f75c077e8dd7a131abf92fd716ba831054aafa6074a67e5ded543ec"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.0/al-darwin-amd64", using: :nounzip
      sha256 "27afe6f4ccfbe43c1619c52cc07dc8b7819aa853a731f41b9e11d4f416a43298"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.0/al-linux-arm64", using: :nounzip
      sha256 "52a83da5077d994841bd4b12f52f687090bafab8ddd7cfea3f97a401d600fafa"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.0/al-linux-amd64", using: :nounzip
      sha256 "47a06eff2ade2ea83f00e0cf8790bc9dc69a6233b905636d29e710a7d0d3be49"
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

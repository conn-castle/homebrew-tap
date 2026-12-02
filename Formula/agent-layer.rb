class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.6.0/al-darwin-arm64", using: :nounzip
      sha256 "44f951a9294d432b0f182928e51408e4c8d570ebbc1a05aea68f73fd1fe3b815"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.6.0/al-darwin-amd64", using: :nounzip
      sha256 "acf60ec26a3e280bb2e3fcf96987c42b333f5b9d75024e646b3c2f7d0252f78c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.6.0/al-linux-arm64", using: :nounzip
      sha256 "99c2a21229cd769a92282b06de81b57228a63a86d743ff506fdbd9bb3f53e55d"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.6.0/al-linux-amd64", using: :nounzip
      sha256 "174417c641e82481deb844e2e050c3b544880cbb2d14f84dfa053108f5cb4cb4"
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

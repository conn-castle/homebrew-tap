class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.12.0/al-darwin-arm64", using: :nounzip
      sha256 "8386596b6f97ffb9c433060cb442c42631925e471d2523596186de8507d566e1"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.12.0/al-darwin-amd64", using: :nounzip
      sha256 "8b18038e2b9f9142654d1b6364aaaaa584fde9da7a7a0947331ffb1a4dd45123"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.12.0/al-linux-arm64", using: :nounzip
      sha256 "c2967d7f4c14433ad055d6baf215486cd4a945b6c9ec70e62c44de0fd2e81c03"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.12.0/al-linux-amd64", using: :nounzip
      sha256 "99b10f6ca548e0f755f1aa6fa6fbc4aed0d9a8abe3fb2676d1cd11d5ce7788c1"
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

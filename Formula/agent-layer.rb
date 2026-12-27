class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.1/al-darwin-arm64", using: :nounzip
      sha256 "5eb9a24b5533074c2a53ef19391ac490c078c142227f49c297698054db0bf1f0"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.1/al-darwin-amd64", using: :nounzip
      sha256 "5137226af5c02723de12493b929ea5f5eba89a3abbdd318e283a4355998a46a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.1/al-linux-arm64", using: :nounzip
      sha256 "8607e7b8ca0a058ea0ff2a67406469b9442cae4ff31fa897ee6a29d45510954f"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.1/al-linux-amd64", using: :nounzip
      sha256 "b439a7b08481b22e14b5a996e71534f6cccc3766bedb77809085d8addb436838"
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

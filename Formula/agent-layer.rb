class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.13.0/al-darwin-arm64", using: :nounzip
      sha256 "111d51cf477072627a4a15f1e8354388a711c7291e1e4f397e3a0829ad943185"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.13.0/al-darwin-amd64", using: :nounzip
      sha256 "f7f20160082be3e3acbfe27759731e7e88d617c8fe5f9c8761e9f633b27dae74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.13.0/al-linux-arm64", using: :nounzip
      sha256 "c90696693a69dee3aced01290f3c9dde624f66b96c292cda7b89d5ef703b7ae1"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.13.0/al-linux-amd64", using: :nounzip
      sha256 "f06c099287e605a9d867e8d0020657d8b66d77d51e8d4c573ef7ae222c70beb0"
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

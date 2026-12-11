class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.1/al-darwin-arm64", using: :nounzip
      sha256 "c8aa4e6c94e72568309b4d890f9e41b8a0965dde15273da30d21180316b3f932"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.1/al-darwin-amd64", using: :nounzip
      sha256 "abe6575d663605ecb9b435a43ca708de2a4789212a99324f73ff0cdfc2e898ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.1/al-linux-arm64", using: :nounzip
      sha256 "003fcd097497eec39f7c0ab58ac89ff5ad7802409b34e75c29fbcd4acc706858"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.1/al-linux-amd64", using: :nounzip
      sha256 "57d92e03b85a0cffb75f67cbd3ce6c1e4abd5e2feb7605b33173d7d856681ba7"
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

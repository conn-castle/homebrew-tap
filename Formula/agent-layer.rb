class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.7.1/al-darwin-arm64", using: :nounzip
      sha256 "0891eac546851ff5ce1b3387240c8dc2d52a032916bacfb42f38d381f9a5d70a"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.7.1/al-darwin-amd64", using: :nounzip
      sha256 "0fbbd7ae0991cf3a7275d06697c5989321e3235fd342544a630e195a7203b125"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.7.1/al-linux-arm64", using: :nounzip
      sha256 "8e9e3046e8f7a1090ec9407f14829a29110bd3f99e6ff8ad9f243721a8f463ad"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.7.1/al-linux-amd64", using: :nounzip
      sha256 "7a8cec50f3ddce8a526048f0140f8547210602d7b1c693d38a4cab508a18eb7a"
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

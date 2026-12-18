class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.10.0/al-darwin-arm64", using: :nounzip
      sha256 "1d7e35a160694fe4f960ff208cbed9757dcbec7c0e38186970db3a1e38a6b9a2"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.10.0/al-darwin-amd64", using: :nounzip
      sha256 "a648bbd4d899ef738df2f73546ebd0c5866f4f02f08c1a0608dd42b845b5bc8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.10.0/al-linux-arm64", using: :nounzip
      sha256 "eafaa30328bdcc2de50d7b730539bd2425603ac81e32cdfb098a09bd794b9201"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.10.0/al-linux-amd64", using: :nounzip
      sha256 "9789238338e73461c57f8599712255817e3852282becf526d7253b33bc6685a1"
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

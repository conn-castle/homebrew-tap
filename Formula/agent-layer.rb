class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.3/al-darwin-arm64", using: :nounzip
      sha256 "9b001cda8f55b24c9456c2927b21fe2f4276e90416e0361caaa74489fa2fe107"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.3/al-darwin-amd64", using: :nounzip
      sha256 "6d7c55a3ba90db76f610face53b77426646e63b4ea63cab399455355273fd419"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.3/al-linux-arm64", using: :nounzip
      sha256 "640fc09e1cf55664ba3ee810a8996435ff4857684e0c6fb7d1353d7fe266ef8e"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.3/al-linux-amd64", using: :nounzip
      sha256 "3c5e7b0df34e19b0ca36e0ffb3ff5bb195748eaa952516a84b04b5c28069b473"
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

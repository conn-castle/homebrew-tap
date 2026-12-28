class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.2/al-darwin-arm64", using: :nounzip
      sha256 "33a8fb3b14d8d51a432ffb5a7845a2a6d044eb2206ee76fe65ec208967d81be2"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.2/al-darwin-amd64", using: :nounzip
      sha256 "7e9914a4cc5ce75c7d47600e9665892de13938670247458215dfcc8da99bf4e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.2/al-linux-arm64", using: :nounzip
      sha256 "bdee77ab894eaf0c60804b751091959faa4acda8a7fe254bb88c14ddfdc39f04"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.14.2/al-linux-amd64", using: :nounzip
      sha256 "542e4452ce646cdd718f835ff05f551d3a74d0030d0df1368bbaabc81d83bb01"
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

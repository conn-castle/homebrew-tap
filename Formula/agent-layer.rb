class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.2/al-darwin-arm64", using: :nounzip
      sha256 "0d1302a9f76fe39e52a1949a0a4154e58283ee74a2b549f9ae089d95c1d5d07c"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.2/al-darwin-amd64", using: :nounzip
      sha256 "ac13e137c68b8ad4488827130f47e56ea17a1b6c5a11ff408e56a5fa6a2c622d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.2/al-linux-arm64", using: :nounzip
      sha256 "cce8ac8eef2ad49d084ec499c90082e449656ea5966a1caa1661274e3e90e075"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.2/al-linux-amd64", using: :nounzip
      sha256 "a49faff74d9590d67694ad5eca19c72fdbf82ae68c4395dc38962d18e1a49e30"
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

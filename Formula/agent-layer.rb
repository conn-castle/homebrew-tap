class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.8.0/al-darwin-arm64", using: :nounzip
      sha256 "2815b621c67fb91387400ab2bace8b87120a8e208ba4594c7e207ccd09561508"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.8.0/al-darwin-amd64", using: :nounzip
      sha256 "15c1c21c8ba48f1ca32552cbd79c5d2ad160343a703d6d9c0b2514badb633cb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.8.0/al-linux-arm64", using: :nounzip
      sha256 "58f0fd0a17bcec4165f42d82eec6ffa91e7478a5fbe56b89ad8cde8f73aad06a"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.8.0/al-linux-amd64", using: :nounzip
      sha256 "464572f56adf6895df7123eb4470944bde2f43e33f060dd81f3a0ae694d5c1c1"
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

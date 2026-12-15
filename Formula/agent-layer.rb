class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.5/al-darwin-arm64", using: :nounzip
      sha256 "eee0493fea41077e196266253ec2825a4532cb309cbb62beddaa331d05f685ee"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.5/al-darwin-amd64", using: :nounzip
      sha256 "49341f7d1c71df84407865a8d41cd3e3686fb74adb281f406f529686bf1403c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.5/al-linux-arm64", using: :nounzip
      sha256 "2b41590edb9ee61024ccb4cae69f2c5644924d3a4ab18ff4ee127e85985372f8"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.5/al-linux-amd64", using: :nounzip
      sha256 "89a46be1cd9c8dd8122ee07d7b231d4eee5ce8cfbd186ced34a10b11f3a05b5d"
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

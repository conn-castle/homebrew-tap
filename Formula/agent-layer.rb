class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.13.1/al-darwin-arm64", using: :nounzip
      sha256 "381520ed55b5dcdc296e2112d382e208bc3e6e3a5b3396a8c76e6c43f1727d4f"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.13.1/al-darwin-amd64", using: :nounzip
      sha256 "720002b126ce796380c60b25296f315f23389011e53f092ab88e1342768183ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.13.1/al-linux-arm64", using: :nounzip
      sha256 "8aecdd986b822e7aebd1ed79b886a127991109d86495f2319587b53c3a4407f8"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.13.1/al-linux-amd64", using: :nounzip
      sha256 "db73cdbb66b19dd3aacbe15dcacfc5f2cb36ee21c28821554f19cd0606e03d49"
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

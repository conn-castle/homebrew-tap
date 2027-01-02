class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.15.0/al-darwin-arm64", using: :nounzip
      sha256 "4f23332f5c5e1290134448e1eb5677042aeca7ad4e5ad057942b15c69393077f"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.15.0/al-darwin-amd64", using: :nounzip
      sha256 "541af3d0c20cb2c4e0a741c840e8c37b8ba2a10a1a51ec783ddbf82856b42308"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.15.0/al-linux-arm64", using: :nounzip
      sha256 "cc42bf6bf1675f6dc5dd761b0049c8b01ff064c31ec9d1da5e4adaf7564927f3"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.15.0/al-linux-amd64", using: :nounzip
      sha256 "342682fa932cdc4218d28c7a769095fbf529297df86ade900cb5a32e302872a2"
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

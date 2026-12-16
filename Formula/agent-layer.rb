class AgentLayer < Formula
  desc "Config-first CLI for keeping coding agents in sync"
  homepage "https://github.com/conn-castle/agent-layer"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.6/al-darwin-arm64", using: :nounzip
      sha256 "e10c0f2152cb72e862b92387bc23c917000801ae9c8739ec7e4fef96da5acd76"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.6/al-darwin-amd64", using: :nounzip
      sha256 "fad64276278bc1302c76057a40e52b9f22ebd222714d27ea42902b65a980dc9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.6/al-linux-arm64", using: :nounzip
      sha256 "95e6fee61b137ac8cc0d7e351f71ef82041a3ef44317aacf4e586ad153fb99ae"
    end

    on_intel do
      url "https://github.com/conn-castle/agent-layer/releases/download/v1.9.6/al-linux-amd64", using: :nounzip
      sha256 "9ed02b246914ab946175f4abbf1dfca150979497c98d41f474331b155abe7862"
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
